package com.timeline.vpn.wxapi;

import com.timeline.vpn.util.Secrets;

import java.util.Map;

/**
 * 广告平台 S2S 回调验签（2026-12-01 三端开工，spec §5.4 App 腿）。
 *
 * <p>选择规则在工厂里一次定死：{@code ads.s2s.secret} 未配 → {@link MockSignVerifier}
 * （本期没有广告平台 key，联调走 mock）；配了 → {@link PangleSignVerifier}。
 * 密钥只在 secrets.properties，绝不入仓（Global Constraints）。
 */
public interface AdSignVerifier {

    /** params 即回调 query 参数（user_id/challenge/trans_id/sign 原值）。 */
    boolean verify(Map<String, String> params);

    static AdSignVerifier create() {
        return Secrets.get("ads.s2s.secret").isEmpty()
            ? new MockSignVerifier() : new PangleSignVerifier(Secrets.get("ads.s2s.secret"));
    }
}
