package com.timeline.game.service;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.io.Reader;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.time.ZoneOffset;
import java.util.List;

import org.apache.ibatis.jdbc.ScriptRunner;
import org.h2.jdbcx.JdbcDataSource;
import org.apache.ibatis.mapping.Environment;
import org.apache.ibatis.session.Configuration;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;
import org.apache.ibatis.transaction.jdbc.JdbcTransactionFactory;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import com.timeline.game.domain.Coins;
import com.timeline.game.persistence.GameCoinLedgerMapper;
import com.timeline.game.persistence.GameMatchMapper;
import com.timeline.game.persistence.GameProfileMapper;
import com.timeline.game.persistence.GameProgressMapper;
import com.timeline.game.persistence.GameWalletMapper;

/**
 * 登录赠币接线（spec §5.1 / §7.3：COIN.LOGIN_GRANT 此前从未被引用——补上缺口）。
 * 语义钉死：profile() 首次触达当日发 +50（entry_key login:{uid}:{day}）；
 * 同日重复 profile 不重发；跨日再发一笔；发币计入净增封顶（LOGIN 非豁免）。
 */
class LoginGrantWiringTest {

    private static final ZoneOffset ZONE = ZoneOffset.UTC;
    private static final long AT = 1_795_000_000_000L;   // 基准时刻，测试里只加天数

    private SqlSession session;

    @BeforeEach
    void setUp() throws Exception {
        JdbcDataSource ds = new JdbcDataSource();
        ds.setURL("jdbc:h2:mem:login_" + System.nanoTime()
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
        cfg.addMapper(GameProfileMapper.class);
        cfg.addMapper(GameProgressMapper.class);
        cfg.addMapper(GameWalletMapper.class);
        cfg.addMapper(GameCoinLedgerMapper.class);
        cfg.addMapper(GameMatchMapper.class);
        session = new SqlSessionFactoryBuilder().build(cfg).openSession(true);
    }

    private static Reader openH2Schema() {
        InputStream in = LoginGrantWiringTest.class.getClassLoader()
            .getResourceAsStream("db/game/h2-schema.sql");
        assertNotNull(in, "h2-schema.sql 不在测试 classpath 上");
        return new InputStreamReader(in, StandardCharsets.UTF_8);
    }

    private static final class NullWriter extends java.io.Writer {
        @Override public void write(char[] cbuf, int off, int len) {}
        @Override public void flush() {}
        @Override public void close() {}
    }

    private GameProfileService service() {
        GameWalletService walletService = new GameWalletService(
            session.getMapper(GameWalletMapper.class), session.getMapper(GameCoinLedgerMapper.class));
        return new GameProfileService(session.getMapper(GameProfileMapper.class),
            session.getMapper(GameProgressMapper.class), session.getMapper(GameWalletMapper.class),
            session.getMapper(GameCoinLedgerMapper.class), session.getMapper(GameMatchMapper.class),
            null, walletService, ZONE);
    }

    @Test
    void firstProfileOfDayGrantsLoginGift() {
        GameProfileService svc = service();
        GameProfileService.ProfileView v = svc.profile(7L, "初见", AT);
        assertEquals(Coins.LOGIN_GRANT, v.coins().balance());
        var w = session.getMapper(GameWalletMapper.class).wallet(7L);
        assertEquals(1, w.loginDone());
        assertEquals(Coins.LOGIN_GRANT, w.netGain());
        List<GameCoinLedgerMapper.LedgerRow> rows = session.getMapper(GameCoinLedgerMapper.class).ledger(7L, 10);
        assertEquals(1, rows.size());
        assertEquals("login", rows.get(0).reason());
        assertEquals("login:7:" + Coins.dayKey(AT, ZONE), rows.get(0).entryKey());
        assertEquals(Coins.LOGIN_GRANT, rows.get(0).delta());
    }

    @Test
    void sameDayRepeatDoesNotRegrant() {
        GameProfileService svc = service();
        svc.profile(8L, "a", AT);
        GameProfileService.ProfileView v = svc.profile(8L, "a", AT + 3_600_000L);
        assertEquals(Coins.LOGIN_GRANT, v.coins().balance());
        assertEquals(1, session.getMapper(GameCoinLedgerMapper.class).ledger(8L, 10).size());
    }

    @Test
    void nextDayGrantsAgain() {
        GameProfileService svc = service();
        svc.profile(9L, "a", AT);
        long nextDay = AT + 24L * 3600 * 1000;
        assertTrue(Coins.dayKey(nextDay, ZONE).equals(Coins.dayKey(AT, ZONE)) == false);
        GameProfileService.ProfileView v = svc.profile(9L, "a", nextDay);
        assertEquals(2 * Coins.LOGIN_GRANT, v.coins().balance());
        var w = session.getMapper(GameWalletMapper.class).wallet(9L);
        assertEquals(Coins.LOGIN_GRANT, w.netGain());   // 跨日重置后只计当日一笔
    }
}
