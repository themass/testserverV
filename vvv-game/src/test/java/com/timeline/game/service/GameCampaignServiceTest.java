package com.timeline.game.service;

import com.timeline.game.persistence.GameCampaignMapper;
import com.timeline.game.persistence.GameOpsMapper;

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
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * 闯关进度服务（运营层 §5.5，R5）。钉四件事：
 * ① 目录：20 行种子、quad 沿章递进、bot_tier 三段、reward=30+10*(seq-1)（catalog 腿）；
 * ② 严格解锁：seq == highestWon+1 才可进（无进度从 1 起；跳关被拒；用户间互不影响）；
 * ③ upsertWin 重放安全：won 单调置 1，best_moves 取历史最小（LEAST）——更差的重放
 *    不劣化已有最好成绩（Review Focus #3）；
 * ④ states() 给全 20 关视图（无进度行也出 won=false 行）+ nextLevel 指针（全通 = 21 哨兵）。
 *
 * mapper 走"每调用一个会话"的 JDK 代理（生产 SqlSessionTemplate 同款，GameOpsCatalogTest 注释）。
 */
class GameCampaignServiceTest {

    private static SqlSessionFactory h2() {
        try {
            JdbcDataSource ds = new JdbcDataSource();
            ds.setURL("jdbc:h2:mem:campaign_" + System.nanoTime()
                + ";MODE=MySQL;DATABASE_TO_LOWER=TRUE;DB_CLOSE_DELAY=-1");
            ds.setUser("sa");
            try (Connection c = ds.getConnection();
                 Reader r = new InputStreamReader(
                     GameCampaignServiceTest.class.getClassLoader()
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
            cfg.addMapper(GameCampaignMapper.class);
            cfg.addMapper(GameOpsMapper.class);
            return new SqlSessionFactoryBuilder().build(cfg);
        } catch (Exception e) {
            throw new IllegalStateException(e);
        }
    }

    private static <T> T proxy(Class<T> iface, SqlSessionFactory f) {
        return iface.cast(java.lang.reflect.Proxy.newProxyInstance(
            iface.getClassLoader(), new Class<?>[]{iface},
            (p, method, args) -> {
                try (SqlSession s = f.openSession(true)) {
                    return method.invoke(s.getMapper(iface), args);
                }
            }));
    }

    @Test
    void 目录二十关quad递进reward公式() {
        GameOpsCatalog cat = new GameOpsCatalog(proxy(GameOpsMapper.class, h2()), 30_000);
        List<GameOpsCatalog.CampaignLevel> levels = cat.campaignLevels();
        assertEquals(20, levels.size());
        GameOpsCatalog.CampaignLevel l1 = cat.campaignLevel(1);
        assertEquals(1, l1.chapter());
        assertEquals(8, l1.boardSize());
        assertEquals(1, l1.planeCount());
        assertEquals(30, l1.turnSeconds());
        assertTrue(l1.hintAllowed());
        assertEquals("easy", l1.botTier());
        assertEquals(30, l1.rewardCoins());
        GameOpsCatalog.CampaignLevel l16 = cat.campaignLevel(16);
        assertEquals(4, l16.chapter());
        assertEquals(14, l16.boardSize());
        assertEquals(3, l16.planeCount());
        assertEquals(15, l16.turnSeconds());
        assertFalse(l16.hintAllowed());
        assertEquals("hard", l16.botTier());
        assertEquals(30 + 10 * 15, l16.rewardCoins());
        assertNull(cat.campaignLevel(21), "封闭目录：21 关不存在");
        // tier 三段口径（§5.5 种子）：1-5 easy、6-12 normal、13-20 hard
        assertEquals("easy", cat.campaignLevel(5).botTier());
        assertEquals("normal", cat.campaignLevel(6).botTier());
        assertEquals("normal", cat.campaignLevel(12).botTier());
        assertEquals("hard", cat.campaignLevel(13).botTier());
    }

    @Test
    void 严格解锁只许highestWon加一() {
        SqlSessionFactory f = h2();
        GameCampaignService svc =
            new GameCampaignService(proxy(GameCampaignMapper.class, f), new GameOpsCatalog(proxy(GameOpsMapper.class, f), 30_000));
        assertEquals(0, svc.highestWon(10));
        assertTrue(svc.unlocked(10, 1));
        assertFalse(svc.unlocked(10, 2), "无进度时第 2 关锁");
        proxy(GameCampaignMapper.class, f).upsertWin(10, 1, 12);
        assertEquals(1, svc.highestWon(10));
        assertTrue(svc.unlocked(10, 2));
        assertFalse(svc.unlocked(10, 3));
        assertFalse(svc.unlocked(10, 1), "已赢的关不是下一关：重打开走 CAMPAIGN_LOCKED（奖励有 uk 兜底，但玩法上按严格解锁）");
        // 不同用户互不影响
        assertEquals(0, svc.highestWon(20));
        assertTrue(svc.unlocked(20, 1));
    }

    @Test
    void upsertWin重放取小bestMoves不劣化() {
        GameCampaignMapper m = proxy(GameCampaignMapper.class, h2());
        m.upsertWin(10, 3, 20);
        m.upsertWin(10, 3, 9);     // 更好的重放：取小
        m.upsertWin(10, 3, 30);    // 更差的重放：不劣化
        GameCampaignMapper.ProgressRow r = m.progress(10).stream()
            .filter(p -> p.levelSeq() == 3).findFirst().orElseThrow();
        assertEquals(1, r.won());
        assertEquals(9, r.bestMoves());
    }

    @Test
    void states给全二十关视图与next指针() {
        SqlSessionFactory f = h2();
        GameCampaignMapper m = proxy(GameCampaignMapper.class, f);
        GameCampaignService svc = new GameCampaignService(m, new GameOpsCatalog(proxy(GameOpsMapper.class, f), 30_000));
        m.upsertWin(10, 1, 12);
        m.upsertWin(10, 2, 8);
        List<GameCampaignService.LevelState> states = svc.states(10);
        assertEquals(20, states.size());
        assertTrue(states.get(0).won());
        assertEquals(12, states.get(0).bestMoves());
        assertFalse(states.get(2).won());
        assertNull(states.get(2).bestMoves());
        assertEquals(3, svc.nextLevel(10));
        // 全通后 next = 21（哨兵：无下一关）
        for (int seq = 3; seq <= 20; seq++) m.upsertWin(10, seq, 5);
        assertEquals(21, svc.nextLevel(10));
        assertNotNull(svc.states(20).get(0));   // 无进度用户也有全视图
        assertEquals(1, svc.nextLevel(20));
    }
}
