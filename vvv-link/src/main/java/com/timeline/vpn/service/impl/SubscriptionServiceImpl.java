package com.timeline.vpn.service.impl;

import com.fasterxml.jackson.databind.JsonNode;
import com.timeline.vpn.Constant;
import com.timeline.vpn.config.SubscriptionConfig;
import com.timeline.vpn.dao.db.UserDao;
import com.timeline.vpn.dao.db.UserPlayAccountDao;
import com.timeline.vpn.dao.db.UserSubscriptionDao;
import com.timeline.vpn.googleplay.GooglePlaySubscriptionClient;
import com.timeline.vpn.googleplay.SubscriptionAccountKey;
import com.timeline.vpn.googleplay.SubscriptionGrant;
import com.timeline.vpn.model.po.UserPlayAccountPo;
import com.timeline.vpn.model.po.UserPo;
import com.timeline.vpn.model.po.UserSubscriptionPo;
import com.timeline.vpn.model.vo.SubscriptionStatusVo;
import com.timeline.vpn.model.vo.SubscriptionVerifyVo;
import com.timeline.vpn.service.CacheService;
import com.timeline.vpn.service.SubscriptionService;
import com.timeline.vpn.util.DateTimeUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 * Google Play 订阅：校验 + 发货。
 *
 * <p>发货只认 Play Developer API。ACTIVE / IN_GRACE_PERIOD，以及已取消但仍未到期的
 * CANCELED，都按已付费处理。App 上报的 purchaseToken 只是索引。
 *
 * <p>费用口径：到期时间只前进不后退；同一 token 只绑第一个用户；回调失败要让
 * Pub/Sub 重试。等级降级仍交给每天 3 点任务，避免把已付费时间算短。
 */
@Service
public class SubscriptionServiceImpl implements SubscriptionService {

    private static final Logger LOGGER = LoggerFactory.getLogger(SubscriptionServiceImpl.class);
    private static final String NOTICE =
        "Subscriptions renew automatically through Google Play. You can cancel anytime in Google Play Subscriptions. Access continues until the end of the current period.";
    /** 当前唯一在售商品：月付。年付等其它商品不再出现在套餐列表里。 */
    static final String MONTHLY_PRODUCT_ID = "vip_monthly";
    private static final String MONTHLY_TITLE = "VIP monthly";
    private static final String MONTHLY_DESC = "$5.00 / month";
    private static final int RECONCILE_BATCH = 50;

    @Autowired
    private UserDao userDao;
    @Autowired
    private UserSubscriptionDao userSubscriptionDao;
    @Autowired
    private UserPlayAccountDao userPlayAccountDao;
    @Autowired
    private CacheService cacheService;
    @Autowired
    private SubscriptionConfig config;

    private final GooglePlaySubscriptionClient client = new GooglePlaySubscriptionClient();

    @Override
    public SubscriptionStatusVo status(UserPo user) {
        SubscriptionStatusVo vo = new SubscriptionStatusVo();
        vo.setEnabled(config.isEnabled());
        vo.setNotice(NOTICE);
        List<SubscriptionStatusVo.PlanVo> plans = new ArrayList<>();
        if (config.isEnabled() && config.getPlans() != null) {
            for (SubscriptionConfig.Plan p : config.getPlans()) {
                if (!isMonthlyPlan(p.getProductId())) {
                    continue;
                }
                SubscriptionStatusVo.PlanVo pv = new SubscriptionStatusVo.PlanVo();
                pv.setProductId(p.getProductId());
                pv.setTitle(p.getTitle() == null || p.getTitle().isBlank() ? MONTHLY_TITLE : p.getTitle());
                pv.setDesc(p.getDesc() == null || p.getDesc().isBlank() ? MONTHLY_DESC : p.getDesc());
                pv.setLevel(p.getLevel());
                pv.setDays(30);
                plans.add(pv);
            }
        }
        if (config.isEnabled() && plans.isEmpty()) {
            SubscriptionStatusVo.PlanVo pv = new SubscriptionStatusVo.PlanVo();
            pv.setProductId(MONTHLY_PRODUCT_ID);
            pv.setTitle(MONTHLY_TITLE);
            pv.setDesc(MONTHLY_DESC);
            pv.setLevel(Constant.UserLevel.LEVEL_VIP);
            pv.setDays(30);
            plans.add(pv);
        }
        vo.setPlans(plans);
        if (user != null) {
            rememberAccount(user.getName());
            vo.setAccountKey(SubscriptionAccountKey.of(user.getName()));
            vo.setLevel(user.getLevel());
            Date end = user.getPaidEndTime();
            if (end != null && end.after(new Date())) {
                vo.setPaidTime(DateTimeUtils.formatDate(DateTimeUtils.YYYY_MM_DD, end));
            }
        }
        return vo;
    }

