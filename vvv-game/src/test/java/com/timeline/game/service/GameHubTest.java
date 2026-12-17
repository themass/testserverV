package com.timeline.game.service;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;
import com.timeline.game.api.GameConnection;
import com.timeline.game.domain.Coins;
import com.timeline.game.domain.Mulberry32;
import com.timeline.game.domain.Rank;
import com.timeline.game.persistence.GameCoinLedgerMapper;
import com.timeline.game.persistence.GameCampaignMapper;
import com.timeline.game.persistence.GameMatchMapper;
import com.timeline.game.persistence.GameMatchPlayerMapper;
import com.timeline.game.persistence.GameOpsMapper;
import com.timeline.game.persistence.GameProfileMapper;
import com.timeline.game.persistence.GameProgressMapper;
import com.timeline.game.persistence.GameSeasonMapper;
import com.timeline.game.persistence.GameShotMapper;
import com.timeline.game.persistence.GameWalletMapper;
import com.timeline.game.protocol.GameEnvelopeCodec;

import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.time.ZoneId;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicLong;
import java.util.function.Supplier;

import org.apache.ibatis.jdbc.ScriptRunner;
import org.apache.ibatis.mapping.Environment;
import org.apache.ibatis.session.Configuration;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;
import org.apache.ibatis.transaction.jdbc.JdbcTransactionFactory;
import org.h2.jdbcx.JdbcDataSource;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Disabled;
import org.junit.jupiter.api.Test;

/**
 * GameHub 在 H2（MODE=MySQL）上的行为对拍（TS hub-e2e / hub-lifecycle / hub-p2 / hub-p3 /
 * hub-room-list 五套测试的 Java 移植，建库方式与 GameSettlementServiceTest 同款）。
 *
 * <p>夹具口径：
 * <ul>
 *   <li>假连接 FakeConn 记录每一帧 wire JSON（TS inbox 直译），断言全部走事件名 + data；</li>
 *   <li>假时钟 AtomicLong 起于赛季 1（AT 早于 SEASON_EPOCH_MS），跨季测试再推过季界；</li>
 *   <li>房间号来自确定性队列（碰撞重试用例单独给短队列）；</li>
 *   <li>匹配默认开补位（1ms 即补，perCapacity）；queueTimeout 用例单独建"补位关闭"的 Hub；</li>
 *   <li>身份走握手 onConnect(clientId, conn, userId, name)——TS 的 auth/token 夹具整体不再存在，
 *       但顶号显式 close、旧 socket 断线无害、重连补快照等语义逐一保留。</li>
 * </ul>
 */
class GameHubTest {

    private static final ZoneId ZONE = ZoneId.of("Asia/Shanghai");
    /** 赛季 1 内的固定时刻（与 GameSettlementServiceTest 同基准）。 */
    private static final long AT = 1_795_000_000_000L;
    private static final String RULES =
        "{\"boardSize\":10,\"planeCount\":1,\"turnSeconds\":20,\"hintAllowed\":false}";

    private final ObjectMapper mapper = new ObjectMapper();
    private final AtomicLong clock = new AtomicLong(AT);

    private SqlSession session;
    private SqlSessionFactory factory;
    private GameMatchMapper matchMapper;
    private GameWalletMapper walletMapper;
    private GameWalletService wallet;
    private GameProfileService profiles;
    private GameHub hub;
    private final Map<String, FakeConn> conns = new HashMap<>();
    private final Map<String, Long> seqs = new HashMap<>();
    private long fundSeq = 0;

    /** 假连接（TS inbox 直译）：记录每一帧，close() 记标志。 */
    private final class FakeConn implements GameConnection {
        final List<JsonNode> frames = new ArrayList<>();
        boolean closed = false;

        @Override public void send(String json) {
            try { frames.add(mapper.readTree(json)); }
            catch (Exception e) { throw new IllegalStateException(e); }
        }
        @Override public void close() { closed = true; }
    }

    // ================================================================ 装配

    @BeforeEach
    void setUp() throws Exception {
        JdbcDataSource ds = new JdbcDataSource();
        ds.setURL("jdbc:h2:mem:hub_" + System.nanoTime()
            + ";MODE=MySQL;DATABASE_TO_LOWER=TRUE;DB_CLOSE_DELAY=-1");
        ds.setUser("sa");
        try (Connection c = ds.getConnection(); Reader r = openH2Schema()) {
            ScriptRunner runner = new ScriptRunner(c);
            runner.setSendFullScript(false);
            runner.setStopOnError(true);
            runner.setLogWriter(new java.io.PrintWriter(new java.io.Writer() {
                @Override public void write(char[] cbuf, int off, int len) {}
                @Override public void flush() {}
                @Override public void close() {}
            }));
            runner.setErrorLogWriter(null);
            runner.runScript(r);
        }
        Configuration cfg = new Configuration(
            new Environment("h2", new JdbcTransactionFactory(), ds));
        cfg.addMapper(GameProfileMapper.class);
        cfg.addMapper(GameProgressMapper.class);
        cfg.addMapper(GameWalletMapper.class);
        cfg.addMapper(GameCoinLedgerMapper.class);
        cfg.addMapper(GameMatchMapper.class);
        cfg.addMapper(GameMatchPlayerMapper.class);
        cfg.addMapper(GameSeasonMapper.class);
        cfg.addMapper(GameShotMapper.class);
        cfg.addMapper(GameOpsMapper.class);
        cfg.addMapper(GameCampaignMapper.class);
        factory = new SqlSessionFactoryBuilder().build(cfg);
        session = factory.openSession(true);
        matchMapper = session.getMapper(GameMatchMapper.class);
        walletMapper = session.getMapper(GameWalletMapper.class);
        wallet = new GameWalletService(walletMapper, session.getMapper(GameCoinLedgerMapper.class));
        profiles = new GameProfileService(session.getMapper(GameProfileMapper.class),
            session.getMapper(GameProgressMapper.class), walletMapper,
            session.getMapper(GameCoinLedgerMapper.class), matchMapper, null, null, ZONE);
            // 登录礼腿对 Hub 测试关（walletService=null）：对局用例的余额断言不掺 +50；
            // 登录礼本身由 LoginGrantWiringTest 在服务层钉住。
        // 默认开补位（1ms 即补）；queueTimeout 用例另行建"补位关闭"的 Hub
        hub = makeHub(Matchmaking.perCapacity(null, Map.of(2, 1L, 3, 1L, 4, 1L)),
            cyclingCodes("111111", "222222", "333333", "444444", "555555",
                "666666", "777777", "888888", "999999"), null, null);
    }

    @AfterEach
    void tearDown() {
        if (session != null) session.close();
    }

    private static Reader openH2Schema() {
        InputStream in = GameHubTest.class.getClassLoader()
            .getResourceAsStream("db/game/h2-schema.sql");
        assertNotNull(in, "h2-schema.sql 不在测试 classpath 上");
        return new InputStreamReader(in, StandardCharsets.UTF_8);
    }

    private GameHub makeHub(Matchmaking mm, Supplier<String> codes,
                            GameHub.SeasonResetHook hook, GameHub.TxRunner tx) {
        return new GameHub(mapper, clock::get, ZONE, profiles, wallet,
            new GameSettlementService(matchMapper, session.getMapper(GameMatchPlayerMapper.class),
                session.getMapper(GameProgressMapper.class),
                session.getMapper(GameProfileMapper.class), wallet,
                session.getMapper(GameShotMapper.class), ZONE),
            mm, codes, Mulberry32.of(42), hook, tx);
    }

    /** 广告腿版 makeHub（2026-12-01 三端开工）：注入 challenge 账 + requireCallback 开关。 */
    private GameHub makeAdHub(GameAdService adService, boolean requireCallback) {
        return new GameHub(mapper, clock::get, ZONE, profiles, wallet,
            new GameSettlementService(matchMapper, session.getMapper(GameMatchPlayerMapper.class),
                session.getMapper(GameProgressMapper.class),
                session.getMapper(GameProfileMapper.class), wallet,
                session.getMapper(GameShotMapper.class), ZONE),
            new Matchmaking(), cyclingCodes("111111"), Mulberry32.of(42), null, null,
            adService, requireCallback);
    }

    /** 确定性房间号：按序取，最后一个可重复（给碰撞重试留尾巴；正常用例用不到这么深）。 */
    private static Supplier<String> cyclingCodes(String... codes) {
        Deque<String> deque = new ArrayDeque<>(List.of(codes));
        return () -> deque.size() > 1 ? deque.poll() : deque.peek();
    }

    /**
     * ops 目录版 mapper：每调用开/关一个会话（模拟生产 SqlSessionTemplate）。
     * 常驻会话的 MyBatis 本地缓存会让 catalog.refresh() 永远读到旧行（GameOpsCatalogTest 实测踩过）。
     */
    private GameOpsMapper opsMapper() {
        return (GameOpsMapper) java.lang.reflect.Proxy.newProxyInstance(
            GameOpsMapper.class.getClassLoader(), new Class<?>[]{GameOpsMapper.class},
            (proxy, method, args) -> {
                try (SqlSession s = factory.openSession(true)) {
                    return method.invoke(s.getMapper(GameOpsMapper.class), args);
                }
            });
    }

    /** 运营层扩展 Hub（2026-12-02 spec §5.2）：venue 门 + 目录价扣费。 */
    private GameHub makeOpsHub(GameOpsCatalog ops) {
        return new GameHub(mapper, clock::get, ZONE, profiles, wallet,
            new GameSettlementService(matchMapper, session.getMapper(GameMatchPlayerMapper.class),
                session.getMapper(GameProgressMapper.class),
                session.getMapper(GameProfileMapper.class), wallet,
                session.getMapper(GameShotMapper.class), ZONE),
            Matchmaking.perCapacity(null, Map.of(2, 1L, 3, 1L, 4, 1L)),
            cyclingCodes("111111", "222222", "333333"), Mulberry32.of(42), null, null,
            null, false, ops);
    }

    /** 房间 TTL 版 Hub（2026-12-02 运营层 §5.1）：tick 第 5 步回收好友房。 */
    private GameHub makeRoomTtlHub(GameHub.RoomTtl ttl) {
        return new GameHub(mapper, clock::get, ZONE, profiles, wallet,
            new GameSettlementService(matchMapper, session.getMapper(GameMatchPlayerMapper.class),
                session.getMapper(GameProgressMapper.class),
                session.getMapper(GameProfileMapper.class), wallet,
                session.getMapper(GameShotMapper.class), ZONE),
            Matchmaking.perCapacity(null, Map.of(2, 1L, 3, 1L, 4, 1L)),
            cyclingCodes("111111", "222222", "333333"), Mulberry32.of(42), null, null,
            null, false, null, ttl);
    }

