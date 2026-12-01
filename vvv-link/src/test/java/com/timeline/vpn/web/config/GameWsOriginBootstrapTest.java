package com.timeline.vpn.web.config;

import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.springframework.web.cors.CorsConfiguration;
import org.yaml.snakeyaml.Yaml;

import java.io.InputStream;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

/**
 * WS 握手 Origin 口径（2026-12-01 三端开工）：
 * 微信小程序 socketTask 真机普遍上报 Origin: https://servicewechat.com（或带路径的
 * *.servicewechat.com 变体），而 GameAutoConfiguration$GameWebSocketConfiguration 把
 * game.ws.allowed-origins 喂给 Spring 的 OriginHandshakeInterceptor（setAllowedOriginPatterns）。
 * 这条测试钉两件事：
 * ①bootstrap.yml 里 allowed-origins 必须含 servicewechat 精确串 + 通配模式；
 * ②按 CorsConfiguration 的 pattern 匹配语义（与 OriginHandshakeInterceptor 同源实现），
 *   servicewechat 放行、他站 403。
 * Origin 缺失 → Spring 的 isSameOrigin 短路放行（现状语义，不在本测试范围）。
 */
class GameWsOriginBootstrapTest {

    private static List<String> patterns;

    @BeforeAll
    static void loadAllowedOrigins() {
        try (InputStream in = GameWsOriginBootstrapTest.class.getClassLoader()
                .getResourceAsStream("bootstrap.yml")) {
            Assertions.assertNotNull(in, "bootstrap.yml 必须在 test classpath");
            Map<String, Object> root = new Yaml().load(in);
            @SuppressWarnings("unchecked")
            Map<String, Object> game = (Map<String, Object>) root.get("game");
            @SuppressWarnings("unchecked")
            Map<String, Object> ws = (Map<String, Object>) game.get("ws");
            String raw = (String) ws.get("allowed-origins");
            patterns = Arrays.stream(raw.split(",")).map(String::trim).filter(s -> !s.isEmpty()).toList();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    /** 与 GameWebSocketConfiguration.registerWebSocketHandlers 同款构造与匹配。 */
    private static boolean allows(String origin) {
        CorsConfiguration cfg = new CorsConfiguration();
        cfg.setAllowedOriginPatterns(patterns);
        return cfg.checkOrigin(origin) != null;
    }

    @Test
    void allowedOriginsContainServicewechatPreciseAndWildcard() {
        Assertions.assertTrue(patterns.contains("https://servicewechat.com"),
                "servicewechat 精确串必须在白名单（开发者工具/部分真机形态）");
        Assertions.assertTrue(patterns.contains("https://*.servicewechat.com"),
                "通配模式必须在（setAllowedOriginPatterns 支持通配，精确串不够）");
    }

    @Test
    void servicewechatOriginsPass() {
        // 真机 socketTask 上报的就是这个精确 Origin（不带路径）；通配覆盖假想子域
        Assertions.assertTrue(allows("https://servicewechat.com"));
        Assertions.assertTrue(allows("https://anywhere.servicewechat.com"));
    }

    @Test
    void foreignOriginRejected() {
        Assertions.assertFalse(allows("https://evil.example"));
        Assertions.assertFalse(allows("https://not-servicewechat.com"));
        Assertions.assertFalse(allows("http://servicewechat.com"), "http 变体不得放行");
    }

    @Test
    void existingProductionOriginsStillPass() {
        Assertions.assertTrue(allows("https://game.sspacee.com"));
        Assertions.assertTrue(allows("https://api.sspacee.com"));
        Assertions.assertTrue(allows("https://localhost"));
    }
}
