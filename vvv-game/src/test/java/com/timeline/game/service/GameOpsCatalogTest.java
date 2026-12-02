package com.timeline.game.service;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.io.Reader;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.Statement;
import java.util.List;

import org.apache.ibatis.jdbc.ScriptRunner;
import org.h2.jdbcx.JdbcDataSource;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import com.timeline.game.persistence.GameOpsMapper;

/**
 * GameOpsCatalog：运营目录的内存快照。钉三件事——
 * ① 种子数值 = 现常量（Coins.TICKETS / Ruleset.PRESETS），上线行为零变化（spec §7.6）；
 * ② enabled=false 的场地不可解析（venue() → null），且只在 refresh 后生效；
 * ③ maybeRefresh 按间隔闸门：未到点绝不重读库。
 */
class GameOpsCatalogTest {

    private Connection conn;
    private JdbcDataSource ds;

    @BeforeEach
    void setUp() throws Exception {
        ds = new JdbcDataSource();
        ds.setURL("jdbc:h2:mem:ops_" + System.nanoTime()
            + ";MODE=MySQL;DATABASE_TO_LOWER=TRUE;DB_CLOSE_DELAY=-1");
        ds.setUser("sa");
        conn = ds.getConnection();
        try (Reader r = openH2Schema()) {
            ScriptRunner runner = new ScriptRunner(conn);
            runner.setSendFullScript(false);
            runner.setStopOnError(true);
            runner.setLogWriter(new PrintWriter(new NullWriter()));
            runner.setErrorLogWriter(null);
            runner.runScript(r);
        }
        // ScriptRunner 把连接 autoCommit 关掉了且只在 runScript 末尾提交：
        // 测试里后续裸 UPDATE 必须自己处于提交模式，否则 MyBatis 的另一条连接读不到（实测踩过）。
        conn.setAutoCommit(true);
    }

    private static Reader openH2Schema() {
        InputStream in = GameOpsCatalogTest.class.getClassLoader()
            .getResourceAsStream("db/game/h2-schema.sql");
        assertNotNull(in, "h2-schema.sql 不在测试 classpath 上");
        return new InputStreamReader(in, StandardCharsets.UTF_8);
    }

    private static final class NullWriter extends java.io.Writer {
        @Override public void write(char[] cbuf, int off, int len) {}
        @Override public void flush() {}
        @Override public void close() {}
    }

    /**
     * mapper 走 MyBatis 注解代理的最小装配（Environment 接同一 H2 库，与 GamePersistenceH2Test 同款），
     * 再加一层 JDK 代理模拟生产 SqlSessionTemplate 的"每调用开/关一个会话"——catalog 常驻同一个
     * mapper 反复重跑同一条 SELECT，若共用一个常开会话，MyBatis 会话级本地缓存会让 refresh()
     * 永远读到旧行（实测踩过）。每调用新会话则与线上行为一致。
     */
    private GameOpsMapper mapper() {
        org.apache.ibatis.mapping.Environment env = new org.apache.ibatis.mapping.Environment(
            "h2", new org.apache.ibatis.transaction.jdbc.JdbcTransactionFactory(), ds);
        org.apache.ibatis.session.Configuration cfg = new org.apache.ibatis.session.Configuration(env);
        cfg.addMapper(GameOpsMapper.class);
        org.apache.ibatis.session.SqlSessionFactory f =
            new org.apache.ibatis.session.SqlSessionFactoryBuilder().build(cfg);
        return (GameOpsMapper) java.lang.reflect.Proxy.newProxyInstance(
            GameOpsMapper.class.getClassLoader(), new Class<?>[]{GameOpsMapper.class},
            (proxy, method, args) -> {
                try (org.apache.ibatis.session.SqlSession s = f.openSession(true)) {
                    return method.invoke(s.getMapper(GameOpsMapper.class), args);
                }
            });
    }

    private void sql(String stmt) throws Exception {
        try (Statement st = conn.createStatement()) { st.executeUpdate(stmt); }
    }

    @Test
    void seedsMatchCurrentConstants() {
        GameOpsCatalog c = new GameOpsCatalog(mapper(), 30_000);
        List<GameOpsCatalog.Venue> venues = c.venues();
        assertEquals(36, venues.size());
        // 展示序 = sort_order 升序：首 (2,beginner,free)，末 (4,expert,advanced)
        assertEquals("beginner", venues.get(0).presetId());
        assertEquals("free", venues.get(0).ticketId());
        assertEquals("expert", venues.get(35).presetId());
        assertEquals("advanced", venues.get(35).ticketId());
        // fee/reward = Coins.TICKETS 现值（R1 种子全组合）
        GameOpsCatalog.Venue std = c.venue(2, "standard", "standard");
        assertEquals(50, std.fee());
        assertEquals(80, std.reward());
        assertEquals(160, c.venue(4, "expert", "advanced").reward());
        assertEquals(0, c.venue(3, "advanced", "free").fee());
        // 种子外的三元组（capacity=5）解析不到
        assertNull(c.venue(5, "standard", "standard"));

        List<GameOpsCatalog.Preset> presets = c.presets();
        assertEquals(4, presets.size());
        GameOpsCatalog.Preset standard = presets.stream()
            .filter(p -> p.id().equals("standard")).findFirst().orElseThrow();
        // = Ruleset.PRESETS.standard 现值：10×1、20s、有提示
        assertEquals(10, standard.boardSize());
        assertEquals(1, standard.planeCount());
        assertEquals(20, standard.turnSeconds());
        assertTrue(standard.hintAllowed());
        assertTrue(standard.enabled());
    }

    @Test
    void disableOnlyVisibleAfterDueRefresh() throws Exception {
        GameOpsCatalog c = new GameOpsCatalog(mapper(), 30_000);
        sql("UPDATE game_venue SET enabled=0 "
            + "WHERE capacity=2 AND preset='standard' AND ticket='standard'");
        long t0 = 1_795_000_000_000L;
        // 构造后的首次到点刷新（lastRefresh=0 ⇒ 首次必刷）：停用生效
        assertTrue(c.maybeRefresh(t0));
        assertNull(c.venue(2, "standard", "standard"));
        assertEquals(35, c.venues().size());
        // 未到间隔：绝不重读——库里改回来也看不见
        sql("UPDATE game_venue SET enabled=1 "
            + "WHERE capacity=2 AND preset='standard' AND ticket='standard'");
        assertFalse(c.maybeRefresh(t0 + 29_999));
        assertNull(c.venue(2, "standard", "standard"));
        // 到点：重读生效
        assertTrue(c.maybeRefresh(t0 + 30_000));
        assertEquals(50, c.venue(2, "standard", "standard").fee());
        assertEquals(36, c.venues().size());
    }

    @Test
    void adminRefreshTakesEffectImmediately() throws Exception {
        GameOpsCatalog c = new GameOpsCatalog(mapper(), 600_000);
        sql("UPDATE game_venue SET fee=77 WHERE capacity=2 AND preset='standard' AND ticket='standard'");
        assertEquals(50, c.venue(2, "standard", "standard").fee()); // 未刷：仍旧值
        c.refresh();                                                // admin 写后立即刷（Task 7 用法）
        assertEquals(77, c.venue(2, "standard", "standard").fee());
    }
}
