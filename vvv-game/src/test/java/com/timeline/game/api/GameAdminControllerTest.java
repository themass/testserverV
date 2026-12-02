package com.timeline.game.api;

import com.timeline.game.config.AdminTokenSource;
import com.timeline.game.persistence.GameAdminLogMapper;
import com.timeline.game.persistence.GameOpsMapper;
import com.timeline.game.service.GameHub;
import com.timeline.game.service.GameOpsCatalog;

import jakarta.servlet.http.HttpServletRequest;
import org.apache.ibatis.jdbc.ScriptRunner;
import org.apache.ibatis.mapping.Environment;
import org.apache.ibatis.session.Configuration;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;
import org.apache.ibatis.transaction.jdbc.JdbcTransactionFactory;
import org.h2.jdbcx.JdbcDataSource;
import org.junit.jupiter.api.Test;

import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.io.Reader;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.time.Clock;
import java.time.Instant;
import java.time.ZoneOffset;
import java.util.List;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * /api/game/v1/admin 路由族（运营层 §5.3/§5.4，2026-12-02）。
 *
 * <p>不经 MockMvc（vvv-game 测试面不引 spring-test，与 adGate/venueRows 同款打法）：
 * 直接调 handler，请求用 jakarta HttpServletRequest 的 JDK 代理（只实现 getHeader）。
 * 钉计划 Step 1 的六件事：①无 tokenSource（或 token 空串）⇒ 全路由 ADMIN_DISABLED
 * ——"未配置即关闭"，不是 404 之外的旁路；②错 token ⇒ NOT_AUTHED；③对 token ⇒
 * venues 36 行（含停用行与 enabled/sortOrder 字段，admin 面不裁字段）；④改 fee 后
 * 同一个 catalog 实例读到新值（handler 调 catalog.refresh()）且写 game_admin_log
 * 审计行（who=admin，payload 截 512，at_ms=请求时钟）；⑤非法 fee（-1、1000、非整数）
 * 拒绝且不落库不审计；⑥POST 新 preset id 拒绝（R2 只改种子行）。
 * 另钉：停用 preset 连带其 venue 从可进目录消失（venue() 解析含 preset.enabled 级联）、
 * rooms 出参装配、economy/status 计数。
 */
class GameAdminControllerTest {

    private static final long NOW = 1_765_000_000_000L;
    private static final String SECRET = "sekret-token";

    // ---------------------------------------------------------------- 夹具

