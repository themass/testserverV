package com.timeline.game.service;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.io.Reader;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.time.ZoneOffset;

import org.apache.ibatis.jdbc.ScriptRunner;
import org.h2.jdbcx.JdbcDataSource;
import org.apache.ibatis.mapping.Environment;
import org.apache.ibatis.session.Configuration;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;
import org.apache.ibatis.transaction.jdbc.JdbcTransactionFactory;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import com.timeline.game.domain.Coins;
import com.timeline.game.persistence.GameCheckinMapper;
import com.timeline.game.persistence.GameCoinLedgerMapper;
import com.timeline.game.persistence.GameWalletMapper;

/**
 * 7 天连续打卡（运营层 spec §5.1/§7.2）：REWARDS=[20,30,40,50,60,80,120] 循环。
 * streak：昨行存在 → 昨+1，断日回 1；发币 entry_key checkin:{uid}:{day}（uk 幂等），
 * CHECKIN 入净增封顶。Review Focus #2：同日二打 granted=0、canCheckin=false。
 */
class GameCheckinServiceTest {

    private static final ZoneOffset ZONE = ZoneOffset.UTC;
    /** 2026-12-01T00:00Z——正好落在日界，按天加毫秒即逐日推进。 */
    private static final long DAY1 = 1_793_491_200_000L;
    private static final long DAY = 86_400_000L;

    private SqlSession session;
    private GameCheckinService svc;
    private long uid = 100L;

    @BeforeEach
    void setUp() throws Exception {
        JdbcDataSource ds = new JdbcDataSource();
        ds.setURL("jdbc:h2:mem:checkin_" + System.nanoTime()
            + ";MODE=MySQL;DATABASE_TO_LOWER=TRUE;DB_CLOSE_DELAY=-1");
        ds.setUser("sa");
        try (Connection c = ds.getConnection(); Reader r = openH2Schema()) {
            ScriptRunner runner = new ScriptRunner(c);
            runner.setSendFullScript(false);
            runner.setStopOnError(true);
            runner.setLogWriter(new PrintWriter(new NullWriter()));
            runner.setErrorLogWriter(null);
            runner.runScript(r);
        }
        Configuration cfg = new Configuration(new Environment("h2", new JdbcTransactionFactory(), ds));
        cfg.addMapper(GameWalletMapper.class);
        cfg.addMapper(GameCoinLedgerMapper.class);
        cfg.addMapper(GameCheckinMapper.class);
        session = new SqlSessionFactoryBuilder().build(cfg).openSession(true);
        var wallet = new GameWalletService(session.getMapper(GameWalletMapper.class),
            session.getMapper(GameCoinLedgerMapper.class));
        svc = new GameCheckinService(session.getMapper(GameCheckinMapper.class), wallet, ZONE);
    }

    private static Reader openH2Schema() {
        InputStream in = GameCheckinServiceTest.class.getClassLoader()
            .getResourceAsStream("db/game/h2-schema.sql");
        assertNotNull(in, "h2-schema.sql 不在测试 classpath 上");
        return new InputStreamReader(in, StandardCharsets.UTF_8);
    }

    private static final class NullWriter extends java.io.Writer {
        @Override public void write(char[] cbuf, int off, int len) {}
        @Override public void flush() {}
        @Override public void close() {}
    }

    @Test
    void streakCycleAndRewards() {
        // 第 1..7 天：20,30,40,50,60,80,120；第 8 天连击续到 8、奖励回环到 20（REWARDS[(s-1)%7]）
        int[] want = {20, 30, 40, 50, 60, 80, 120, 20};
        int total = 0;
        for (int i = 0; i < want.length; i++) {
            var out = svc.checkin(uid, DAY1 + i * DAY);
            assertEquals(want[i], out.granted(), "第 " + (i + 1) + " 天奖励");
            assertEquals(i + 1, out.view().streak(), "第 " + (i + 1) + " 天连击数");
            total += want[i];
            assertEquals(total, out.balance());
        }
    }

    @Test
    void gapResetsStreakToOne() {
        svc.checkin(uid, DAY1);
        svc.checkin(uid, DAY1 + DAY);           // streak 2
        var out = svc.checkin(uid, DAY1 + 3 * DAY); // 断一天 → streak 1 +20
        assertEquals(20, out.granted());
        assertEquals(1, out.view().streak());
    }

    @Test
    void sameDaySecondAttemptGrantsNothing() {
        var first = svc.checkin(uid, DAY1);
        assertEquals(20, first.granted());
        var second = svc.checkin(uid, DAY1 + 3_600_000L);   // 同日再点
        assertEquals(0, second.granted());
        assertEquals(20, second.balance());
        assertFalse(second.view().canCheckin());
        // 打卡行只有一条（upsert 语义，不叠 streak）
        var row = session.getMapper(GameCheckinMapper.class).row(uid, Coins.dayKey(DAY1, ZONE));
        assertNotNull(row);
        assertEquals(1, row.streak());
    }

    @Test
    void stateShowsTodayBeforeAndTomorrowAfter() {
        // 未打卡：streak=0（昨无行）、canCheckin=true、nextReward=今日档 20
        var s0 = svc.state(uid, DAY1);
        assertEquals(0, s0.streak());
        assertTrue(s0.canCheckin());
        assertEquals(20, s0.nextReward());
        svc.checkin(uid, DAY1);
        // 已打卡：streak=1、canCheckin=false、nextReward=明日档 30
        var s1 = svc.state(uid, DAY1);
        assertEquals(1, s1.streak());
        assertFalse(s1.canCheckin());
        assertEquals(30, s1.nextReward());
        // 次日未打卡：streak=昨日连击 1、今日应得 = REWARDS[(1+1-1)%7] = 30
        var s2 = svc.state(uid, DAY1 + DAY);
        assertEquals(1, s2.streak());
        assertTrue(s2.canCheckin());
        assertEquals(30, s2.nextReward());
    }

    @Test
    void dayFlipRacesKeepLedgerUkSoleTruth() {
        // 同一 UTC 日内两次并发语义调用（无行判重靠 state→checkin 序列）：
        // 第一次建行 +20；模拟"另一路径拿着旧 state 再打"——今天已有行，直接吞。
        svc.checkin(uid, DAY1);
        var out = svc.checkin(uid, DAY1);
        assertEquals(0, out.granted());
        assertEquals(1, session.getMapper(GameCoinLedgerMapper.class).ledger(uid, 10).size());
    }
}
