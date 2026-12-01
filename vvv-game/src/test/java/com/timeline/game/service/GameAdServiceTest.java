package com.timeline.game.service;

import org.junit.jupiter.api.Test;

import java.util.HashMap;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * 广告 challenge 账（spec §5.4，2026-12-01 三端开工）。内存 KvStore，零 mock 依赖。
 * 钉 Review Focus #2：重放同一 challenge 必须拒绝；弱信任腿的时序/频控边界。
 */
class GameAdServiceTest {

    /** 内存 KV（模拟 Redis SETEX/GET/DEL；TTL 不实现——用例只测语义键行为）。 */
    private static final class MemKv implements GameAdService.KvStore {
        final Map<String, String> map = new HashMap<>();
        @Override public String get(String key) { return map.get(key); }
        @Override public void setex(String key, long ttl, String value) { map.put(key, value); }
        @Override public void del(String key) { map.remove(key); }
    }

    @Test
    void redeemSucceedsOnceAndRejectsReplay() {
        var svc = new GameAdService(new MemKv(), 10_000, 60_000);
        long t0 = 1_000_000;
        var st = svc.start(7, "ref-1", t0);
        assertEquals(t0 + 300_000, st.expiresAtMs());
        assertNotNull(st.challenge());
        assertTrue(st.challenge().length() >= 16 && st.challenge().length() <= 32);

        var rd = svc.redeem(7, st.challenge());
        assertTrue(rd.ok());
        assertEquals(t0, rd.atMs());

        assertFalse(svc.redeem(7, st.challenge()).ok(), "重放必须拒绝（一次性）");
        assertFalse(svc.redeem(7, null).ok());
        assertFalse(svc.redeem(8, st.challenge()).ok(), "challenge 不跨用户");
    }

    @Test
    void foreignChallengeValueRejected() {
        var kv = new MemKv();
        var svc = new GameAdService(kv, 10_000, 60_000);
        svc.start(7, null, 0);
        assertFalse(svc.redeem(7, "guess").ok());
        // 值被猜中判定靠首段；塞入他用户签发值同样拒（键不同）
        var st8 = svc.start(8, null, 0);
        assertFalse(svc.redeem(7, st8.challenge()).ok());
    }

    @Test
    void weakIntervalGatesWatchTimeThenInterval() {
        var svc = new GameAdService(new MemKv(), 10_000, 60_000);
        long t0 = 100_000;
        // 观看时长不足：minWatchMs=10s
        assertFalse(svc.weakIntervalOk(7, t0, t0 + 9_999));
        assertFalse(svc.weakIntervalOk(7, t0, t0 + 10_000 - 1));
        assertTrue(svc.weakIntervalOk(7, t0, t0 + 10_000));
        // 记账后：两次发币间隔不足 minIntervalMs=60s
        assertFalse(svc.weakIntervalOk(7, t0 + 10_000, t0 + 10_000 + 59_999));
        assertTrue(svc.weakIntervalOk(7, t0 + 60_000, t0 + 120_000));
    }
}