    private static SqlSessionFactory h2() throws Exception {
        JdbcDataSource ds = new JdbcDataSource();
        ds.setURL("jdbc:h2:mem:admin_" + System.nanoTime()
            + ";MODE=MySQL;DATABASE_TO_LOWER=TRUE;DB_CLOSE_DELAY=-1");
        ds.setUser("sa");
        try (Connection c = ds.getConnection();
             Reader r = new InputStreamReader(
                 GameAdminControllerTest.class.getClassLoader()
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
        cfg.addMapper(GameAdminLogMapper.class);
        return new SqlSessionFactoryBuilder().build(cfg);
    }

    /** 每调用开/关一个会话（模拟生产 SqlSessionTemplate；常驻会话本地缓存会读旧行）。 */
    private static <T> T proxy(Class<T> iface, SqlSessionFactory f) {
        return iface.cast(java.lang.reflect.Proxy.newProxyInstance(
            iface.getClassLoader(), new Class<?>[]{iface},
            (p, method, args) -> {
                try (SqlSession s = f.openSession(true)) {
                    return method.invoke(s.getMapper(iface), args);
                }
            }));
    }

    /** 只实现 getHeader 的请求代理：X-Admin-Token 恒回 token。 */
    private static HttpServletRequest req(String token) {
        return (HttpServletRequest) java.lang.reflect.Proxy.newProxyInstance(
            HttpServletRequest.class.getClassLoader(),
            new Class<?>[]{HttpServletRequest.class},
            (p, m, args) -> "getHeader".equals(m.getName()) ? token : null);
    }

    /** 测试自建 catalog（断言"下轮读到新值"要拿同一个实例）。 */
    private static GameAdminController controller(SqlSessionFactory f, GameOpsCatalog catalog,
                                                  AdminTokenSource src, GameHub hub) {
        return new GameAdminController(proxy(GameOpsMapper.class, f), catalog, hub,
            proxy(GameAdminLogMapper.class, f), src,
            Clock.fixed(Instant.ofEpochMilli(NOW), ZoneOffset.UTC));
    }

    private static GameOpsCatalog catalog(SqlSessionFactory f) {
        return new GameOpsCatalog(proxy(GameOpsMapper.class, f), 30_000);
    }

    private static AdminTokenSource token(String t) { return () -> t; }

    private static List<GameAdminLogMapper.LogRow> logs(SqlSessionFactory f) {
        return proxy(GameAdminLogMapper.class, f).logs(50);
    }

    // ---------------------------------------------------------------- 守卫

    @Test
    void 未配tokenSource或token为空整族ADMIN_DISABLED() throws Exception {
        SqlSessionFactory f = h2();
        GameAdminController c = controller(f, catalog(f), null, null);
        HttpServletRequest r = req("anything");
        assertNotEquals(0, c.venues(r).errno());
        assertTrue(c.venues(r).error().startsWith("ADMIN_DISABLED"));
        assertTrue(c.venueUpdate(r, Map.of("capacity", 2, "preset", "standard",
            "ticket", "standard", "fee", 60)).error().startsWith("ADMIN_DISABLED"));
        assertTrue(c.rulePresets(r).error().startsWith("ADMIN_DISABLED"));
        assertTrue(c.rulePresetUpdate(r, Map.of("id", "standard", "turnSeconds", 30))
            .error().startsWith("ADMIN_DISABLED"));
        assertTrue(c.rooms(r).error().startsWith("ADMIN_DISABLED"));
        assertTrue(c.roomClose(r, Map.of("roomCode", "111111")).error().startsWith("ADMIN_DISABLED"));
        assertTrue(c.economyStatus(r).error().startsWith("ADMIN_DISABLED"));
        // 空串 token = 未配置（Secrets 缺省语义），带对空头也不放行
        GameAdminController c2 = controller(f, catalog(f), token(""), null);
        assertTrue(c2.venues(req("")).error().startsWith("ADMIN_DISABLED"));
    }

    @Test
    void token不对NOT_AUTHED对token回36行含停用与enabled字段() throws Exception {
        SqlSessionFactory f = h2();
        GameAdminController c = controller(f, catalog(f), token(SECRET), null);
        assertTrue(c.venues(req("wrong")).error().startsWith("NOT_AUTHED"));
        assertNull(c.adminGate(req(SECRET)));
        var resp = c.venues(req(SECRET));
        assertEquals(0, resp.errno());
        List<Map<String, Object>> rows = resp.data();
        assertEquals(36, rows.size());                                  // 种子全量
        Map<String, Object> first = rows.get(0);                        // sort_order=0
        assertEquals(2, first.get("capacity"));
        assertEquals("beginner", first.get("preset"));
        assertEquals("free", first.get("ticket"));
        assertEquals("免费", first.get("label"));
        assertEquals(0, first.get("fee"));
        assertEquals(0, first.get("reward"));
        assertEquals(1, first.get("enabled"));                          // admin 面带开关字段
        assertEquals(0, first.get("sortOrder"));
        assertEquals(8, first.size());
    }

    // ---------------------------------------------------------------- venue 写

    @Test
    void 改fee下轮catalog读到新值并落审计行() throws Exception {
        SqlSessionFactory f = h2();
        GameOpsCatalog cat = catalog(f);
        GameAdminController c = controller(f, cat, token(SECRET), null);
        var resp = c.venueUpdate(req(SECRET), Map.of("capacity", 2, "preset", "standard",
            "ticket", "standard", "fee", 60));
        assertEquals(0, resp.errno());
        assertEquals(60, cat.venue(2, "standard", "standard").fee());   // handler 已 refresh
        var ls = logs(f);
        assertEquals(1, ls.size());
        assertEquals("admin", ls.get(0).who());
        assertEquals("venue.update", ls.get(0).action());
        assertTrue(ls.get(0).payload().contains("\"fee\":60"));
        assertEquals(NOW, ls.get(0).atMs());
    }

    @Test
    void 非法fee拒绝不落库不审计() throws Exception {
        SqlSessionFactory f = h2();
        GameOpsCatalog cat = catalog(f);
        GameAdminController c = controller(f, cat, token(SECRET), null);
        for (Object bad : new Object[]{-1, 1000, "50"}) {
            assertNotEquals(0, c.venueUpdate(req(SECRET), Map.of("capacity", 2,
                "preset", "standard", "ticket", "standard", "fee", bad)).errno());
        }
        assertEquals(50, cat.venue(2, "standard", "standard").fee());   // 分毫未动
        assertTrue(logs(f).isEmpty());
        // 无任何可改字段也算非法（UPDATE 不能没有 SET 列）
        assertNotEquals(0, c.venueUpdate(req(SECRET), Map.of("capacity", 2,
            "preset", "standard", "ticket", "standard")).errno());
    }

    @Test
    void 无此venue行回VENUE_NOT_FOUND且不审计() throws Exception {
        SqlSessionFactory f = h2();
        GameAdminController c = controller(f, catalog(f), token(SECRET), null);
        // 形状合法（capacity 在 2..4）但三元组无行 → 引用不存在（R2：只改种子行）
        var resp = c.venueUpdate(req(SECRET), Map.of("capacity", 2,
            "preset", "standard", "ticket", "mytest", "fee", 10));
        assertTrue(resp.error().startsWith("VENUE_NOT_FOUND"));
        assertTrue(logs(f).isEmpty());
    }

    // ---------------------------------------------------------------- preset 写

    @Test
    void preset改参数走validate等价校验未知id拒绝() throws Exception {
        SqlSessionFactory f = h2();
        GameOpsCatalog cat = catalog(f);
        GameAdminController c = controller(f, cat, token(SECRET), null);
        // 未知 id：只改种子预设，不新建（R2）
        assertTrue(c.rulePresetUpdate(req(SECRET), Map.of("id", "mytest", "boardSize", 8))
            .error().startsWith("PRESET_NOT_FOUND"));
        // 部分字段：与现值合并后整体校验；turnSeconds 17 不在词表 → BAD_RULES 不写
        assertNotEquals(0, c.rulePresetUpdate(req(SECRET),
            Map.of("id", "standard", "turnSeconds", 17)).errno());
        // planeCount 越密度界（board 10 ⇒ max 3）
        assertNotEquals(0, c.rulePresetUpdate(req(SECRET),
            Map.of("id", "standard", "planeCount", 9)).errno());
        var stdNow = cat.presets().stream()
            .filter(p -> p.id().equals("standard")).findFirst().orElseThrow();
        assertEquals(10, stdNow.boardSize());                           // 未写：参数分毫未动
        // 合法：只改 turnSeconds，其余保持现值
        assertEquals(0, c.rulePresetUpdate(req(SECRET),
            Map.of("id", "standard", "turnSeconds", 30)).errno());
        var std = cat.presets().stream().filter(p -> p.id().equals("standard")).findFirst().orElseThrow();
        assertEquals(30, std.turnSeconds());
        assertEquals(10, std.boardSize());
        assertEquals(1, logs(f).size());
        assertEquals("preset.update", logs(f).get(0).action());
    }

    @Test
    void 停用preset连带其场地从可进目录消失可恢复() throws Exception {
        SqlSessionFactory f = h2();
        GameOpsCatalog cat = catalog(f);
        GameAdminController c = controller(f, cat, token(SECRET), null);
        assertEquals(36, cat.venues().size());
        assertEquals(0, c.rulePresetUpdate(req(SECRET),
            Map.of("id", "expert", "enabled", false)).errno());
        assertEquals(27, cat.venues().size());                          // expert 三档全不可进
        assertNull(cat.venue(2, "expert", "free"));
        assertEquals(36, cat.allVenues().size());                       // 行还在，只是级联停用
        // 恢复
        assertEquals(0, c.rulePresetUpdate(req(SECRET),
            Map.of("id", "expert", "enabled", true)).errno());
        assertEquals(36, cat.venues().size());
    }

    // ---------------------------------------------------------------- rooms 与 economy

    @Test
    void hub未装配rooms回UNSUPPORTED快照装配纯函数可测() throws Exception {
        SqlSessionFactory f = h2();
        GameAdminController c = controller(f, catalog(f), token(SECRET), null);
        assertTrue(c.rooms(req(SECRET)).error().startsWith("UNSUPPORTED"));
        assertTrue(c.roomClose(req(SECRET), Map.of("roomCode", "111111"))
            .error().startsWith("UNSUPPORTED"));
        // 装配映射不依赖 Hub 实例（Hub 行为已在 GameHubTest 钉死）
        var rows = GameAdminController.roomRows(List.of(
            new GameHub.RoomBrief("111111", "10", List.of("10", "20"), 5000)));
        assertEquals(1, rows.size());
        assertEquals("111111", rows.get(0).get("roomCode"));
        assertEquals("10", rows.get(0).get("hostId"));
        assertEquals(List.of("10", "20"), rows.get(0).get("memberIds"));
        assertEquals(5000L, rows.get(0).get("idleMs"));                 // long 装箱
    }

    @Test
    void economyStatus给出四个计数() throws Exception {
        SqlSessionFactory f = h2();
        GameAdminController c = controller(f, catalog(f), token(SECRET), null);
        var resp = c.economyStatus(req(SECRET));
        assertEquals(0, resp.errno());
        assertEquals(36, resp.data().get("venuesEnabled"));
        assertEquals(4, resp.data().get("presetsEnabled"));
        assertEquals(-1, resp.data().get("roomsOpen"));                 // hub 未装配 = -1
        assertEquals(30_000L, resp.data().get("refreshMs"));
    }
}
