package com.timeline.vpn.googleplay;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/**
 * 购买时写入 Play 的 obfuscatedAccountId。
 *
 * <p>Play 限制最长 64 字符，这里用用户名的 SHA-256 十六进制，正好 64 位。
 * RTDN 只有 purchaseToken 时，再查 Play 就能用这个值找回用户。
 */
public final class SubscriptionAccountKey {

    private SubscriptionAccountKey() {
    }

    public static String of(String userName) {
        if (userName == null || userName.isBlank()) {
            return null;
        }
        try {
            byte[] digest = MessageDigest.getInstance("SHA-256")
                .digest(userName.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder(64);
            for (byte b : digest) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
    }
}
