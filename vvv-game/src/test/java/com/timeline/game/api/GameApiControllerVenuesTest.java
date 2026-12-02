package com.timeline.game.api;

import com.timeline.game.persistence.GameOpsMapper;
import com.timeline.game.service.GameOpsCatalog;

import org.apache.ibatis.jdbc.ScriptRunner;
import org.apache.ibatis.session.Configuration;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;
import org.apache.ibatis.mapping.Environment;
import org.apache.ibatis.transaction.jdbc.JdbcTransactionFactory;
import org.h2.jdbcx.JdbcDataSource;
import org.junit.jupiter.api.Test;

import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.io.Reader;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.time.Clock;
import java.time.Instant;
import java.time.ZoneOffset;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;

/**
 * GET /venues 的出参装配（运营层 §5.3，2026-12-02）。
 *
 * <p>不经 MockMvc（vvv-game 测试面不引 spring-test，与 adGate 测试同款打法）：直接调
 * controller 的包内 venueRows()。钉三件事：种子 36 行全出、字段名与 wire 词表一致
 * （capacity/preset/ticket/label/fee/reward，enabled 不外泄）、ops 未装配回 null
 * （路由层转 UNSUPPORTED → 客户端回退打包常量，Review Focus #5）。
 */
class GameApiControllerVenuesTest {

    private static GameApiController withOps(GameOpsMapper mapper) {
        GameOpsCatalog ops = new GameOpsCatalog(mapper, 30_000);
        return new GameApiController(null, null, ZoneOffset.UTC,
            Clock.fixed(Instant.EPOCH, ZoneOffset.UTC), null, false, null, ops);
    }

    private static GameOpsMapper h2Mapper() throws Exception {
        JdbcDataSource ds = new JdbcDataSource();
        ds.setURL("jdbc:h2:mem:venues_" + System.nanoTime()
            + ";MODE=MySQL;DATABASE_TO_LOWER=TRUE;DB_CLOSE_DELAY=-1");
        ds.setUser("sa");
        try (Connection c = ds.getConnection();
             Reader r = new InputStreamReader(
                 GameApiControllerVenuesTest.class.getClassLoader()
                     .getResourceAsStream("db/game/h2-schema.sql"), StandardCharsets.UTF_8)) {
            ScriptRunner runner = new ScriptRunner(c);
            runner.setSendFullScript(false);
            runner.setStopOnError(true);
            runner.setLogWriter(new PrintWriter(new java.io.Writer() {
                @Override public void write(char[] cbuf, int off, int len) {}
                @Override public void flush() {}
                @Override public void close() {}
            }));
            runner.setErrorLogWriter(null);
            runner.runScript(r);
        }
        Configuration cfg = new Configuration(
            new Environment("h2", new JdbcTransactionFactory(), ds));
        cfg.addMapper(GameOpsMapper.class);
        var factory = new SqlSessionFactoryBuilder().build(cfg);
        // 与生产 SqlSessionTemplate 同款"每调用一个会话"（GameOpsCatalogTest 注释）
        return (GameOpsMapper) java.lang.reflect.Proxy.newProxyInstance(
            GameOpsMapper.class.getClassLoader(), new Class<?>[]{GameOpsMapper.class},
            (proxy, method, args) -> {
                try (SqlSession s = factory.openSession(true)) {
                    return method.invoke(s.getMapper(GameOpsMapper.class), args);
                }
            });
    }

    @Test
    void venuesReturnsAll36SeedRowsWithWireFields() throws Exception {
        var rows = withOps(h2Mapper()).venueRows();
        assertEquals(36, rows.size());
        Map<String, Object> first = rows.get(0);   // sort_order=0：(2,beginner,free)
        assertEquals(2, first.get("capacity"));
        assertEquals("beginner", first.get("preset"));
        assertEquals("free", first.get("ticket"));
        assertEquals("免费", first.get("label"));
        assertEquals(0, first.get("fee"));
        assertEquals(0, first.get("reward"));
        // enabled 不出 wire：只回真能进的场地
        assertEquals(6, first.size());
    }

    @Test
    void missingOpsReportsNullForUnsupportedRoute() {
        GameApiController c = new GameApiController(null, null, ZoneOffset.UTC,
            Clock.fixed(Instant.EPOCH, ZoneOffset.UTC), null, false, null, null);
        assertNull(c.venueRows());
    }
}
