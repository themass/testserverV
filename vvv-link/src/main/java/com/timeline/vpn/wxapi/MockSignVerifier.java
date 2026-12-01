package com.timeline.vpn.wxapi;

import java.util.Map;

/**
 * 无平台密钥时的联调验签（{@code ads.s2s.secret} 为空即启用）。
 * 规则刻意弱：四个参数齐全且 {@code sign == "mock"}。这条只在 dev/CI 成立——
 * 线上配了真 secret 就换 {@link PangleSignVerifier}。
 */
final class MockSignVerifier implements AdSignVerifier {

    @Override
    public boolean verify(Map<String, String> params) {
        for (String key : new String[]{"user_id", "challenge", "trans_id", "sign"}) {
            String v = params.get(key);
            if (v == null || v.isBlank()) return false;
        }
        return "mock".equals(params.get("sign"));
    }
}
