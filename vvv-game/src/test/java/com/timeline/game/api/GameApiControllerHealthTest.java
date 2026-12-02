package com.timeline.game.api;

import com.timeline.game.persistence.GameProfileMapper;
import com.timeline.game.service.GameProfileService;

import org.junit.jupiter.api.Test;

import java.time.Clock;
import java.time.Instant;
import java.time.ZoneOffset;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;

/**
 * GET /health 的 mysql 探针（perf spec §D）。
 *
 * <p>动机：旧实现借 profiles.rankList 探活——rankList 扫段位表分页，health 被
 * 监控高频打时纯属浪费，且 rank 查询语义变了就会假报 down。改成 mapper 的
 * SELECT 1：只证连接活着。Review Focus #5：DB 掉线时 /health 仍回 200，
 * data.mysql=false（探测本身不 500）。
 *
 * <p>tokens 传 null：redis 分支 NPE 被 catch 成 false，与 mysql 断言互不干扰
 * （真读 redis 是 GameTokenResolver 自己的事，不在此测试面）。
 */
class GameApiControllerHealthTest {

    private static GameApiController controller(GameProfileMapper mapper) {
        var profiles = new GameProfileService(mapper, null, null, null, null, null, null, ZoneOffset.UTC);
        return new GameApiController(null, profiles, ZoneOffset.UTC, Clock.fixed(Instant.EPOCH, ZoneOffset.UTC));
    }

    private static final class StubMapper implements GameProfileMapper {
        RuntimeException boom;
        @Override public int upsertProfile(long userId, String nickname) { return 0; }
        @Override public int touchSeen(long userId) { return 0; }
        @Override public ProfileRow profile(long userId) { return null; }
        @Override public int renameProfile(long userId, String nickname) { return 0; }
        @Override public int ping() {
            if (boom != null) throw boom;
            return 1;
        }
    }

    @Test
    void healthReportsMysqlTrueWhenPingSucceeds() {
        var resp = controller(new StubMapper()).health();
        assertNotNull(resp.data());
        assertEquals(Boolean.TRUE, resp.data().get("mysql"));
        assertEquals(Boolean.TRUE, resp.data().get("module"));
    }

    @Test
    void healthReportsMysqlFalseWhenDbDown() {
        var m = new StubMapper();
        m.boom = new RuntimeException("connection refused");
        var resp = controller(m).health();
        assertEquals(Boolean.FALSE, resp.data().get("mysql"));
    }
}