    @Override
    public SubscriptionVerifyVo verify(String token, UserPo user, String purchaseToken, String productId) {
        SubscriptionVerifyVo vo = new SubscriptionVerifyVo();
        if (!config.isEnabled()) {
            return fail(vo, "subscription_disabled");
        }
        if (user == null) {
            return fail(vo, "login_required");
        }
        SubscriptionConfig.Plan plan = resolvePlan(productId);
        if (plan == null) {
            LOGGER.warn("verify: unknown productId={} user={}", productId, user.getName());
            return fail(vo, "unknown_product");
        }
        if (purchaseToken == null || purchaseToken.isBlank()) {
            return fail(vo, "missing_token");
        }
        rememberAccount(user.getName());
        try {
            JsonNode sub = client.getSubscriptionV2(config.getPackageName(), purchaseToken);
            if (!containsProduct(sub, productId)) {
                LOGGER.warn("verify: token product mismatch, want={} user={}", productId, user.getName());
                return fail(vo, "product_mismatch");
            }
            String playAccount = obfuscatedAccountId(sub);
            String expectAccount = SubscriptionAccountKey.of(user.getName());
            if (playAccount != null && !playAccount.isBlank() && !playAccount.equals(expectAccount)) {
                LOGGER.warn("verify: account mismatch user={}", user.getName());
                return fail(vo, "account_mismatch");
            }
            String bindError = bindOwner(purchaseToken, user.getName(), productId, sub);
            if (bindError != null) {
                return fail(vo, bindError);
            }
            apply(token, user.getName(), purchaseToken, plan.getLevel(), sub, vo);
            snapshot(purchaseToken, productId, sub, 0, vo.isOk() ? null : vo.getMessage());
            return vo;
        } catch (Exception e) {
            LOGGER.error("verify: Play API failed user={} product={}", user.getName(), productId, e);
            return fail(vo, "play_api_error");
        }
    }

    @Override
    public boolean handleRtdn(String purchaseToken) {
        if (!config.isEnabled() || purchaseToken == null || purchaseToken.isBlank()) {
            return true;
        }
        userSubscriptionDao.touchToken(purchaseToken);
        try {
            return syncToken(purchaseToken, true);
        } catch (Exception e) {
            LOGGER.error("rtdn: sync failed", e);
            userSubscriptionDao.saveSnapshot(purchaseToken, null, null, null, null, null, null, 1,
                clipError(e.getMessage()));
            return false;
        }
    }

    @Override
    public void reconcile() {
        if (!config.isEnabled()) {
            return;
        }
        List<UserSubscriptionPo> rows = userSubscriptionDao.listForReconcile(RECONCILE_BATCH);
        if (rows == null || rows.isEmpty()) {
            return;
        }
        for (UserSubscriptionPo row : rows) {
            if (row.getPurchaseToken() == null || row.getPurchaseToken().isBlank()) {
                continue;
            }
            try {
                syncToken(row.getPurchaseToken(), false);
            } catch (Exception e) {
                LOGGER.error("reconcile: token sync failed", e);
                userSubscriptionDao.saveSnapshot(row.getPurchaseToken(), row.getProductId(),
                    row.getLinkedPurchaseToken(), row.getSubscriptionState(), row.getExpiryTime(),
                    row.getLastOrderId(), row.getAcknowledgementState(), 1, clipError(e.getMessage()));
            }
        }
    }