    /** campaign 进度 mapper 版 opsMapper()：每调用开会话（结算写、解锁读都看最新行）。 */
    private GameCampaignMapper campaignMapper() {
        return (GameCampaignMapper) java.lang.reflect.Proxy.newProxyInstance(
            GameCampaignMapper.class.getClassLoader(), new Class<?>[]{GameCampaignMapper.class},
            (proxy, method, args) -> {
                try (SqlSession s = factory.openSession(true)) {
                    return method.invoke(s.getMapper(GameCampaignMapper.class), args);
                }
            });
    }

    /** 闯关版 Hub（2026-12-02 运营层 §5.5）：目录 + 进度服务 + 结算 campaign 腿。 */
    private GameHub makeCampaignHub(GameOpsCatalog ops, GameCampaignService campaign) {
        return makeCampaignHub(ops, campaign, Mulberry32.of(42));
    }

    private GameHub makeCampaignHub(GameOpsCatalog ops, GameCampaignService campaign,
                                    java.util.function.DoubleSupplier rng) {
        return new GameHub(mapper, clock::get, ZONE, profiles, wallet,
            new GameSettlementService(matchMapper, session.getMapper(GameMatchPlayerMapper.class),
                session.getMapper(GameProgressMapper.class),
                session.getMapper(GameProfileMapper.class), wallet,
                session.getMapper(GameShotMapper.class), campaignMapper(), ZONE),
            Matchmaking.perCapacity(null, Map.of(2, 1L, 3, 1L, 4, 1L)),
            cyclingCodes("111111", "222222", "333333"), rng, null, null,
            null, false, ops, null, campaign);
    }

    /** 直改运营表（模拟 admin 写库；session 连接是 autocommit，改完 catalog.refresh 即见）。 */
    private void sql(String stmt) throws Exception {
        try (var st = session.getConnection().createStatement()) { st.executeUpdate(stmt); }
    }

    // ================================================================ 客户端夹具

    /** 握手建连（握手鉴权即认证；TS open+auth 的替代）。 */
    private FakeConn connect(String clientId, long userId, String name) {
        FakeConn conn = new FakeConn();
        conns.put(clientId, conn);
        hub.onConnect(clientId, conn, userId, name);
        return conn;
    }

    private void send(String clientId, String cmd, String dataJson) {
        long seq = seqs.merge(clientId, 1L, Long::sum);
        ObjectNode env = mapper.createObjectNode();
        env.put("v", 1);
        env.put("cmd", cmd);
        env.put("seq", seq);
        try {
            env.set("data", dataJson == null || dataJson.isEmpty()
                ? mapper.createObjectNode() : mapper.readTree(dataJson));
        } catch (Exception e) { throw new IllegalStateException(e); }
        GameEnvelopeCodec.DecodeResult d = GameEnvelopeCodec.decode(mapper, env.toString());
        assertTrue(d.ok(), "测试信封必须可解码: " + cmd);
        hub.onCommand(clientId, d.inbound());
    }

    private void advance(long ms) {
        clock.addAndGet(ms);
        hub.tick(clock.get());
    }

    private List<JsonNode> frames(String clientId, String evt) {
        FakeConn conn = conns.get(clientId);
        if (conn == null) return List.of();
        return conn.frames.stream().filter(f -> evt.equals(f.path("evt").asText())).toList();
    }

    private JsonNode last(String clientId, String evt) {
        List<JsonNode> fs = frames(clientId, evt);
        return fs.isEmpty() ? null : fs.get(fs.size() - 1);
    }

    private int count(String clientId, String evt) { return frames(clientId, evt).size(); }

    /**
     * 最近一次 table.state 里的桌子视图。两种形态都要吃下：
     * 广播的 table.state data 直接就是桌子视图；私有快照 data = {table, game}。
     */
    private JsonNode tableOf(String clientId) {
        JsonNode f = last(clientId, "table.state");
        if (f == null) return mapper.createObjectNode();
        JsonNode data = f.path("data");
        return data.has("table") ? data.path("table") : data;
    }

    private String roomCodeOf(String clientId) { return tableOf(clientId).path("roomCode").asText(); }

    /** 帧里的桌子视图：广播形态 data=桌子视图；私有快照形态 data={table, game}。 */
    private static JsonNode tableViewOf(JsonNode frame) {
        JsonNode data = frame.path("data");
        return data.has("table") ? data.path("table") : data;
    }

    /** 在座真人数（seats 数组含 null 空位，不能直接 size()）。 */
    private int seatedCount(String clientId) {
        int n = 0;
        for (JsonNode s : tableOf(clientId).path("seats")) if (!s.isNull()) n++;
        return n;
    }

    /** 最近一帧 error 的 code；没有 error 帧返回 null。 */
    private String lastErrorCode(String clientId) {
        List<JsonNode> errs = frames(clientId, "error");
        return errs.isEmpty() ? null : errs.get(errs.size() - 1).path("data").path("code").asText();
    }

    private void assertError(String clientId, String code) { assertEquals(code, lastErrorCode(clientId)); }

    /** duel 当前开炮者：摆放完成时 phase.changed 带 turn（wire 口径，不碰内部引擎）。 */
    private String turnOf(String clientId) {
        JsonNode f = last(clientId, "phase.changed");
        assertNotNull(f, "应有 phase.changed 事件");
        String turn = f.path("data").path("turn").asText(null);
        assertNotNull(turn, "duel 的 phase.changed 必须带 turn");
        return turn;
    }

    private void createRoom(String sid, int capacity, boolean listed) {
        send(sid, "room.create",
            "{\"capacity\":" + capacity + ",\"listed\":" + listed + ",\"rules\":" + RULES + "}");
    }

    private void ready(String sid) {
        send(sid, "room.ready", "{\"ready\":true,\"rulesVersion\":"
            + tableOf(sid).path("rulesVersion").asInt() + "}");
    }

    /** 两人好友房摆好进入 duel（TS startDuel 直译：机头 2,2 对 7,7）。 */
    private void startDuel(String sidA, String sidB) {
        createRoom(sidA, 2, false);
        send(sidB, "room.join", "{\"roomCode\":\"" + roomCodeOf(sidA) + "\"}");
        ready(sidA);
        ready(sidB);
        send(sidA, "game.place", "{\"planes\":[{\"row\":2,\"col\":2}]}");
        send(sidB, "game.place", "{\"planes\":[{\"row\":7,\"col\":7}]}");
    }

    /** 轮到谁谁打掉对方机头，对局即结束（TS finishDuel）。 */
    private void finishDuel(String sidA, String sidB) {
        String turn = turnOf(sidA);
        String sid = sidA.equals(turn) ? sidA : sidB;
        int[] head = sidA.equals(turn) ? new int[]{7, 7} : new int[]{2, 2};
        send(sid, "game.fire", "{\"row\":" + head[0] + ",\"col\":" + head[1] + "}");
    }

    /**
     * 余额注入（TS 直发金币的替代：GAME 账目带唯一 id，不触日上限与幂等）。
     * 先走一次 profile() 建档——生产路径上握手/HTTP 首屏总是先建 profile 行；
     * 若让 grant 先单独建钱包，profile() 首见建档的 insertInitial 会撞主键。
     */
    private void fund(long userId, int amount) {
        profiles.profile(userId, null, clock.get());
        wallet.grant(userId, new Coins.CoinOp(Coins.CoinReason.GAME,
            "fund:" + (++fundSeq), String.valueOf(userId), clock.get(), amount), ZONE);
    }

    private int balance(long userId) {
        return profiles.profile(userId, null, clock.get()).coins().balance();
    }

    private int matchRowCount() throws Exception {
        try (var st = session.getConnection().createStatement();
             var rs = st.executeQuery("SELECT COUNT(*) FROM game_match")) {
            rs.next();
            return rs.getInt(1);
        }
    }

    /** 桌已随结算关闭时，从流水 game 账目反推 gameId（幂等键 game:{gameId}:{uid}）。 */
    private String gameIdFromLedger(long uid) {
        for (var e : profiles.coinsLedger(uid).entries()) {
            if ("game".equals(e.reason())) {
                String key = e.entryKey();
                // 去头 game: 去尾 :uid，剩下就是 gameId（本身可含冒号：{tableId}:{n}）。
                return key.substring("game:".length(), key.lastIndexOf(':'));
            }
        }
        throw new AssertionError("流水里没有 game 账目");
    }

    // ================================================================ 好友房（hub-e2e）

    @Test
    void 建二人好友房加入准备后进入duel并收到私有快照() {
        connect("s1", 10, "小明");
        connect("s2", 20, "小红");
        createRoom("s1", 2, false);
        assertEquals("waiting", tableOf("s1").path("phase").asText());
        send("s2", "room.join", "{\"roomCode\":\"" + roomCodeOf("s1") + "\"}");
        assertEquals("20", tableOf("s2").path("seats").get(1).path("playerId").asText());
        ready("s1");
        ready("s2");
        // 双方进入摆放：全员各收到一条带 game 节点的私有快照（broadcastStart 的 state 半边）
        assertEquals("in_game", tableOf("s1").path("phase").asText());
        JsonNode snap = last("s2", "table.state").path("data");
        assertTrue(snap.has("game"));
        assertEquals("duel", snap.path("game").path("mode").asText());
        assertNotNull(snap.path("game").path("deadlineAt"));
        assertEquals("10", tableOf("s2").path("hostId").asText()); // 好友房有房主
    }

    @Test
    void 加入不存在的房间返回ROOM_NOT_FOUND() {
        connect("s1", 10, null);
        send("s1", "room.join", "{\"roomCode\":\"999999\"}");
        assertError("s1", "ROOM_NOT_FOUND");
    }

