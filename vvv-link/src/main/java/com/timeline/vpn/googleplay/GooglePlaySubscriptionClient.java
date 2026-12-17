package com.timeline.vpn.googleplay;

import com.fasterxml.jackson.databind.JsonNode;
import com.google.auth.oauth2.AccessToken;
import com.google.auth.oauth2.GoogleCredentials;
import com.timeline.vpn.Constant;
import com.timeline.vpn.util.JsonUtil;
import com.timeline.vpn.util.Secrets;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.FileInputStream;
import java.io.IOException;
import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;

/**
 * Google Play Developer API 客户端：查询订阅状态。
 *
 * <p>凭据口径（红线）：服务账号 JSON 的**路径**写在服务器上的 secrets.properties
 * （{@code google.play.serviceAccountFile}），本文件只读路径，绝不入仓。
 * 该服务账号需在 Play Console「设置 → API 访问权限」里被授予「查看财务数据」。
 *
 * <p>为什么用 subscriptionsv2：v1 已被弃用，v2 直接给出 subscriptionState、
 * lineItems[].expiryTime、acknowledgementState，一次请求就能决定发不发货。
 */
public class GooglePlaySubscriptionClient {

    private static final Logger LOGGER = LoggerFactory.getLogger(GooglePlaySubscriptionClient.class);
    private static final String SCOPE = "https://www.googleapis.com/auth/androidpublisher";
    private static final String ENDPOINT =
        "https://androidpublisher.googleapis.com/androidpublisher/v3/applications/%s/purchases/subscriptionsv2/tokens/%s";

    private final HttpClient http = HttpClient.newBuilder()
        .connectTimeout(Duration.ofSeconds(5)).build();

    private volatile GoogleCredentials credentials;

    /** Play 订阅状态（原样返回 JSON，调用方按需解析）。 */
    public JsonNode getSubscriptionV2(String packageName, String purchaseToken) throws IOException {
        String url = String.format(ENDPOINT,
            URLEncoder.encode(packageName, StandardCharsets.UTF_8),
            URLEncoder.encode(purchaseToken, StandardCharsets.UTF_8));
        HttpRequest request = HttpRequest.newBuilder(URI.create(url))
            .timeout(Duration.ofSeconds(15))
            .header("Authorization", "Bearer " + accessToken())
            .GET()
            .build();
        try {
            HttpResponse<String> resp = http.send(request, HttpResponse.BodyHandlers.ofString());
            if (resp.statusCode() != 200) {
                LOGGER.warn("Play subscriptionsv2 {} -> {}: {}", packageName, resp.statusCode(), resp.body());
                throw new IOException("Play API HTTP " + resp.statusCode());
            }
            return JsonUtil.getMapper().readTree(resp.body());
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IOException("Play API interrupted", e);
        }
    }

    public static boolean isActiveState(String state) {
        return Constant.SubscriptionState.ACTIVE.equals(state)
            || Constant.SubscriptionState.IN_GRACE_PERIOD.equals(state);
    }

    private String accessToken() throws IOException {
        GoogleCredentials c = credentials();
        AccessToken token = c.getAccessToken();
        long now = System.currentTimeMillis();
        if (token == null
            || (token.getExpirationTime() != null && token.getExpirationTime().getTime() < now + 60_000)) {
            token = c.refreshAccessToken();
        }
        return token.getTokenValue();
    }

    private GoogleCredentials credentials() throws IOException {
        GoogleCredentials c = credentials;
        if (c == null) {
            synchronized (this) {
                c = credentials;
                if (c == null) {
                    String path = Secrets.get("google.play.serviceAccountFile");
                    if (path == null || path.isBlank()) {
                        throw new IOException("google.play.serviceAccountFile not configured");
                    }
                    try (FileInputStream in = new FileInputStream(path)) {
                        c = GoogleCredentials.fromStream(in).createScoped(SCOPE);
                    }
                    credentials = c;
                    LOGGER.info("Play Developer API credentials loaded from configured path");
                }
            }
        }
        return c;
    }
}
