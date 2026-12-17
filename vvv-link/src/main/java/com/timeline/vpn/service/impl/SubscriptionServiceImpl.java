package com.timeline.vpn.service.impl;

import com.fasterxml.jackson.databind.JsonNode;
import com.timeline.vpn.Constant;
import com.timeline.vpn.config.SubscriptionConfig;
import com.timeline.vpn.dao.db.UserDao;
import com.timeline.vpn.googleplay.GooglePlaySubscriptionClient;
import com.timeline.vpn.model.po.UserPo;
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
 * <p>发货口径：只认 Play Developer API 的 subscriptionState。ACTIVE / IN_GRACE_PERIOD
 * 才续期；EXPIRED / REVOKED 且已过期则降级。App 上报的 purchaseToken 只是索引，
 * 一切以服务端查询结果为准（防伪造）。
 *
 * <p>幂等：到期时间取 {@code max(当前 paidEndTime, Play 的 expiryTime)}，同一笔购买
 * 重复上报（重装、换设备、启动时 restore）都不会延长。
 */
@Service
public class SubscriptionServiceImpl implements SubscriptionService {

    private static final Logger LOGGER = LoggerFactory.getLogger(SubscriptionServiceImpl.class);
    /** purchaseToken → "用户名|token"，供 RTDN 回调定位用户。 */
    private static final String OWNER_KEY = "sub_owner_%s";
    private static final long OWNER_TTL_MINUTES = 60L * 24 * 400;
    private static final String NOTICE =
        "订阅由 Google Play 自动续费，可随时在 Google Play「订阅」中取消；取消后权益保留到到期日。";

    @Autowired
    private UserDao userDao;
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
                SubscriptionStatusVo.PlanVo pv = new SubscriptionStatusVo.PlanVo();
                pv.setProductId(p.getProductId());
                pv.setTitle(p.getTitle());
                pv.setDesc(p.getDesc());
                pv.setLevel(p.getLevel());
                plans.add(pv);
            }
        }
        vo.setPlans(plans);
        if (user != null) {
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
        SubscriptionConfig.Plan plan = config.findPlan(productId);
        if (plan == null) {
            LOGGER.warn("verify: unknown productId={} user={}", productId, user.getName());
            return fail(vo, "unknown_product");
        }
        if (purchaseToken == null || purchaseToken.isBlank()) {
            return fail(vo, "missing_token");
        }
        try {
            JsonNode sub = client.getSubscriptionV2(config.getPackageName(), purchaseToken);
            if (!containsProduct(sub, productId)) {
                LOGGER.warn("verify: token product mismatch, want={} user={}", productId, user.getName());
                return fail(vo, "product_mismatch");
            }
            apply(token, user.getName(), purchaseToken, plan.getLevel(), sub, vo);
            return vo;
        } catch (Exception e) {
            LOGGER.error("verify: Play API failed user={} product={}", user.getName(), productId, e);
            return fail(vo, "play_api_error");
        }
    }

    @Override
    public void handleRtdn(String purchaseToken) {
        if (!config.isEnabled() || purchaseToken == null || purchaseToken.isBlank()) {
            return;
        }
        String owner = cacheService.get(String.format(OWNER_KEY, purchaseToken));
        if (owner == null || owner.isBlank()) {
            LOGGER.info("rtdn: no owner for token (ignored)");
            return;
        }
        String[] parts = owner.split("\\|", 2);
        String userName = parts[0];
        String token = parts.length > 1 ? parts[1] : null;
        try {
            JsonNode sub = client.getSubscriptionV2(config.getPackageName(), purchaseToken);
            SubscriptionVerifyVo vo = new SubscriptionVerifyVo();
            apply(token, userName, purchaseToken, Constant.UserLevel.LEVEL_VIP, sub, vo);
            LOGGER.info("rtdn: user={} state={} ok={}", userName,
                sub.path("subscriptionState").asText(""), vo.isOk());
        } catch (Exception e) {
            LOGGER.error("rtdn: Play API failed", e);
        }
    }

    /**
     * 按服务端查询结果发货。幂等：到期时间只前进不后退。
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
        if (GooglePlaySubscriptionClient.isActiveState(state) && expiry != null) {
            Date base = po.getPaidEndTime() != null && po.getPaidEndTime().after(now)
                ? po.getPaidEndTime() : now;
            Date end = expiry.after(base) ? expiry : base;
            po.setLevel(Math.max(po.getLevel(), planLevel));
            if (po.getPaidStartTime() == null) {
                po.setPaidStartTime(now);
            }
            po.setPaidEndTime(end);
            userDao.updateLevel(po);
            refreshSession(token, po);
            cacheService.put(String.format(OWNER_KEY, purchaseToken),
                userName + "|" + (token == null ? "" : token), OWNER_TTL_MINUTES);
            vo.setOk(true);
            vo.setLevel(po.getLevel());
            vo.setPaidTime(DateTimeUtils.formatDate(DateTimeUtils.YYYY_MM_DD, end));
            return;
        }
        // 非活跃：只有确实已过期才降级，避免把「宽限期返回 PENDING」误伤
        if (expiry != null && !expiry.after(now) && po.getLevel() > Constant.UserLevel.LEVEL_FREE) {
            po.setLevel(Constant.UserLevel.LEVEL_FREE);
            po.setPaidEndTime(expiry);
            userDao.updateLevel(po);
            refreshSession(token, po);
        }
        fail(vo, "not_active:" + state);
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
}
