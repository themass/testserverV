package com.timeline.vpn.wxapi;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HexFormat;
import java.util.Map;

/**
 * 穿山甲（Pangle）风格 S2S 验签：{@code md5(secret:trans_id:user_id:challenge)}。
 *
 * <p><b>注意（本期无广告平台 key）</b>：这只是按穿山甲公开文档形态写的占位口径，
 * 拿到真实 key 后按其后台"激励视频服务器回调"文档核对字段顺序与拼接分隔符，
 * 只改这一个文件即可（工厂按 secret 有无自动切到这里）。
 */
final class PangleSignVerifier implements AdSignVerifier {

    private final String secret;

    PangleSignVerifier(String secret) {
        this.secret = secret;
    }

    @Override
    public boolean verify(Map<String, String> params) {
        String sign = params.get("sign");
        if (sign == null || sign.isBlank()) return false;
        String expected = md5Hex(secret + ":" + nz(params.get("trans_id"))
            + ":" + nz(params.get("user_id")) + ":" + nz(params.get("challenge")));
        // 常量时间比较：防通过计时侧信道猜签名
        return MessageDigest.isEqual(
            expected.getBytes(StandardCharsets.UTF_8),
            sign.getBytes(StandardCharsets.UTF_8));
    }

    private static String nz(String v) {
        return v == null ? "" : v;
    }

    private static String md5Hex(String s) {
        try {
            return HexFormat.of().formatHex(
                MessageDigest.getInstance("MD5").digest(s.getBytes(StandardCharsets.UTF_8)));
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("MD5 unavailable", e);
        }
    }
}
