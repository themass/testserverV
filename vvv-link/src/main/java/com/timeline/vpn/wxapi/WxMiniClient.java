package com.timeline.vpn.wxapi;

import com.fasterxml.jackson.databind.JsonNode;
import com.timeline.vpn.util.JsonUtil;
import com.timeline.vpn.util.Secrets;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;

/**
 * 微信小程序 code2session 客户端（2026-12-01 三端开工）。
 *
 * <p>凭据口径（红线）：appid/secret 只从 secrets.properties 读
 * （{@code Secrets.get("wechat.mini.appid")} / {@code wechat.mini.appsecret}），绝不入仓。
 *
 * <p>mock 网关（开发/CI，无凭据时可全链路联调）：secret 为空时真实外呼必然失败，
 * 此时若 code 以 {@code mock:} 开头 → 直接产 openid {@code "mock_" + code 去前缀}。
 * 客户端（apps/mini、调试页）在无 AppID 期用 mock: 前缀 code。secret 配好后 mock: 分支
 * 自动失效（真实凭据优先），杜绝线上收 mock code。
 *
 * <p>session_key 只在响应对象里过一手、不打日志（微信官方警告可解密用户数据；本期不做
 * 加密数据解密，字段直接丢弃更干净——所以 WxSession 里根本没有它）。
 */
public class WxMiniClient {

    private static final Logger LOGGER = LoggerFactory.getLogger(WxMiniClient.class);
    private static final String ENDPOINT = "https://api.weixin.qq.com/sns/jscode2session";
    private static final String MOCK_PREFIX = "mock:";

    public record WxSession(String openid, String unionid, String errmsg) {
        public boolean ok() { return openid != null && !openid.isBlank(); }
    }

    private final HttpClient http = HttpClient.newBuilder()
        .connectTimeout(Duration.ofSeconds(5)).build();

    public WxSession code2session(String code) {
        if (code == null || code.isBlank()) {
            return new WxSession(null, null, "code is empty");
        }
        String appid = Secrets.get("wechat.mini.appid");
        String secret = Secrets.get("wechat.mini.appsecret");
        if (secret.isEmpty()) {
            if (code.startsWith(MOCK_PREFIX)) {
                String openid = "mock_" + code.substring(MOCK_PREFIX.length());
                LOGGER.warn("wx mock gateway used (wechat secrets not configured), openid={}", openid);
                return new WxSession(openid, null, null);
            }
            return new WxSession(null, null, "wechat appid/secret not configured");
        }
        try {
            String url = ENDPOINT + "?appid=" + URLEncoder.encode(appid, StandardCharsets.UTF_8)
                + "&secret=" + URLEncoder.encode(secret, StandardCharsets.UTF_8)
                + "&js_code=" + URLEncoder.encode(code, StandardCharsets.UTF_8)
                + "&grant_type=authorization_code";
            HttpRequest req = HttpRequest.newBuilder(URI.create(url))
                .timeout(Duration.ofSeconds(5)).GET().build();
            HttpResponse<String> resp = http.send(req, HttpResponse.BodyHandlers.ofString());
            // 微信在 errcode!=0 时也回 200，判定只看 JSON 字段
            JsonNode node = JsonUtil.getMapper().readTree(resp.body());
            String openid = node.path("openid").asText(null);
            if (openid == null || openid.isBlank()) {
                LOGGER.warn("wx code2session failed: errcode={}, errmsg={}",
                    node.path("errcode").asText(), node.path("errmsg").asText());
                return new WxSession(null, null, "code2session rejected");
            }
            String unionid = node.path("unionid").asText(null);
            return new WxSession(openid, unionid, null);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return new WxSession(null, null, "interrupted");
        } catch (Exception e) {
            LOGGER.warn("wx code2session transport error: {}", e.toString());
            return new WxSession(null, null, "code2session transport error");
        }
    }
}
