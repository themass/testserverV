package com.timeline.vpn.web.controller.api;

import com.timeline.game.service.GameAdService;
import com.timeline.game.service.GameHub;
import com.timeline.game.service.GameProfileService;
import com.timeline.vpn.Constant;
import com.timeline.vpn.model.vo.JsonResult;
import com.timeline.vpn.wxapi.AdSignVerifier;

import jakarta.servlet.http.HttpServletRequest;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * 广告平台 S2S 回调核销（GET /api/game/v1/ad/callback，2026-12-01 三端开工，spec §5.4 App 腿）。
 *
 * <p><b>无 Vpn-Token</b>：调用方是广告平台服务器，不是玩家客户端。安全完全靠
 * ①验签（{@link AdSignVerifier}，secret 在外部 secrets.properties）②challenge
 * 一次性（{@link GameAdService#redeem} 命中即删）。重放/已核销对平台回 errno 0
 * （幂等 ack，防平台重试风暴），但绝不再发币——Review Focus #2 钉在这里。
 *
 * <p>vvv-game 依赖是库模块装配产物：{@code game.enabled=false} 时三个 bean 都不存在，
 * 这里用 {@link ObjectProvider} 兜底回系统错，而不是让应用起不来。
 * 发币后 WS 推 coins.now 走 {@link GameHub#pushAdCoins}（离线玩家静默跳过，账本已落）。
 */
@RestController
@RequestMapping("/api/game/v1")
public class AdCallbackController {

    private static final Logger LOGGER = LoggerFactory.getLogger(AdCallbackController.class);

    private final ObjectProvider<GameAdService> ad;
    private final ObjectProvider<GameProfileService> profiles;
    private final ObjectProvider<GameHub> hub;
    private final AdSignVerifier signer;

    public AdCallbackController(ObjectProvider<GameAdService> ad,
                                ObjectProvider<GameProfileService> profiles,
                                ObjectProvider<GameHub> hub) {
        this.ad = ad;
        this.profiles = profiles;
        this.hub = hub;
        this.signer = AdSignVerifier.create();
    }

    @GetMapping("/ad/callback")
    public JsonResult callback(HttpServletRequest request) {
        Map<String, String> params = queryParams(request);
        if (!signer.verify(params)) {
            LOGGER.warn("ad/callback signature rejected: user_id={}, trans_id={}",
                params.get("user_id"), params.get("trans_id"));
            return new JsonResult(Constant.ResultErrno.ERRNO_PARAM, "签名校验失败");
        }
        long userId;
        try {
            userId = Long.parseLong(params.get("user_id"));
        } catch (NumberFormatException e) {
            return new JsonResult(Constant.ResultErrno.ERRNO_PARAM, "user_id 非法");
        }
        GameAdService adService = ad.getIfAvailable();
        GameProfileService profileService = profiles.getIfAvailable();
        if (adService == null || profileService == null) {
            LOGGER.error("ad/callback hit while game module disabled");
            return new JsonResult(Constant.ResultErrno.ERRNO_SYSTEM, "游戏模块未启用");
        }
        GameAdService.RedeemResult redeemed = adService.redeem(userId, params.get("challenge"));
        if (!redeemed.ok()) {
            // 幂等：已核销/过期/重放都回 0（平台会重试，报错只会制造日志噪音），但不发币。
            LOGGER.info("ad/callback no-op (already redeemed or expired): userId={}", userId);
            return new JsonResult(Constant.ResultErrno.ERRNO_SUCCESS, null);
        }
        GameProfileService.AdRewardResult reward = profileService.adReward(userId, System.currentTimeMillis());
        if (reward.error() != null || reward.granted() <= 0) {
            // 日额度打满等业务拒绝：回调本身已消费 challenge，对平台回 0，只记账不发币。
            LOGGER.info("ad/callback reward refused: userId={}, code={}", userId, reward.error());
            return new JsonResult(Constant.ResultErrno.ERRNO_SUCCESS, null);
        }
        GameHub gameHub = hub.getIfAvailable();
        if (gameHub != null) {
            gameHub.pushAdCoins(String.valueOf(userId), reward.granted(), reward.balance());
        }
        LOGGER.info("ad/callback granted: userId={}, granted={}, balance={}",
            userId, reward.granted(), reward.balance());
        return new JsonResult(Constant.ResultErrno.ERRNO_SUCCESS, null);
    }

    private static Map<String, String> queryParams(HttpServletRequest request) {
        Map<String, String> map = new LinkedHashMap<>();
        for (String key : new String[]{"user_id", "challenge", "trans_id", "sign"}) {
            map.put(key, request.getParameter(key));
        }
        return map;
    }
}