    /**
     * 向 Play 重查一笔 token 并同步权益。
     *
     * @param retryOnPlayError true 时 Play 失败返回 false，让 RTDN 走 HTTP 5xx 重试
     */
    private boolean syncToken(String purchaseToken, boolean retryOnPlayError) throws Exception {
        JsonNode sub;
        try {
            sub = client.getSubscriptionV2(config.getPackageName(), purchaseToken);
        } catch (Exception e) {
            if (retryOnPlayError) {
                throw e;
            }
            LOGGER.error("sync: Play API failed", e);
            userSubscriptionDao.saveSnapshot(purchaseToken, null, null, null, null, null, null, 1,
                clipError(e.getMessage()));
            return false;
        }
        String productId = firstProductId(sub);
        String userName = resolveOwner(purchaseToken, sub);
        if (userName == null) {
            LOGGER.info("rtdn: no owner for token yet");
            snapshot(purchaseToken, productId, sub, 1, "no_owner");
            return true;
        }
        SubscriptionConfig.Plan plan = resolvePlan(productId);
        int level = plan == null ? Constant.UserLevel.LEVEL_VIP : plan.getLevel();
        if (plan == null) {
            LOGGER.warn("sync: unknown productId={} user={}", productId, userName);
            snapshot(purchaseToken, productId, sub, 0, "unknown_product");
            return true;
        }
        SubscriptionVerifyVo vo = new SubscriptionVerifyVo();
        apply(null, userName, purchaseToken, level, sub, vo);
        snapshot(purchaseToken, productId, sub, 0, vo.isOk() ? null : vo.getMessage());
        LOGGER.info("sync: user={} state={} ok={}", userName,
            sub.path("subscriptionState").asText(""), vo.isOk());
        return true;
    }

    /**
     * 按服务端查询结果发货。到期时间只前进不后退；这里不降级。
     */
    private void apply(String token, String userName, String purchaseToken, int planLevel,
                       JsonNode sub, SubscriptionVerifyVo vo) {
        String state = sub.path("subscriptionState").asText("");
        Date expiry = latestExpiry(sub);
        Date now = new Date();
        UserPo po = userDao.exist(userName);
        if (po == null) {
            fail(vo, "user_missing");
            return;
        }
        if (SubscriptionGrant.isEntitled(state, expiry, now)) {
            Date end = SubscriptionGrant.nextPaidEnd(po.getPaidEndTime(), expiry);
            po.setLevel(Math.max(po.getLevel(), planLevel));
            if (po.getPaidStartTime() == null) {
                po.setPaidStartTime(now);
            }
            po.setPaidEndTime(end);
            userDao.updateLevel(po);
            refreshSession(token, po);
            vo.setOk(true);
            vo.setLevel(po.getLevel());
            vo.setPaidTime(DateTimeUtils.formatDate(DateTimeUtils.YYYY_MM_DD, end));
            return;
        }
        fail(vo, "not_active:" + state);
    }

    /**
     * 新购只接受月付。年付若仍出现在旧配置里，只允许已在 Play 生效的订阅走校验，
     * 避免重装后 restore 失败；套餐列表不会再把它卖出去。
     */
    private SubscriptionConfig.Plan resolvePlan(String productId) {
        if (isMonthlyPlan(productId)) {
            SubscriptionConfig.Plan plan = config.findPlan(productId);
            if (plan != null) {
                return plan;
            }
            SubscriptionConfig.Plan fallback = new SubscriptionConfig.Plan();
            fallback.setProductId(MONTHLY_PRODUCT_ID);
            fallback.setTitle(MONTHLY_TITLE);
            fallback.setDesc(MONTHLY_DESC);
            fallback.setLevel(Constant.UserLevel.LEVEL_VIP);
            return fallback;
        }
        // 旧年付：配置里还留着才认，且不会出现在 status 列表。
        if ("vip_yearly".equals(productId)) {
            return config.findPlan(productId);
        }
        return null;
    }

    private static boolean isMonthlyPlan(String productId) {
        return MONTHLY_PRODUCT_ID.equals(productId);
    }

    private void rememberAccount(String userName) {
        String accountKey = SubscriptionAccountKey.of(userName);
        if (accountKey != null) {
            userPlayAccountDao.upsert(userName, accountKey);
        }
    }

    /**
     * 首次绑定后不可改绑到另一个用户。Play 换发 token 时继承旧 token 的主人。
     *
     * @return 失败原因；成功返回 null
     */
    private String bindOwner(String purchaseToken, String userName, String productId, JsonNode sub) {
        userSubscriptionDao.touchToken(purchaseToken);
        UserSubscriptionPo existing = userSubscriptionDao.getByToken(purchaseToken);
        if (existing != null && existing.getUserName() != null && !existing.getUserName().isBlank()
            && !existing.getUserName().equals(userName)) {
            LOGGER.warn("bind: token already owned by another user, want={}", userName);
            return "token_bound_other";
        }
        String linked = text(sub, "linkedPurchaseToken");
        if ((existing == null || existing.getUserName() == null || existing.getUserName().isBlank())
            && linked != null) {
            UserSubscriptionPo prev = userSubscriptionDao.getByToken(linked);
            if (prev != null && prev.getUserName() != null && !prev.getUserName().isBlank()
                && !prev.getUserName().equals(userName)) {
                LOGGER.warn("bind: linked token owned by another user, want={}", userName);
                return "token_bound_other";
            }
        }
        String accountKey = SubscriptionAccountKey.of(userName);
        int updated = userSubscriptionDao.bindOwner(purchaseToken, userName, accountKey, productId);
        if (updated <= 0) {
            UserSubscriptionPo again = userSubscriptionDao.getByToken(purchaseToken);
            if (again != null && again.getUserName() != null && !again.getUserName().equals(userName)) {
                return "token_bound_other";
            }
        }
        return null;
    }

