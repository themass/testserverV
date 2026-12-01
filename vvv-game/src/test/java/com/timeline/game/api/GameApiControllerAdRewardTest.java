package com.timeline.game.api;

import com.timeline.game.protocol.GameErrorCode;
import com.timeline.game.service.GameAdService;

import org.junit.jupiter.api.Test;

import java.time.Clock;
import java.time.Instant;
import java.time.ZoneOffset;
import java.util.HashMap;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;

/**
 * HTTP POST /coins/ad-reward 的 challenge 门（2026-12-01 三端开工，spec §5.4）。
 *
 * <p>动机：WS coin.adReward 上了"challenge + 弱信任时序门"之后，HTTP 版原样放行就是
 * 发币旁路（两条腿调同一个 profiles.adReward）。本测试直接钉 adGate（controller 本体，
 * 不经 MockMvc——vvv-game 测试面不引 spring-test），与 GameHub 分支严格同口径。
 * 鉴权（NOT_AUTHED 先于一切）是 GameApiController 既有统一路径，不在此重复。
 */
class GameApiControllerAdRewardTest {

    private static final long T0 = 1_700_000_000_000L;

    private static final class MemKv implements GameAdService.KvStore {
        final Map<String, String> map = new HashMap<>();
        @Override public String get(String key) { return map.get(key); }
        @Override public void setex(String key, long ttlSeconds, String value) { map.put(key, value); }
        @Override public void del(String key) { map.remove(key); }
    }

    /** profiles/tokens 传 null：adGate 不碰它们；真碰即 NPE，就是越权证据。 */
    private static GameApiController controller(GameAdService ad, boolean requireCallback) {
        Clock fixed = Clock.fixed(Instant.ofEpochMilli(T0), ZoneOffset.UTC);
        return new GameApiController(null, null, ZoneOffset.UTC, fixed, ad, requireCallback);
    }

    @Test
    void requireCallbackRejectsMissingChallenge() {
        GameAdService ad = new GameAdService(new MemKv(), 10000, 60000);
        assertEquals(GameErrorCode.AD_CHALLENGE_INVALID, controller(ad, true).adGate(7, null, T0));
    }

    @Test
    void requireCallbackRejectsForeignChallenge() {
        GameAdService ad = new GameAdService(new MemKv(), 10000, 60000);
        var st = ad.start(7, "slot-a", T0);
        // 别人账上的 challenge 用在我身上 → 无效
        assertEquals(GameErrorCode.AD_CHALLENGE_INVALID, controller(ad, true).adGate(8, st.challenge(), T0));
    }

    @Test
    void requireCallbackEnforcesWatchWindowThenPasses() {
        GameAdService ad = new GameAdService(new MemKv(), 10000, 60000);
        var st = ad.start(7, "slot-a", T0);
        // 没看完视频就来领 → AD_TOO_FAST（challenge 已在 redeem 时被烧，重放另签必新）
        assertEquals(GameErrorCode.AD_TOO_FAST, controller(ad, true).adGate(7, st.challenge(), T0 + 5000));
        var st2 = ad.start(7, "slot-a", T0 + 60000);
        assertNull(controller(ad, true).adGate(7, st2.challenge(), T0 + 75000)); // 看完 → 放行
        // 同一 challenge 重放 → 无效
        var st3 = ad.start(7, "slot-b", T0 + 130000);
        assertNull(controller(ad, true).adGate(7, st3.challenge(), T0 + 190000));
        assertEquals(GameErrorCode.AD_CHALLENGE_INVALID, controller(ad, true).adGate(7, st3.challenge(), T0 + 200000));
    }

    @Test
    void devSwitchDisablesGateEntirely() {
        GameAdService ad = new GameAdService(new MemKv(), 10000, 60000);
        assertNull(controller(ad, false).adGate(7, null, T0));   // dev：老"点击即发币"
    }

    @Test
    void requireCallbackWithoutAdServiceReportsUnsupported() {
        assertEquals(GameErrorCode.UNSUPPORTED, controller(null, true).adGate(7, "x", T0));
    }
}
