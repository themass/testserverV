package com.timeline.vpn.web.controller.api;

import com.fasterxml.jackson.databind.JsonNode;
import com.timeline.vpn.config.SubscriptionConfig;
import com.timeline.vpn.model.param.BaseQuery;
import com.timeline.vpn.model.vo.JsonResult;
import com.timeline.vpn.service.SubscriptionService;
import com.timeline.vpn.util.JsonUtil;
import com.timeline.vpn.web.common.resolver.UserInfo;
import com.timeline.vpn.web.controller.BaseController;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.nio.charset.StandardCharsets;
import java.util.Base64;

/**
 * Google Play 订阅。
 *
 * <p>/status.json 必须在未登录时也能调用（App 用它决定是否显示订阅入口），所以 user 非必填。
 */
@RestController
@RequestMapping("/api/user/subscription")
public class SubscriptionController extends BaseController {

    private static final Logger LOGGER = LoggerFactory.getLogger(SubscriptionController.class);

    @Autowired
    private SubscriptionService subscriptionService;
    @Autowired
    private SubscriptionConfig subscriptionConfig;

    @RequestMapping(value = "/status.json", method = {RequestMethod.GET, RequestMethod.POST})
    public JsonResult status(@UserInfo BaseQuery baseQuery) {
        return new JsonResult(subscriptionService.status(baseQuery.getUser()));
    }

    /** App 拿到 Play 的 purchaseToken 后上报，服务端向 Google 核实并发货。 */
    @RequestMapping(value = "/google/verify.json", method = RequestMethod.POST)
    public JsonResult verify(@UserInfo(required = true) BaseQuery baseQuery,
                             @RequestParam(value = "purchaseToken", required = false) String purchaseToken,
                             @RequestParam(value = "productId", required = false) String productId) {
        return new JsonResult(subscriptionService.verify(
            baseQuery.getToken(), baseQuery.getUser(), purchaseToken, productId));
    }

    /**
     * Real-time developer notifications（Pub/Sub 推送）。
     *
     * <p>Play Console → 变现设置 → 实时开发者通知，推送地址填
     * {@code https://<域名>/vvv/api/user/subscription/google/rtdn?key=<subscription.rtdnKey>}。
     * 推送体是 {@code {"message":{"data":"<base64>"}}}，里面只有 purchaseToken；
     * 收到后再查一次 Play API 拿完整状态（Google 官方要求）。
     *
     * <p>处理失败返回 5xx，让 Pub/Sub 重试。测试通知或暂时找不到用户时返回 200，
     * 避免对无法靠重试解决的消息打转；这类 token 会留在账本里等补单任务。
     */
    @RequestMapping(value = "/google/rtdn", method = RequestMethod.POST)
    public ResponseEntity<JsonResult> rtdn(@RequestParam(value = "key", required = false) String key,
                                           @RequestBody(required = false) String body) {
        String expected = subscriptionConfig.getRtdnKey();
        if (expected != null && !expected.isEmpty() && !expected.equals(key)) {
            LOGGER.warn("rtdn: bad key");
            return ResponseEntity.status(403).body(new JsonResult("bad key"));
        }
        String purchaseToken;
        try {
            purchaseToken = extractPurchaseToken(body);
        } catch (Exception e) {
            // 坏包重试也解不开，回 200 避免 Pub/Sub 空转
            LOGGER.error("rtdn: bad payload", e);
            return ResponseEntity.ok(new JsonResult("ok"));
        }
        if (purchaseToken != null && !subscriptionService.handleRtdn(purchaseToken)) {
            return ResponseEntity.status(500).body(new JsonResult("retry"));
        }
        return ResponseEntity.ok(new JsonResult("ok"));
    }

    private static String extractPurchaseToken(String body) throws Exception {
        if (body == null || body.isBlank()) return null;
        JsonNode root = JsonUtil.getMapper().readTree(body);
        String data = root.path("message").path("data").asText("");
        if (data.isBlank()) return null;
        String json = new String(Base64.getDecoder().decode(data), StandardCharsets.UTF_8);
        JsonNode notification = JsonUtil.getMapper().readTree(json);
        JsonNode sub = notification.path("subscriptionNotification");
        if (sub.isMissingNode()) {
            return null;
        }
        String token = sub.path("purchaseToken").asText("");
        return token.isBlank() ? null : token;
    }
}
