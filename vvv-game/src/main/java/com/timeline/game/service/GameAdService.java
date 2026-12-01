package com.timeline.game.service;

import com.timeline.game.realtime.GameRedisKeys;

import java.security.SecureRandom;
import java.util.Base64;

/**
 * 广告 challenge 账（2026-12-01 三端开工，spec §5.4）。
 *
 * <p>动机：现状 adReward 没有任何广告证明，HTTP/WS 都能白给。新机制两段式：
 * ①{@code ad.start} 发一次性 challenge（Redis TTL 5min，<b>不占</b>日额度）；
 * ②领取时才核销：App 腿走广告平台 S2S 回调（ad/callback 验签 → redeem），
 *   小程序腿走弱信任（coin.adReward 带 challenge + 时序/频控，微信没有 S2S 回调）。
 *
 * <p>存储走 {@link KvStore} 小接口（get/setex/del 三件套）：生产适配器接 StringRedisTemplate，
 * 测试用内存实现——vvv-game 不引 mockito（保持库模块测试零重依赖）。键一律
 * {@code game:} 前缀（GameRedisKeys 纪律）。
 *
 * <p>challenge 值格式 {@code <token>:<adRef>:<atMs>}；adRef 客户端自造、仅回传给广告 SDK
 * extra 对账用，服务端不参与判定。token 24 字符 Base64URL（SecureRandom），一次性：
 * redeem 命中即删。
 */
public final class GameAdService {

    public static final long CHALLENGE_TTL_SECONDS = 300;

    public interface KvStore {
        String get(String key);
        void setex(String key, long ttlSeconds, String value);
        void del(String key);
    }

    public record StartResult(String challenge, long expiresAtMs) {}
    /** ok=false 时 atMs=0；ok=true 带回 challenge 的签发时刻（弱信任腿时序判定的基准）。 */
    public record RedeemResult(boolean ok, long atMs) {}

    private final KvStore kv;
    private final long minWatchMs;
    private final long minIntervalMs;
    private final SecureRandom random = new SecureRandom();

    public GameAdService(KvStore kv, long minWatchMs, long minIntervalMs) {
        this.kv = kv;
        this.minWatchMs = minWatchMs;
        this.minIntervalMs = minIntervalMs;
    }

    public StartResult start(long userId, String adRef, long nowMs) {
        byte[] b = new byte[18];
        random.nextBytes(b);
        String token = Base64.getUrlEncoder().withoutPadding().encodeToString(b);
        String value = token + ":" + (adRef == null ? "" : adRef) + ":" + nowMs;
        kv.setex(GameRedisKeys.adChal(userId), CHALLENGE_TTL_SECONDS, value);
        return new StartResult(token, nowMs + CHALLENGE_TTL_SECONDS * 1000);
    }

    public RedeemResult redeem(long userId, String challenge) {
        if (challenge == null || challenge.isBlank()) return new RedeemResult(false, 0);
        String key = GameRedisKeys.adChal(userId);
        String value = kv.get(key);
        if (value == null) return new RedeemResult(false, 0);
        String[] parts = value.split(":", 3);
        if (parts.length < 3 || !parts[0].equals(challenge)) return new RedeemResult(false, 0);
        kv.del(key);   // 一次性：先删再发币，重放（含并发双发）拿不到第二次
        long atMs;
        try { atMs = Long.parseLong(parts[2]); } catch (NumberFormatException e) { atMs = 0; }
        return new RedeemResult(true, atMs);
    }

    /**
     * 弱信任腿（小程序）时序门：距 challenge 签发 ≥ minWatchMs（视频不可能更短）且距
     * 上一次弱信任发币 ≥ minIntervalMs。通过即记账（SET adLast，无 TTL 要求——日额度兜底）。
     */
    public boolean weakIntervalOk(long userId, long chalAtMs, long nowMs) {
        if (nowMs - chalAtMs < minWatchMs) return false;
        String key = GameRedisKeys.adLast(userId);
        String last = kv.get(key);
        long lastMs = 0;
        if (last != null) {
            try { lastMs = Long.parseLong(last); } catch (NumberFormatException ignored) {}
        }
        if (lastMs != 0 && nowMs - lastMs < minIntervalMs) return false;
        kv.setex(key, 24 * 3600, String.valueOf(nowMs));
        return true;
    }
}