    private String resolveOwner(String purchaseToken, JsonNode sub) {
        UserSubscriptionPo owner = userSubscriptionDao.getByToken(purchaseToken);
        if (owner != null && owner.getUserName() != null && !owner.getUserName().isBlank()) {
            return owner.getUserName();
        }
        String linked = text(sub, "linkedPurchaseToken");
        if (linked != null) {
            UserSubscriptionPo prev = userSubscriptionDao.getByToken(linked);
            if (prev != null && prev.getUserName() != null && !prev.getUserName().isBlank()) {
                bindOwner(purchaseToken, prev.getUserName(), firstProductId(sub), sub);
                return prev.getUserName();
            }
        }
        String playAccount = obfuscatedAccountId(sub);
        if (playAccount != null && !playAccount.isBlank()) {
            UserPlayAccountPo mapped = userPlayAccountDao.getByAccountKey(playAccount);
            if (mapped != null && mapped.getUserName() != null && !mapped.getUserName().isBlank()) {
                bindOwner(purchaseToken, mapped.getUserName(), firstProductId(sub), sub);
                return mapped.getUserName();
            }
        }
        return null;
    }

    private void snapshot(String purchaseToken, String productId, JsonNode sub, int pendingSync, String lastError) {
        userSubscriptionDao.saveSnapshot(
            purchaseToken,
            productId,
            text(sub, "linkedPurchaseToken"),
            text(sub, "subscriptionState"),
            latestExpiry(sub),
            text(sub, "latestOrderId"),
            text(sub, "acknowledgementState"),
            pendingSync,
            clipError(lastError));
    }

    private void refreshSession(String token, UserPo po) {
        if (token != null && !token.isBlank()) {
            cacheService.updateUser(token, po);
        }
    }

    private static SubscriptionVerifyVo fail(SubscriptionVerifyVo vo, String message) {
        vo.setOk(false);
        vo.setMessage(message);
        return vo;
    }

    private static boolean containsProduct(JsonNode sub, String productId) {
        JsonNode items = sub.path("lineItems");
        if (items.isArray()) {
            for (JsonNode item : items) {
                if (productId.equals(item.path("productId").asText(""))) {
                    return true;
                }
            }
        }
        return false;
    }

    private static String firstProductId(JsonNode sub) {
        JsonNode items = sub.path("lineItems");
        if (items.isArray()) {
            for (JsonNode item : items) {
                String productId = item.path("productId").asText("");
                if (!productId.isBlank()) {
                    return productId;
                }
            }
        }
        return null;
    }

    private static String obfuscatedAccountId(JsonNode sub) {
        return text(sub.path("externalAccountIdentifiers"), "obfuscatedExternalAccountId");
    }

    private static String text(JsonNode node, String field) {
        if (node == null || node.isMissingNode()) {
            return null;
        }
        String value = node.path(field).asText("");
        return value.isBlank() ? null : value;
    }

    /** lineItems[].expiryTime 的最大值。 */
    private static Date latestExpiry(JsonNode sub) {
        Date latest = null;
        JsonNode items = sub.path("lineItems");
        if (items.isArray()) {
            for (JsonNode item : items) {
                String raw = item.path("expiryTime").asText("");
                if (raw.isBlank()) continue;
                try {
                    Date d = Date.from(OffsetDateTime.parse(raw).toInstant());
                    if (latest == null || d.after(latest)) latest = d;
                } catch (RuntimeException e) {
                    LOGGER.warn("bad expiryTime in Play response: {}", raw);
                }
            }
        }
        return latest;
    }

    private static String clipError(String message) {
        if (message == null || message.isBlank()) {
            return null;
        }
        return message.length() <= 255 ? message : message.substring(0, 255);
    }
}