    @Test
    void 第三人加入已满房间被拒且不离开自己原来的桌() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        connect("s3", 30, null);
        createRoom("s1", 2, false);
        String a = roomCodeOf("s1");
        send("s2", "room.join", "{\"roomCode\":\"" + a + "\"}");
        createRoom("s3", 2, false);
        String own = roomCodeOf("s3");
        send("s3", "room.join", "{\"roomCode\":\"" + a + "\"}");
        assertError("s3", "ROOM_FULL");
        // RF#5：目标进不去，人不能先被赶走
        assertEquals(own, hub.peekRoomOf("30"));
        assertEquals(1, seatedCount("s3"));
    }

    @Test
    void 房间号生成器碰撞时重试() {
        hub = makeHub(new Matchmaking(), cyclingCodes("111111", "111111", "222222"), null, null);
        connect("s1", 10, null);
        connect("s2", 20, null);
        createRoom("s1", 2, false);
        assertEquals("111111", roomCodeOf("s1"));
        createRoom("s2", 2, false);
        assertEquals("222222", roomCodeOf("s2"));  // 第二次先撞 111111 再重试
    }

    @Test
    void 重复加入自己所在的桌只补发快照不让位() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        createRoom("s1", 2, false);
        String code = roomCodeOf("s1");
        send("s2", "room.join", "{\"roomCode\":\"" + code + "\"}");
        int states1 = count("s1", "table.state");
        int states2 = count("s2", "table.state");
        send("s2", "room.join", "{\"roomCode\":\"" + code + "\"}");
        assertEquals(states2 + 1, count("s2", "table.state")); // 本人补一条快照
        assertEquals(states1, count("s1", "table.state"));     // 老成员不被广播
        assertEquals("10", tableOf("s2").path("hostId").asText()); // 房主不因自己让位
    }

    @Test
    void 房主改规则后同桌看到新版本非房主改规则被拒() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        createRoom("s1", 2, false);
        send("s2", "room.join", "{\"roomCode\":\"" + roomCodeOf("s1") + "\"}");
        send("s2", "room.rules", "{\"rules\":{\"boardSize\":12,\"planeCount\":2,"
            + "\"turnSeconds\":20,\"hintAllowed\":false}}");
        assertError("s2", "NOT_HOST");
        send("s1", "room.rules", "{\"rules\":{\"boardSize\":12,\"planeCount\":2,"
            + "\"turnSeconds\":20,\"hintAllowed\":false}}");
        assertEquals(1, tableOf("s2").path("rulesVersion").asInt());
        assertEquals(12, tableOf("s2").path("rules").path("boardSize").asInt());
    }

    @Test
    void 协议v3旧规则版本ready回STALE_RULES并补发当前桌子() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        createRoom("s1", 2, false);
        send("s2", "room.join", "{\"roomCode\":\"" + roomCodeOf("s1") + "\"}");
        send("s1", "room.rules", "{\"rules\":{\"boardSize\":12,\"planeCount\":2,"
            + "\"turnSeconds\":20,\"hintAllowed\":false}}");
        int states = count("s2", "table.state");
        send("s2", "room.ready", "{\"ready\":true,\"rulesVersion\":0}");
        assertError("s2", "STALE_RULES");
        assertEquals(states + 1, count("s2", "table.state")); // STALE_RULES 附带的私有 tableState
    }

    // ================================================================ 换桌 / 对局中拒绝（RF#4/§4）

    @Test
    void 等候时建房自动离开旧桌() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        createRoom("s1", 2, false);
        String a = roomCodeOf("s1");
        send("s2", "room.join", "{\"roomCode\":\"" + a + "\"}");
        createRoom("s2", 2, false);      // 建房走 leaveCurrent：自动离开 A
        assertEquals(roomCodeOf("s2"), hub.peekRoomOf("20"));
        assertEquals(1, seatedCount("s1")); // A 桌座位空出
    }

    @Test
    void 对局中换房或建房被拒ALREADY_IN_ROOM且不被赶走() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        connect("s3", 30, null);
        startDuel("s1", "s2");
        createRoom("s3", 2, false);
        send("s2", "room.join", "{\"roomCode\":\"" + roomCodeOf("s3") + "\"}");
        assertError("s2", "ALREADY_IN_ROOM");
        send("s2", "room.create", "{\"capacity\":2,\"listed\":false,\"rules\":" + RULES + "}");
        assertError("s2", "ALREADY_IN_ROOM");
        assertNotNull(hub.peekRoomOf("20")); // 仍在原桌
    }

    // ================================================================ 重连 / 顶号（hub-lifecycle）

    @Test
    void 同userId新会话顶掉旧会话并显式关闭旧socket旧socket断线无害() {
        FakeConn old = connect("s1", 10, "小明");
        connect("s2", 20, null);
        createRoom("s1", 2, false);
        String code = roomCodeOf("s1");
        send("s2", "room.join", "{\"roomCode\":\"" + code + "\"}");

        FakeConn fresh = new FakeConn();
        conns.put("s1b", fresh);
        hub.onConnect("s1b", fresh, 10, "小明");
        assertTrue(old.closed, "旧连接必须被显式 close");
        // 重连恢复：仍挂在桌上 → presence/广播 + 私有快照（I2）
        assertTrue(frames("s1b", "table.state").size() >= 2);

        int freshStates = count("s1b", "table.state");
        hub.onDisconnect("s1");  // 被顶掉的旧 socket 真正断开
        assertEquals(freshStates, count("s1b", "table.state")); // 不影响新会话
        assertNotNull(hub.peekRoomOf("10"));                    // 座位还在桌上
    }

    @Test
    void 等候室半开连接重连也能拿到state快照() {
        connect("s1", 10, null);
        createRoom("s1", 2, false);
        String code = roomCodeOf("s1");
        connect("s2", 20, null);
        send("s2", "room.join", "{\"roomCode\":\"" + code + "\"}");
        // 没有 disconnect 直接重连（半开）：新会话必须补发快照
        connect("s2b", 20, null);
        JsonNode snap = last("s2b", "table.state").path("data");
        assertTrue(snap.has("table"), "半开重连必须收到私有快照");
        assertEquals(code, snap.path("table").path("roomCode").asText());
        assertTrue(snap.path("game").isNull()); // 等候期 game 为 null
    }

    @Test
    void 重连时握手昵称覆盖座位昵称() {
        connect("s1", 10, "小明");
        connect("s2", 20, "小红");
        createRoom("s1", 2, false);
        send("s2", "room.join", "{\"roomCode\":\"" + roomCodeOf("s1") + "\"}");
        connect("s2b", 20, "大红"); // I7：离线改名不生效，握手昵称为准
        String seat1Nick = null;
        for (JsonNode s : tableOf("s1").path("seats")) {
            if (s.path("seat").asInt() == 1) seat1Nick = s.path("nickname").asText();
        }
        assertEquals("大红", seat1Nick);
    }

    @Test
    void 匹配桌有人离开留守者按gameOver名次tableState再tableClosed顺序收到() throws Exception {
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\"}");
        send("s2", "queue.join", "{\"capacity\":2,\"preset\":\"standard\"}");
        assertEquals("in_game", tableOf("s1").path("phase").asText()); // 满员组立即建房并自动开局
        send("s1", "game.place", "{\"planes\":[{\"row\":2,\"col\":2}]}");
        send("s2", "game.place", "{\"planes\":[{\"row\":7,\"col\":7}]}");

        // s2 弃局：duel 判负 → gameOver →（结算）→ tableState(带 lastResult) → table.closed
        send("s2", "room.leave", "{}");

        List<String> evts = conns.get("s1").frames.stream().map(f -> f.path("evt").asText()).toList();
        int over = evts.lastIndexOf("game.over");
        int lastResult = -1;
        for (int i = 0; i < conns.get("s1").frames.size(); i++) {
            JsonNode f = conns.get("s1").frames.get(i);
            if ("table.state".equals(f.path("evt").asText())
                && !tableViewOf(f).path("lastResult").isNull()) lastResult = i;
        }
        int closedIdx = evts.lastIndexOf("table.closed");
        assertTrue(over >= 0, "留守者要看到 game.over");
        assertTrue(lastResult > over, "game.over 必须先于带名次的 tableState（评审 C1）");
        assertTrue(closedIdx > lastResult, "table.closed 必须在名次之后");
        // 中途离开者不参与结算，留下的人照常计分：game 行存在
        assertEquals(1, matchRowCount());
    }

    // ================================================================ 匹配（hub-e2e / hub-p2）

    @Test
    void 四人快配同一张match桌按预设建房自动开局无房主() {
        for (int i = 1; i <= 4; i++) connect("s" + i, 10L * i, null);
        for (int i = 1; i <= 4; i++) {
            send("s" + i, "queue.join", "{\"capacity\":4,\"preset\":\"standard\"}");
        }
        for (int i = 1; i <= 4; i++) {
            JsonNode t = tableOf("s" + i);
            assertEquals("match", t.path("kind").asText());
            assertEquals("in_game", t.path("phase").asText());   // 满员首局自动开局
            assertTrue(t.path("hostId").isNull());              // 匹配桌没有房主
            assertEquals(10, t.path("rules").path("boardSize").asInt()); // PRESETS.standard
            assertEquals(20, t.path("rules").path("turnSeconds").asInt());
        }
        assertEquals(roomCodeOf("s1"), roomCodeOf("s4"));
    }

    @Test
    void 不同档位队列互不凑对() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        connect("s3", 30, null);
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"beginner\"}");
        send("s2", "queue.join", "{\"capacity\":2,\"preset\":\"beginner\"}");
        send("s3", "queue.join", "{\"capacity\":2,\"preset\":\"standard\"}");
        advance(2);
        assertNull(hub.peekRoomOf("30"));          // 档位隔离：standard 单人不成桌
        assertEquals("in_game", tableOf("s1").path("phase").asText());
    }

    @Test
    void 排队时加入好友房自动出队此后不再被补位成桌() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\"}");
        createRoom("s2", 2, false);
        send("s1", "room.join", "{\"roomCode\":\"" + roomCodeOf("s2") + "\"}");
        // RF#4：出队彻底——推进补位倒计时也不给他建第二张桌
        advance(5_000);
        assertEquals(2, seatedCount("s1")); // 仍在 s2 的好友房
        assertTrue(frames("s1", "table.state").stream()
            .allMatch(f -> "friend".equals(tableViewOf(f).path("kind").asText())));
    }

    @Test
    void 排队者断线即出队队友收到人数重发() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "queue.join", "{\"capacity\":3,\"preset\":\"standard\"}");
        send("s2", "queue.join", "{\"capacity\":3,\"preset\":\"standard\"}");
        hub.onDisconnect("s1");
        JsonNode st = last("s2", "queue.status");
        assertEquals(1, st.path("data").path("waiting").asInt());
        assertEquals(1, st.path("data").path("humansNeeded").asInt());
    }

    @Test
    void queueLeave出队重发人数重复退队NOT_IN_QUEUE() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "queue.join", "{\"capacity\":3,\"preset\":\"standard\"}");
        send("s2", "queue.join", "{\"capacity\":3,\"preset\":\"standard\"}");
        send("s1", "queue.leave", "{}");
        assertEquals(1, last("s2", "queue.status").path("data").path("waiting").asInt());
        send("s1", "queue.leave", "{}");
        assertError("s1", "NOT_IN_QUEUE");
    }

    @Test
    void 补位关闭时等待60秒只提示一次queueTimeout() {
        hub = makeHub(new Matchmaking(), cyclingCodes("111111", "222222"), null, null);
        connect("s1", 10, null);
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\"}");
        advance(30_000);
        assertEquals(0, count("s1", "queue.timeout"));
        advance(30_000);
        assertEquals(1, count("s1", "queue.timeout"));
        advance(60_000);
        assertEquals(1, count("s1", "queue.timeout"));  // 一次性提示
        assertNull(hub.peekRoomOf("10"));               // 单人绝不补位成桌
    }

    @Test
    void 补位开启两人排三人桌到点成match桌空位是电脑按预设开局() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "queue.join", "{\"capacity\":3,\"preset\":\"standard\"}");
        send("s2", "queue.join", "{\"capacity\":3,\"preset\":\"standard\"}");
        advance(2);
        JsonNode t = tableOf("s1");
        assertEquals("match", t.path("kind").asText());
        assertEquals("in_game", t.path("phase").asText());
        int bots = 0;
        for (JsonNode s : t.path("seats")) if (s.path("bot").asBoolean()) bots++;
        assertEquals(1, bots);
        assertEquals(10, t.path("rules").path("boardSize").asInt()); // PRESETS.standard
    }

    @Test
    void 单人排四人桌等120秒也不建桌() {
        connect("s1", 10, null);
        send("s1", "queue.join", "{\"capacity\":4,\"preset\":\"standard\"}");
        advance(120_000);
        assertNull(hub.peekRoomOf("10"));
    }

    // ================================================================ 练习桌（hub-p2）

    @Test
    void 练习桌自动补电脑座位无房主不可按房间号加入离开即关桌() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "practice.create", "{\"preset\":\"standard\",\"capacity\":3}");
        String code = roomCodeOf("s1");
        JsonNode t = tableOf("s1");
        assertEquals("practice", t.path("kind").asText());
        assertFalse(t.has("campaignSeq"), "非闯关桌不发 campaignSeq（wire v:1 additive 缺省）");
        assertTrue(t.path("hostId").isNull());
        int bots = 0;
        for (JsonNode s : t.path("seats")) if (s.path("bot").asBoolean()) bots++;
        assertEquals(2, bots);
        send("s2", "room.join", "{\"roomCode\":\"" + code + "\"}");
        assertError("s2", "ROOM_NOT_FOUND"); // 练习桌不可寻址
        send("s1", "room.leave", "{}");
        assertNull(hub.peekRoomOf("10")); // 唯一真人离开：桌子关闭不再空转
    }

    @Test
    void 练习桌允许独立配置AI难度且拒绝非法难度() {
        connect("s1", 10, null);
        send("s1", "practice.create", "{\"preset\":\"standard\",\"capacity\":2,\"aiDifficulty\":\"not-a-tier\"}");
        assertError("s1", "BAD_SHAPE");
        send("s1", "practice.create", "{\"preset\":\"standard\",\"capacity\":2,\"aiDifficulty\":\"OVERLORD\"}");
        assertNotNull(roomCodeOf("s1"));
        assertEquals("practice", tableOf("s1").path("kind").asText());
    }

    // ================================================================ 踢人（hub-p2）

    @Test
    void 房主踢人被踢者先收kicked后续广播不再投他() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        createRoom("s1", 2, false);
        String code = roomCodeOf("s1");
        send("s2", "room.join", "{\"roomCode\":\"" + code + "\"}");
        int states1 = count("s1", "table.state");
        int states2 = count("s2", "table.state");
        send("s1", "room.kick", "{\"playerId\":\"20\"}");
        JsonNode kicked = last("s2", "table.kicked");
        assertNotNull(kicked);
        assertEquals(code, kicked.path("data").path("roomCode").asText());
        // kicked 之后 s2 只多了这一条：释放座位的广播不再投他（RF#3/I4）
        assertEquals(states2, count("s2", "table.state"));
        assertTrue(count("s1", "table.state") > states1);
        assertNull(hub.peekRoomOf("20"));
    }

    @Test
    void 非房主不能踢已准备的客人回TARGET_READY() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        connect("s3", 30, null);
        createRoom("s1", 3, false);
        String code = roomCodeOf("s1");
        send("s2", "room.join", "{\"roomCode\":\"" + code + "\"}");
        send("s3", "room.join", "{\"roomCode\":\"" + code + "\"}");
        send("s2", "room.kick", "{\"playerId\":\"30\"}");
        assertError("s2", "NOT_HOST");     // 房主以外不能踢
        ready("s3");
        send("s1", "room.kick", "{\"playerId\":\"30\"}");
        assertError("s1", "TARGET_READY"); // 已准备的客人不能踢
    }

    @Test
    void 被踢后再用房间号加入被BANNED且不去动他现在所在的桌() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        createRoom("s1", 3, false);
        String code = roomCodeOf("s1");
        send("s2", "room.join", "{\"roomCode\":\"" + code + "\"}");
        send("s1", "room.kick", "{\"playerId\":\"20\"}");
        createRoom("s2", 2, false);
        String own = roomCodeOf("s2");
        send("s2", "room.join", "{\"roomCode\":\"" + code + "\"}");
        assertError("s2", "BANNED");
        assertEquals(own, hub.peekRoomOf("20")); // 被拒不影响现桌（RF#5）
    }

    @Test
    void 不在桌上时桌子类命令统一NOT_IN_ROOM道具UNSUPPORTED() {
        connect("s1", 10, null);
        for (String cmd : List.of("room.ready", "room.rules", "room.leave", "game.fire")) {
            send("s1", cmd, "{}");
            assertError("s1", "NOT_IN_ROOM");
        }
        send("s1", "game.item", "{}");
        assertError("s1", "UNSUPPORTED"); // 道具未开放；坏输入保活不断连
    }

    // ================================================================ 局内社交（social.send）

    @Test
    void 社交事件广播给同桌在线真人且不修改对局快照() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        createRoom("s1", 2, false);
        send("s2", "room.join", "{\"roomCode\":\"" + roomCodeOf("s1") + "\"}");
        send("s1", "social.send", "{\"entryId\":\"quick.hurry\"}");
        for (String sid : List.of("s1", "s2")) {
            JsonNode ev = last(sid, "social.event");
            assertNotNull(ev, sid + " 应收到 social.event");
            JsonNode d = ev.path("data");
            assertEquals("quick.hurry", d.path("entryId").asText());
            assertEquals("quick_message", d.path("kind").asText());
            assertEquals("teasing", d.path("tone").asText());
            assertEquals("10", d.path("fromPlayerId").asText());
            assertEquals(0, d.path("targetIds").size());
            assertEquals(2200, d.path("durationMs").asInt());
            assertEquals("bubble_v1", d.path("variant").asText());
            assertTrue(d.path("eventId").asText().startsWith("se_"));
            assertEquals(clock.get(), d.path("at").asLong());
        }
        assertEquals(0, count("s1", "game.shot"));
        assertTrue(count("s1", "table.state") >= 2);
    }

    @Test
    void 社交目标与错误码校验() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        createRoom("s1", 3, false);
        send("s2", "room.join", "{\"roomCode\":\"" + roomCodeOf("s1") + "\"}");
        send("s1", "social.send", "{\"entryId\":\"quick.hurry\"}");
        send("s1", "social.send", "{\"entryId\":\"interaction.rock\"}");
        assertError("s1", "SOCIAL_TARGET_REQUIRED");
        send("s1", "social.send", "{\"entryId\":\"interaction.rock\",\"targetId\":\"10\"}");
        assertError("s1", "SOCIAL_TARGET_MISSING");
        send("s1", "social.send", "{\"entryId\":\"interaction.rock\",\"targetId\":\"999\"}");
        assertError("s1", "SOCIAL_TARGET_MISSING");
        send("s1", "social.send", "{\"entryId\":\"interaction.nope\",\"targetId\":\"20\"}");
        assertError("s1", "SOCIAL_UNKNOWN_ENTRY");
        send("s1", "social.send", "{\"entryId\":\"interaction.rock\",\"targetId\":\"20\"}");
        JsonNode ev = last("s2", "social.event");
        assertEquals("interaction", ev.path("data").path("kind").asText());
        assertEquals("20", ev.path("data").path("targetIds").get(0).asText());
        assertEquals("rock_v1", ev.path("data").path("variant").asText());
        // 电脑座位可作目标（练习桌）
        send("s2", "practice.create", "{\"preset\":\"standard\",\"capacity\":2}");
        JsonNode seat = tableOf("s2").path("seats").get(1);
        String botId = seat.path("playerId").asText();
        send("s2", "social.send", "{\"entryId\":\"interaction.water\",\"targetId\":\"" + botId + "\"}");
        assertEquals("water_v1", last("s2", "social.event").path("data").path("variant").asText());
    }

    @Test
    void 社交冷却与全局限流() {
        connect("s1", 10, null);
        createRoom("s1", 2, false);
        send("s1", "social.send", "{\"entryId\":\"quick.hurry\"}");
        assertEquals(1, count("s1", "social.event"));
        send("s1", "social.send", "{\"entryId\":\"quick.hurry\"}");
        assertError("s1", "SOCIAL_COOLDOWN");
        clock.addAndGet(1500);
        // 不同条目不受条目冷却影响
        send("s1", "social.send", "{\"entryId\":\"quick.nice_shot\"}");
        assertEquals(2, count("s1", "social.event"));
        // 连续发完 6 次后全局限流（每次用不同条目，且每次推进 2 秒避开条目冷却）
        for (String id : List.of("quick.almost", "quick.thinking", "quick.good_game", "quick.rematch")) {
            clock.addAndGet(2000);
            send("s1", "social.send", "{\"entryId\":\"" + id + "\"}");
        }
        assertEquals(6, count("s1", "social.event"));
        clock.addAndGet(2000);
        send("s1", "social.send", "{\"entryId\":\"quick.good_luck\"}");
        assertError("s1", "SOCIAL_RATE_LIMITED");
        // 窗口滑过后恢复
        clock.addAndGet(60_000);
        hub.tick(clock.get());
        send("s1", "social.send", "{\"entryId\":\"quick.good_luck\"}");
        assertEquals(7, count("s1", "social.event"));
    }

    @Test
    void 不在房间社交回NOT_IN_ROOM且不消耗冷却() {
        connect("s1", 10, null);
        send("s1", "social.send", "{\"entryId\":\"quick.hurry\"}");
        assertError("s1", "NOT_IN_ROOM");
        createRoom("s1", 2, false);
        send("s1", "social.send", "{\"entryId\":\"quick.hurry\"}");
        assertEquals(1, count("s1", "social.event"));
    }

    // ================================================================ 公开列表加入（joinListed）

    @Test
    void 按tableId加入未公开桌按不存在处理满座ROOM_FULL() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        connect("s3", 30, null);
        createRoom("s1", 2, false);
        // 未公开：listing() 为空且非"满/局中" → 等同不存在
        send("s2", "room.join", "{\"tableId\":\"nope0000000000000\"}");
        assertError("s2", "ROOM_NOT_FOUND");

        send("s1", "room.listed", "{\"listed\":true}");
        String tableId = hub.peekTable(roomCodeOf("s1")).tableId();
        send("s2", "room.join", "{\"tableId\":\"" + tableId + "\"}");
        assertEquals(roomCodeOf("s1"), hub.peekRoomOf("20"));

        // 满座：第三人被拒且被拒后仍坐在自己的原桌（RF#5）
        createRoom("s3", 2, false);
        String s3own = roomCodeOf("s3");
        send("s3", "room.join", "{\"tableId\":\"" + tableId + "\"}");
        assertError("s3", "ROOM_FULL");
        assertEquals(s3own, hub.peekRoomOf("30"));
    }

    // ================================================================ 大厅列表（hub-room-list）

    @Test
    void 订阅即快照到点合并推送进房自动退订() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "room.list", "{\"subscribe\":true,\"capacity\":2}");
        assertEquals(1, count("s1", "room.list")); // 订阅立即快照（空列表）
        // 同窗口内的变化不推（最小间隔 1s，保持脏待合并）
        createRoom("s2", 2, true);
        hub.tick(clock.get());
        assertEquals(1, count("s1", "room.list"));
        advance(1_000);
        assertEquals(2, count("s1", "room.list"));
        JsonNode data = last("s1", "room.list").path("data");
        assertEquals(2, data.path("capacity").asInt());
        assertEquals(1, data.path("entries").size());
        // 建房 → 大厅不在前台：自动退订；此后再无 room.list
        createRoom("s1", 2, false);
        advance(2_000);
        assertEquals(2, count("s1", "room.list"));
    }

    @Test
    void 列表条目逐字段脱敏在座多者在前内容未变不重推() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        connect("s3", 30, null);
        connect("s4", 40, null);
        createRoom("s3", 3, true);          // 1 人座（333333）
        createRoom("s2", 3, true);          // 1 人座（222222，更新建）
        String bCode = roomCodeOf("s2");
        send("s4", "room.join", "{\"roomCode\":\"" + bCode + "\"}"); // → 2 人座
        send("s1", "room.list", "{\"subscribe\":true,\"capacity\":3}");
        JsonNode entries = last("s1", "room.list").path("data").path("entries");
        assertEquals(2, entries.size());
        // 排序：在座多者在前
        assertEquals(2, entries.get(0).path("seated").asInt());
        assertEquals(1, entries.get(1).path("seated").asInt());
        // 隐私红线（spec §6.8）：条目逐字段拼，不含 roomCode/playerId/ready
        JsonNode e = entries.get(0);
        assertTrue(e.has("tableId") && e.has("capacity") && e.has("hostNickname")
            && e.has("seated") && e.has("seats") && e.has("createdAt"));
        assertFalse(e.has("roomCode"));
        assertFalse(e.has("playerId"));
        assertFalse(e.get("seats").get(0).has("ready"));
        // 内容未变：下个窗口不重推
        int before = count("s1", "room.list");
        advance(2_000);
        assertEquals(before, count("s1", "room.list"));
    }

    // ================================================================ 门票状态机（§廿二.3）

    /**
     * TS hub.ts queueJoin 门票状态机的完整口径（§廿二.3 + 评审 #1）。
     */
    @Test
    void 付费入队扣门票离队全额退同毫秒切档幂等键不互吞() {
        fund(10, 100);
        connect("s1", 10, null);
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        assertEquals(50, balance(10));
        assertEquals("ticket-fee", last("s1", "coins.now").path("data").path("reason").asText());
        // 同队重复入队 = no-op：不重扣
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        assertEquals(50, balance(10));
        send("s1", "queue.leave", "{}");
        assertEquals(100, balance(10));
        assertEquals("ticket-refund", last("s1", "coins.now").path("data").path("reason").asText());
        // 同毫秒切档：新扣费的幂等键必须带单调 seq（评审 #1），不能被上一笔吞成 applied=0
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"advanced\"}");
        assertEquals(0, balance(10)); // 100 − 100：新扣费真的落了账
        send("s1", "queue.leave", "{}");
        assertEquals(100, balance(10));
    }

    @Test
    void 余额不足支付门票回BALANCE_LOW不入队() {
        connect("s1", 10, null); // 余额 0
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        assertError("s1", "BALANCE_LOW");
        assertNull(hub.peekRoomOf("10"));
    }

    /**
     * 补位成局但局未开成，门票按入座名单全额退（§廿二.3 退款路径之一）。
     */
    @Test
    void 补位成局门票按人头全额退回() {
        fund(10, 100);
        fund(20, 100);
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "queue.join", "{\"capacity\":3,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        send("s2", "queue.join", "{\"capacity\":3,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        assertEquals(50, balance(10));
        advance(2); // 补位成组（bot 填席）→ 局未开成，全额退（§廿二.3）
        assertEquals(100, balance(10));
        assertEquals(100, balance(20));
        assertEquals("ticket-refund", last("s2", "coins.now").path("data").path("reason").asText());
    }

    /**
     * 全真人门票局不退票（ticketByTable 记账 → 首局 settle 发 ticket-win 奖励）。
     */
    @Test
    void 全真人门票局首局胜者得奖励败者不退() throws Exception {
        fund(10, 100);
        fund(20, 100);
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        send("s2", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        // 满员真人组：不退、记账上桌并自动开局
        assertEquals(50, balance(10));
        assertEquals(50, balance(20));
        send("s1", "game.place", "{\"planes\":[{\"row\":2,\"col\":2}]}");
        send("s2", "game.place", "{\"planes\":[{\"row\":7,\"col\":7}]}");
        String winnerSid = turnOf("s1").equals("10") ? "s1" : "s2";
        long winId = winnerSid.equals("s1") ? 10 : 20;
        long loseId = winId == 10 ? 20 : 10;
        finishDuel("s1", "s2");
        // 胜者 +80 门票奖励 +5 完成币；败者只剩 +5；双方都没有 ticket-refund
        assertEquals(50 + 80 + 5, balance(winId));
        assertEquals(55, balance(loseId));
        assertTrue(frames("s1", "coins.now").stream()
            .noneMatch(f -> "ticket-refund".equals(f.path("data").path("reason").asText())));
        var row = matchMapper.match(gameIdFromLedger(winId));
        assertNotNull(row);
        assertEquals("standard", row.ticket());
    }

    /**
     * 停机退款先把排队中的在付门票全退、且重复停机幂等。
     */
    @Test
    void 停机先把在付门票全退且重复停机幂等() {
        fund(10, 100);
        connect("s1", 10, null);
        FakeConn conn = conns.get("s1");
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        hub.shutdown();
        assertEquals(100, balance(10));
        assertTrue(conn.closed);
        hub.shutdown(); // 再停一次：Map 已删，不重复退
        assertEquals(100, balance(10));
        assertEquals(2, count("s1", "coins.now")); // fee + refund 各一条
    }

    // ================================================================ 运营层场地门（2026-12-02 spec §5.2）

    /**
     * Review Focus #1：game_venue 行停用后 queue.join 回 VENUE_CLOSED、分文不扣不入队；
     * 已在队里的玩家不受影响（gate 只拦新入队）。
     */
    @Test
    void 停用场地拒新入队回VENUE_CLOSED分文不扣() {
        GameOpsCatalog ops = new GameOpsCatalog(opsMapper(), 30_000);
        hub = makeOpsHub(ops);
        fund(10, 100);
        connect("s1", 10, null);
        // 先正常进（目录有行）：扣 50
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        assertEquals(50, balance(10));
        send("s1", "queue.leave", "{}");
        assertEquals(100, balance(10));
        // admin 停用该场地 → refresh 后目录解析不到
        try {
            sql("UPDATE game_venue SET enabled=0 WHERE capacity=2 AND preset='standard' AND ticket='standard'");
        } catch (Exception e) { throw new IllegalStateException(e); }
        ops.refresh();
        assertNull(ops.venue(2, "standard", "standard"));
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        assertError("s1", "VENUE_CLOSED");
        assertEquals(100, balance(10));            // 分文不扣
        assertNull(hub.peekRoomOf("10"));         // 也没进任何桌/队列
        // 其余场地照常可进（改一行不影响全局）
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"advanced\"}");
        assertEquals(0, balance(10));
    }

    /**
     * R4：扣费按目录行取价（目录 fee=50 与常量同值时行为不变），
     * game_match 落 ticket_fee/ticket_reward 快照列。
     */
    @Test
    void 目录价扣费并快照进对局行() throws Exception {
        GameOpsCatalog ops = new GameOpsCatalog(opsMapper(), 30_000);
        hub = makeOpsHub(ops);
        fund(10, 100);
        fund(20, 100);
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        send("s2", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        assertEquals(50, balance(10));            // 目录 fee=50（与 Coins.TICKETS 同值，上线零变化）
        send("s1", "game.place", "{\"planes\":[{\"row\":2,\"col\":2}]}");
        send("s2", "game.place", "{\"planes\":[{\"row\":7,\"col\":7}]}");
        String winnerSid = turnOf("s1").equals("10") ? "s1" : "s2";
        long winId = winnerSid.equals("s1") ? 10 : 20;
        finishDuel("s1", "s2");
        assertEquals(50 + 80 + 5, balance(winId)); // 目录 reward=80 的付费时点快照
        try (var st = session.getConnection().createStatement();
             var rs = st.executeQuery(
                 "SELECT ticket, ticket_fee, ticket_reward FROM game_match WHERE ticket='standard'")) {
            assertTrue(rs.next(), "对局行必须带门票快照");
            assertEquals(50, rs.getInt(2));
            assertEquals(80, rs.getInt(3));
            assertFalse(rs.next(), "只此一局门票局");
        }
    }

    /**
     * R4 核心：付费之后 admin 改目录价（50→80/80→120），退款与胜奖都按付费时点快照
     * （退 +50 / 胜奖 +80），绝不回读活配置。
     */
    @Test
    void 付费后改价退款与胜奖仍按快照() throws Exception {
        GameOpsCatalog ops = new GameOpsCatalog(opsMapper(), 30_000);
        hub = makeOpsHub(ops);
        fund(10, 200);
        fund(20, 200);
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        send("s2", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        assertEquals(150, balance(10));            // 付的是目录当时的 50
        // admin 改价 + 刷新生效（改的是目录，不是这两张已付的票）
        try {
            sql("UPDATE game_venue SET fee=80, reward=120 WHERE capacity=2 AND preset='standard' AND ticket='standard'");
        } catch (Exception e) { throw new IllegalStateException(e); }
        ops.refresh();
        assertEquals(80, ops.venue(2, "standard", "standard").fee());
        // 组内快照一致 ⇒ Booked 也带 50/80（同队列键 ⇒ 同 venue 行）
        send("s1", "game.place", "{\"planes\":[{\"row\":2,\"col\":2}]}");
        send("s2", "game.place", "{\"planes\":[{\"row\":7,\"col\":7}]}");
        String winnerSid = turnOf("s1").equals("10") ? "s1" : "s2";
        long winId = winnerSid.equals("s1") ? 10 : 20;
        long loseId = winId == 10 ? 20 : 10;
        finishDuel("s1", "s2");
        // 胜奖 = 付费时点的 80，不是改后的 120
        assertEquals(150 + 80 + 5, balance(winId));
        assertEquals(155, balance(loseId));
    }

    /** R4 退款腿：排队中改价后退队，退的还是付过的数额。 */
    @Test
    void 排队中改价离队仍按已付额退() throws Exception {
        GameOpsCatalog ops = new GameOpsCatalog(opsMapper(), 30_000);
        hub = makeOpsHub(ops);
        fund(10, 200);
        connect("s1", 10, null);
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\",\"ticket\":\"standard\"}");
        assertEquals(150, balance(10));
        try {
            sql("UPDATE game_venue SET fee=80 WHERE capacity=2 AND preset='standard' AND ticket='standard'");
        } catch (Exception e) { throw new IllegalStateException(e); }
        ops.refresh();
        send("s1", "queue.leave", "{}");
        assertEquals(200, balance(10));            // 退 50，不是 80
    }

    /**
     * §5.3 写路径闭环：admin 改 preset 参数（经 catalog refresh）后，下一局成桌的规则
     * 取目录值（桌子快照 rules 可见）——预设不再只是展示目录。种子四行与打包常量同值，
     * 所以"没改过"的旧测试行为不变；这里改 turn_seconds 证明改过的生效。
     */
    @Test
    void 改preset参数后成桌规则取目录值() throws Exception {
        GameOpsCatalog ops = new GameOpsCatalog(opsMapper(), 30_000);
        hub = makeOpsHub(ops);
        sql("UPDATE game_rule_preset SET turn_seconds=10, board_size=6 WHERE id='beginner'");
        ops.refresh();
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"beginner\",\"ticket\":\"free\"}");
        send("s2", "queue.join", "{\"capacity\":2,\"preset\":\"beginner\",\"ticket\":\"free\"}");
        JsonNode rules = tableOf("s1").path("rules");
        assertEquals(6, rules.path("boardSize").asInt());
        assertEquals(10, rules.path("turnSeconds").asInt());
    }

    // ================================================================ 房间 TTL 与房间管理（运营层 §5.1/§5.4）

    /**
     * 回收判据②：等候态好友房、有在线成员但久无互动 → activeMs 到点关闭，
     * 在座成员收 table.closed，桌从快照消失（"忘了退房"的真实泄漏腿）。
     */
    @Test
    void 等候好友房久无互动被TTL回收成员收关闭() {
        hub = makeRoomTtlHub(new GameHub.RoomTtl(3_600_000, 10_000));
        connect("s1", 10, "小明");
        connect("s2", 20, "小红");
        createRoom("s1", 2, true);
        send("s2", "room.join", "{\"roomCode\":\"" + roomCodeOf("s1") + "\"}");
        assertEquals(1, hub.roomsSnapshot(clock.get()).size());
        advance(9_999);                            // 未到点：不收
        assertEquals(1, hub.roomsSnapshot(clock.get()).size());
        advance(2);                                // 超 10s 无互动 → 收
        assertEquals(0, hub.roomsSnapshot(clock.get()).size());
        assertNotNull(last("s1", "table.closed"));
        assertNotNull(last("s2", "table.closed"));
        assertNull(hub.peekRoomOf("10"));
    }

    /**
     * Review Focus #4：playing/placing 永不收——对局中的桌推过 4 小时仍在，
     * 成员没收到 table.closed（TTL 只收等候态）。
     */
    @Test
    void 对局进行中的桌永不被TTL收() {
        hub = makeRoomTtlHub(new GameHub.RoomTtl(1, 1)); // 极端小参数：等候态一秒就收
        connect("s1", 10, "小明");
        connect("s2", 20, "小红");
        createRoom("s1", 2, true);
        send("s2", "room.join", "{\"roomCode\":\"" + roomCodeOf("s1") + "\"}");
        ready("s1");
        ready("s2");                               // 双双准备 → IN_GAME（摆放）
        assertEquals("in_game", tableOf("s1").path("phase").asText());
        advance(4 * 3_600_000L);                   // 4 小时一跳
        assertEquals(1, hub.roomsSnapshot(clock.get()).size());
        assertNull(last("s1", "table.closed"));
    }

    /**
     * 回收判据①：等候态且无在线成员（都已断线）→ idleMs 到点关闭。
     * 成员已离线收不到帧，但归属/快照必须清干净（sync 清理腿）。
     */
    @Test
    void 全员断线的好友房按idleTtl关闭归属清空() {
        hub = makeRoomTtlHub(new GameHub.RoomTtl(10_000, 3_600_000));
        connect("s1", 10, "小明");
        connect("s2", 20, "小红");
        createRoom("s1", 2, true);
        send("s2", "room.join", "{\"roomCode\":\"" + roomCodeOf("s1") + "\"}");
        hub.onDisconnect("s1");
        hub.onDisconnect("s2");                    // 在线成员归零
        advance(9_999);
        assertEquals(1, hub.roomsSnapshot(clock.get()).size());  // 未到点
        advance(2);
        assertEquals(0, hub.roomsSnapshot(clock.get()).size());
        assertNull(hub.peekRoomOf("10"));
        assertNull(hub.peekRoomOf("20"));
    }

    @Test
    void admin强关对存在房true成员收关闭不存在false幂等() {
        connect("s1", 10, "小明");
        connect("s2", 20, "小红");
        createRoom("s1", 2, true);
        String code = roomCodeOf("s1");
        send("s2", "room.join", "{\"roomCode\":\"" + code + "\"}");
        assertFalse(hub.adminCloseRoom("999999", clock.get()));
        assertTrue(hub.adminCloseRoom(code, clock.get()));
        assertNotNull(last("s1", "table.closed"));
        assertNotNull(last("s2", "table.closed"));
        assertNull(hub.peekRoomOf("10"));
        assertFalse(hub.adminCloseRoom(code, clock.get())); // 已关：幂等 false
    }

    @Test
    void 房间快照带房主名册与空闲时长() {
        connect("s1", 10, "小明");
        connect("s2", 20, "小红");
        connect("s3", 30, "小刚");
        createRoom("s1", 2, true);
        String a = roomCodeOf("s1");
        send("s2", "room.join", "{\"roomCode\":\"" + a + "\"}");
        createRoom("s3", 3, true);
        List<GameHub.RoomBrief> rooms = hub.roomsSnapshot(clock.get());
        assertEquals(2, rooms.size());
        GameHub.RoomBrief first = rooms.stream().filter(r -> r.roomCode().equals(a)).findFirst().orElseThrow();
        assertEquals("10", first.hostId());
        assertEquals(List.of("10", "20"), first.memberIds());
        assertEquals(0, first.idleMs());           // 刚有活动（join 即活动）
        advance(5_000);
        assertEquals(5_000, hub.roomsSnapshot(clock.get()).stream()
            .filter(r -> r.roomCode().equals(a)).findFirst().orElseThrow().idleMs());
    }

    // ================================================================ 计分与推送顺序（hub-p3）

    @Test
    void 真人匹配局按profile与rankChanged与coins顺序计分段推送() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\"}");
        send("s2", "queue.join", "{\"capacity\":2,\"preset\":\"standard\"}");
        send("s1", "game.place", "{\"planes\":[{\"row\":2,\"col\":2}]}");
        send("s2", "game.place", "{\"planes\":[{\"row\":7,\"col\":7}]}");
        String winnerSid = turnOf("s1").equals("10") ? "s1" : "s2";
        String loserSid = winnerSid.equals("s1") ? "s2" : "s1";
        finishDuel("s1", "s2");

        for (String sid : List.of(winnerSid, loserSid)) {
            List<String> evts = conns.get(sid).frames.stream()
                .map(f -> f.path("evt").asText()).toList();
            int profile = evts.lastIndexOf("profile.now");
            int rank = evts.lastIndexOf("rank.changed");
            int coins = evts.lastIndexOf("coins.now");
            assertTrue(profile >= 0 && rank > profile, sid + ": profile 必须先于 rankChanged");
            assertTrue(coins > rank, sid + ": rankChanged 必须先于 coins.now");
        }
        JsonNode win = last(winnerSid, "rank.changed");
        assertEquals(1, win.path("data").path("delta").asInt());   // 首胜 +1 星
        assertEquals("scoring", win.path("data").path("reason").asText());
        assertEquals("win", win.path("data").path("outcome").asText());  // 按名次结算：第 1 名胜
        assertEquals(0, last(loserSid, "rank.changed").path("data").path("delta").asInt()); // 列兵垫底保护
        assertEquals("loss", last(loserSid, "rank.changed").path("data").path("outcome").asText());
        assertEquals(5, last(winnerSid, "coins.now").path("data").path("delta").asInt());
    }

    @Test
    void 匹配局逐发炮弹随结算落game_shot() throws Exception {
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\"}");
        send("s2", "queue.join", "{\"capacity\":2,\"preset\":\"standard\"}");
        send("s1", "game.place", "{\"planes\":[{\"row\":2,\"col\":2}]}");
        send("s2", "game.place", "{\"planes\":[{\"row\":7,\"col\":7}]}");
        String winnerSid = turnOf("s1").equals("10") ? "s1" : "s2";
        long winId = winnerSid.equals("s1") ? 10 : 20;
        long loseId = winId == 10 ? 20 : 10;
        finishDuel("s1", "s2");

        // finishDuel 一炮毙命：本局唯一一发 = 胜者打向败者机头的 head（V002 回放口径）。
        var shots = session.getMapper(GameShotMapper.class)
            .shotsOfMatch(gameIdFromLedger(winId));
        assertEquals(1, shots.size());
        assertEquals(winId, shots.get(0).byUser());
        assertEquals(loseId, shots.get(0).targetUser());
        assertEquals("head", shots.get(0).result());
        assertEquals(AT, shots.get(0).atMs());
    }

    @Test
    void 人机局掉线判负发完成币但不动段位() {
        connect("s1", 10, null);
        send("s1", "practice.create", "{\"preset\":\"standard\",\"capacity\":2}"); // 1 真人 + 1 电脑
        send("s1", "game.place", "{\"planes\":[{\"row\":2,\"col\":2}]}");
        // 掉线过 duel 宽限期判负：座位保留（left=false）→ 玩家在 humans 快照里，
        // withBots=true → 记完成币、段位冻结（spec §6.2）。弃局(room.leave)不走这里：
        // 离开者被 afterEngine 从快照剔除，不计分不记账（TS hub-p3 中途离开口径）。
        hub.onDisconnect("s1");
        advance(com.timeline.game.engine.Engine.DISCONNECT_GRACE_MS + 1_000); // tick 到点判负
        // 判负时该玩家没有活会话：完成币只落账、不推送（sendToPlayer 无会话即丢弃，TS 同语义），
        // 所以这里断言账上余额而不是 coins.now 帧。
        assertEquals(5, balance(10), "人机局也要 +5 完成币（spec §6.1）");
        assertEquals(0, count("s1", "coins.now"));
        // 段位冻结：档案胜败场都不动
        var p = profiles.profile(10, null, clock.get());
        assertEquals(0, p.rank().wins());
        assertEquals(0, p.rank().losses());
        assertEquals(0, count("s1", "rank.changed"));
    }

    @Test
    void 好友房对局完全不进档案零结算零推送() throws Exception {
        connect("s1", 10, null);
        connect("s2", 20, null);
        startDuel("s1", "s2");
        finishDuel("s1", "s2");
        assertEquals(0, matchRowCount());
        assertEquals(0, count("s1", "rank.changed"));
        assertEquals(0, count("s1", "coins.now"));
        assertEquals(0, count("s2", "rank.changed"));
        assertEquals(0, count("s2", "coins.now"));
        // 桌面还是看到了名次（lastResult 广播不依赖结算）
        assertFalse(tableOf("s1").path("lastResult").isNull());
    }

    @Test
    void 结算重放不双发星币() {
        connect("s1", 10, null);
        connect("s2", 20, null);
        send("s1", "queue.join", "{\"capacity\":2,\"preset\":\"standard\"}");
        send("s2", "queue.join", "{\"capacity\":2,\"preset\":\"standard\"}");
        send("s1", "game.place", "{\"planes\":[{\"row\":2,\"col\":2}]}");
        send("s2", "game.place", "{\"planes\":[{\"row\":7,\"col\":7}]}");
        finishDuel("s1", "s2");
        int coins = count("s1", "coins.now") + count("s2", "coins.now");
        int money = balance(10) + balance(20);
        advance(10_000); // 同一局再推多次 tick：claimed=false，什么都不再发生
        assertEquals(coins, count("s1", "coins.now") + count("s2", "coins.now"));
        assertEquals(money, balance(10) + balance(20));
    }

    // ================================================================ 档案 / 榜单 / 金币（hub-p3）

    @Test
    void 握手即推档案超长昵称回退默认榜单条目不含playerId() {
        connect("s1", 10, "这是一条超过十二个字符的昵称");
        JsonNode p = last("s1", "profile.now");
        assertEquals("玩家", p.path("data").path("nickname").asText()); // 清洗失败 → 兜底
        assertEquals(1, p.path("data").path("season").asInt());
        send("s1", "profile.get", "{}");
        assertEquals(10, last("s1", "profile.now").path("data").path("userId").asLong());
        send("s1", "rank.list", "{}");
        JsonNode rl = last("s1", "rank.list");
        assertNotNull(rl);
        assertEquals(1, rl.path("data").path("season").asInt());
        assertTrue(rl.path("data").path("entries").isArray());
        for (JsonNode row : rl.path("data").path("entries")) assertFalse(row.has("playerId"));
    }

    @Test
    void 改昵称落档案并同步同桌() {
        connect("s1", 10, "小明");
        connect("s2", 20, null);
        createRoom("s1", 2, false);
        send("s2", "room.join", "{\"roomCode\":\"" + roomCodeOf("s1") + "\"}");
        send("s1", "nickname.set", "{\"nickname\":\"  新名字  \"}");
        assertEquals("新名字", last("s1", "profile.now").path("data").path("nickname").asText());
        assertEquals("新名字", tableOf("s2").path("seats").get(0).path("nickname").asText());
    }

    @Test
    void 账本拉取与广告奖励日上限QUOTA_EXCEEDED() {
        connect("s1", 10, null);
        for (int i = 0; i < 5; i++) send("s1", "coin.adReward", "{}");
        assertEquals(150, balance(10));
        assertEquals("ad", last("s1", "coins.now").path("data").path("reason").asText());
        send("s1", "coin.adReward", "{}");
        assertError("s1", "QUOTA_EXCEEDED"); // AD_LIMIT 语义收敛到 QUOTA_EXCEEDED（spec §0）
        send("s1", "coins.ledger", "{}");
        JsonNode led = last("s1", "coins.ledger");
        assertEquals(150, led.path("data").path("balance").asInt());
        assertEquals(5, led.path("data").path("ledger").size());
    }

    // ================================================================ 广告 challenge（2026-12-01 三端开工）

    /** 内存 KvStore（GameAdService.KvStore 三件套，不依赖 Redis）。 */
    private static final class MemAdKv implements GameAdService.KvStore {
        final java.util.Map<String, String> map = new java.util.HashMap<>();
        @Override public String get(String key) { return map.get(key); }
        @Override public void setex(String key, long ttl, String value) { map.put(key, value); }
        @Override public void del(String key) { map.remove(key); }
    }

    @Test
    void adStart签发challenge并回ad_challenge事件() {
        var ad = new GameAdService(new MemAdKv(), 10_000, 60_000);
        hub = makeAdHub(ad, true);
        connect("s1", 10, null);
        send("s1", "ad.start", "{\"adRef\":\"r-1\"}");
        JsonNode f = last("s1", "ad.challenge");
        assertNotNull(f, "ad.start 必须回 ad.challenge");
        String chal = f.path("data").path("challenge").asText();
        assertTrue(chal.length() >= 16, "challenge 足够随机长");
        assertEquals(300_000, f.path("data").path("expiresInMs").asLong());
        // 签发不占日额度、不发币
        assertEquals(0, count("s1", "coins.now"));
    }

    @Test
    void requireCallback下无challenge的adReward被拒且不发币() {
        var ad = new GameAdService(new MemAdKv(), 10_000, 60_000);
        hub = makeAdHub(ad, true);
        connect("s1", 10, null);
        send("s1", "coin.adReward", "{}");              // 不带 challenge
        assertError("s1", "AD_CHALLENGE_INVALID");
        assertEquals(0, count("s1", "coins.now"));
        assertEquals(0, balance(10));
    }

    @Test
    void 弱信任腿时序门拒绝过快领取并放行完整观看() {
        var ad = new GameAdService(new MemAdKv(), 10_000, 60_000);
        hub = makeAdHub(ad, true);
        connect("s1", 10, null);
        send("s1", "ad.start", "{}");
        String chal = last("s1", "ad.challenge").path("data").path("challenge").asText();

        // 立刻领：观看时长不足 → AD_TOO_FAST（Review Focus #4）。challenge 先核销再过时序门：
        // 手快点的那次把 challenge 烧掉（无重放窗口），客户端必须重走 ad.start。
        send("s1", "coin.adReward", "{\"challenge\":\"" + chal + "\"}");
        assertError("s1", "AD_TOO_FAST");
        assertEquals(0, balance(10));
        send("s1", "coin.adReward", "{\"challenge\":\"" + chal + "\"}");
        assertError("s1", "AD_CHALLENGE_INVALID");
        assertEquals(0, balance(10));

        // 完整观看（>=minWatchMs）：新 challenge 再等足观看时长后放行发币
        clock.addAndGet(10_000);
        send("s1", "ad.start", "{}");
        String chal2 = last("s1", "ad.challenge").path("data").path("challenge").asText();
        clock.addAndGet(10_000);
        send("s1", "coin.adReward", "{\"challenge\":\"" + chal2 + "\"}");
        assertEquals(30, balance(10));

        // 重放同一 challenge（已核销删除）→ AD_CHALLENGE_INVALID（Review Focus #2）
        clock.addAndGet(60_000);
        send("s1", "coin.adReward", "{\"challenge\":\"" + chal2 + "\"}");
        assertError("s1", "AD_CHALLENGE_INVALID");
        assertEquals(30, balance(10));
    }

    @Test
    void requireCallback为false时保留老行为点击即发币() {
        var ad = new GameAdService(new MemAdKv(), 10_000, 60_000);
        hub = makeAdHub(ad, false);   // dev 开关
        connect("s1", 10, null);
        send("s1", "coin.adReward", "{}");
        assertEquals(30, balance(10));  // 不带 challenge 也发（老口径）
    }

    // ================================================================ 闯关（运营层 §5.5）

    @Test
    void campaign未装配时campaign命令回UNSUPPORTED() {
        connect("s1", 10, null);
        send("s1", "campaign.state", "{}");
        assertError("s1", "UNSUPPORTED");
        send("s1", "campaign.start", "{\"seq\":1}");
        assertError("s1", "UNSUPPORTED");
    }

    @Test
    void 闯关开第一关建practice桌带campaignSeq规则取关卡quad补一电脑() {
        GameOpsCatalog ops = new GameOpsCatalog(opsMapper(), 30_000);
        hub = makeCampaignHub(ops, new GameCampaignService(campaignMapper(), ops));
        connect("s1", 10, null);
        send("s1", "campaign.start", "{\"seq\":1}");
        JsonNode cs = last("s1", "campaign.state");
        assertNotNull(cs, "campaign.start 成功必须回一帧 campaign.state");
        assertEquals(1, cs.path("data").path("next").asInt());
        assertEquals(20, cs.path("data").path("levels").size());
        JsonNode t = tableOf("s1");
        assertEquals("practice", t.path("kind").asText());
        assertEquals(2, t.path("capacity").asInt());
        assertEquals(1, t.path("campaignSeq").asInt());
        assertEquals(8, t.path("rules").path("boardSize").asInt());
        assertEquals(1, t.path("rules").path("planeCount").asInt());
        assertEquals(30, t.path("rules").path("turnSeconds").asInt());
        assertTrue(t.path("rules").path("hintAllowed").asBoolean());
        int bots = 0;
        for (JsonNode s : t.path("seats")) if (s.path("bot").asBoolean()) bots++;
        assertEquals(1, bots, "第 1 关（easy）补一个电脑座位");
        assertEquals(1, hub.peekTable(roomCodeOf("s1")).campaignSeq().intValue());
    }

    @Test
    void 闯关严格解锁未通关开二三关被拒目录外关被拒() {
        GameOpsCatalog ops = new GameOpsCatalog(opsMapper(), 30_000);
        hub = makeCampaignHub(ops, new GameCampaignService(campaignMapper(), ops));
        connect("s1", 10, null);
        send("s1", "campaign.start", "{\"seq\":2}");
        assertError("s1", "CAMPAIGN_LOCKED");
        send("s1", "campaign.start", "{\"seq\":3}");
        assertError("s1", "CAMPAIGN_LOCKED");
        send("s1", "campaign.start", "{\"seq\":21}");
        assertError("s1", "CAMPAIGN_NOT_FOUND");
        // 进度写第 1 关后第 2 关可进；campaign.state 给 won/bestMoves/next
        campaignMapper().upsertWin(10, 1, 12);
        send("s1", "campaign.start", "{\"seq\":2}");
        JsonNode cs = last("s1", "campaign.state");
        assertEquals(2, cs.path("data").path("next").asInt());
        JsonNode lv1 = cs.path("data").path("levels").get(0);
        assertTrue(lv1.path("won").asBoolean());
        assertEquals(12, lv1.path("bestMoves").asInt());
        assertEquals("practice", tableOf("s1").path("kind").asText());
        assertEquals(2, tableOf("s1").path("campaignSeq").asInt());
        // 已赢的第 1 关不是下一关：重打按严格解锁被拒（奖励 uk 兜底之外，玩法上也不给重进）
        send("s1", "room.leave", "{}");
        send("s1", "campaign.start", "{\"seq\":1}");
        assertError("s1", "CAMPAIGN_LOCKED");
    }

    @Test
    void 闯关局落账走campaign桶不吃完成币不动段位() throws Exception {
        GameOpsCatalog ops = new GameOpsCatalog(opsMapper(), 30_000);
        hub = makeCampaignHub(ops, new GameCampaignService(campaignMapper(), ops));
        connect("s1", 10, null);
        send("s1", "campaign.start", "{\"seq\":1}");
        send("s1", "game.place", "{\"planes\":[{\"row\":1,\"col\":1}]}");
        // 掉线过宽限期判负：结算腿照走（R5 记账在此钉死），胜负为负 → 不发闯关奖励、不落进度。
        hub.onDisconnect("s1");
        advance(com.timeline.game.engine.Engine.DISCONNECT_GRACE_MS + 1_000);
        // R5 口径：game_match mode='campaign' preset='campaign' ticket='free' capacity=2 human_count=1
        try (var st = session.getConnection().createStatement();
             var rs = st.executeQuery("SELECT mode, preset, ticket, capacity, human_count "
                 + "FROM game_match")) {
            assertTrue(rs.next(), "campaign 局必须落 game_match 行");
            assertEquals("campaign", rs.getString(1));
            assertEquals("campaign", rs.getString(2));
            assertEquals("free", rs.getString(3));
            assertEquals(2, rs.getInt(4));
            assertEquals(1, rs.getInt(5));
            assertFalse(rs.next(), "该测试只开一桌");
        }
        // 不吃 GAME_GRANT（闯关局的币腿只有通关奖励；负局一分钱不发）
        assertEquals(0, balance(10), "campaign 负局既无完成币也无闯关奖励");
        for (var e : profiles.coinsLedger(10).entries()) {
            assertFalse(e.entryKey().startsWith("game:"), "campaign 局禁写 game: 完成币账目");
        }
        // 段位冻结（withBots 现有冻结覆盖）+ 负局不落进度行
        var p = profiles.profile(10, null, clock.get());
        assertEquals(0, p.rank().wins());
        assertEquals(0, p.rank().losses());
        assertTrue(campaignMapper().progress(10).isEmpty());
    }

    @Test
    void 闯关赢一局发关卡奖励写进度并解锁下一关() {
        GameOpsCatalog ops = new GameOpsCatalog(opsMapper(), 30_000);
        // rng 恒 0：先手骰 <0.5 归人类（座位 0），电脑 autoPlace 的洗牌 j 恒取 0 ⇒ 摆放恒确定
        // （Placement.autoPlace(8,1,()->0.0) 与桌内电脑同式——随机流位置无关，靠的是常函数）。
        hub = makeCampaignHub(ops, new GameCampaignService(campaignMapper(), ops), () -> 0.0);
        connect("s1", 10, null);
        send("s1", "campaign.start", "{\"seq\":1}");
        assertNull(lastErrorCode("s1"), "第 1 关必须直接可进");
        send("s1", "game.place", "{\"planes\":[{\"row\":1,\"col\":1}]}");
        // 电脑的摆放计划建立在第一次 tick，actAt = 首 tick + 1200（rng=0）：两步推过它。
        advance(1_300);
        advance(1_300);
        assertEquals("10", turnOf("s1"));
        com.timeline.game.domain.Rules.Cell botHead =
            com.timeline.game.domain.Placement.autoPlace(8, 1, () -> 0.0).get(0);
        send("s1", "game.fire",
            "{\"row\":" + botHead.row() + ",\"col\":" + botHead.col() + "}");
        // 结算腿（§5.5）：只有关卡奖励 +30（种子 seq1），不吃完成币、段位冻结、命中照进。
        assertEquals(30, balance(10));
        JsonNode cn = last("s1", "coins.now");
        assertNotNull(cn);
        assertEquals(30, cn.path("data").path("delta").asInt());
        assertEquals("campaign", cn.path("data").path("reason").asText());
        assertEquals(0, count("s1", "rank.changed"));
        var p = profiles.profile(10, null, clock.get());
        assertEquals(1, p.rank().totalHits());
        assertEquals(0, p.rank().wins());
        // 进度：won=1、bestMoves=1（本局唯一一发）；campaign.state 查询给 next=2。
        var prog = campaignMapper().progress(10);
        assertEquals(1, prog.size());
        assertEquals(1, prog.get(0).levelSeq());
        assertEquals(1, prog.get(0).bestMoves());
        send("s1", "campaign.state", "{}");
        JsonNode cs = last("s1", "campaign.state");
        assertEquals(2, cs.path("data").path("next").asInt());
        assertTrue(cs.path("data").path("levels").get(0).path("won").asBoolean());
        assertEquals(1, cs.path("data").path("levels").get(0).path("bestMoves").asInt());
        // 桌随结算关闭后：已赢的第 1 关重打被拒（严格解锁）；第 2 关可进（仍 ch1：8/1/30）。
        send("s1", "campaign.start", "{\"seq\":1}");
        assertError("s1", "CAMPAIGN_LOCKED");
        send("s1", "campaign.start", "{\"seq\":2}");
        assertEquals(2, tableOf("s1").path("campaignSeq").asInt());
        assertEquals(8, tableOf("s1").path("rules").path("boardSize").asInt());
    }

    // ================================================================ 跨季钩子

    @Test
    void 跨季tick调钩子翻页并给在线者推season_reset无钩子时安全跳过() {
        List<Object[]> calls = new ArrayList<>();
        hub = makeHub(new Matchmaking(), cyclingCodes("111111"),
            (nowMs, batch) -> { calls.add(new Object[]{nowMs, batch}); return 0; }, null);
        connect("s1", 10, null);
        assertEquals(0, calls.size());   // connect 不 tick
        hub.tick(clock.get());
        assertEquals(1, calls.size());   // 每 tick 恰好翻页一次
        assertEquals(500, calls.get(0)[1]);
        assertEquals(0, count("s1", "rank.changed")); // 未跨季不推
        // 跨过季界（epoch + 一个整季长 + 100 才进入第 2 季，仅过 epoch 仍是第 1 季）：
        // 在线者收到 profile + rankChanged(0,'season-reset')
        clock.set(Rank.SEASON_EPOCH_MS + Rank.SEASON_MS + 100);
        hub.tick(clock.get());
        JsonNode rc = last("s1", "rank.changed");
        assertNotNull(rc);
        assertEquals("season-reset", rc.path("data").path("reason").asText());
        assertEquals(0, rc.path("data").path("delta").asInt());
        assertEquals(2, last("s1", "profile.now").path("data").path("season").asInt());
        // 钩子为 null 的 Hub：tick 正常跑、不炸（并行重构未接线时的安全缺省）
        hub = makeHub(new Matchmaking(), cyclingCodes("111111"), null, null);
        connect("s9", 90, null);
        hub.tick(clock.get());
        assertEquals(0, count("s9", "rank.changed"));
    }
}
