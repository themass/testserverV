package com.timeline.game.service;

import com.timeline.game.persistence.GameCampaignMapper;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 闯关进度（运营层 §5.5，R5）：解锁判定与进度视图。
 *
 * 严格解锁（计划钉死）：可进 = seq == highestWon + 1——已赢的关不再当新关打（重打没有
 * 第二份奖励，ledger uk 也只兜底一次）。目录缺席（ops 未装配）一律不可进。
 *
 * 本类只读进度、不写：写（upsertWin）在结算腿（GameSettlementService 的 campaign 分支）——
 * 状态与发币同事务，重放安全靠 mapper 的 LEAST。
 */
public final class GameCampaignService {

    /** 单关进度（won=false 时 bestMoves=null）。 */
    public record LevelState(int seq, boolean won, Integer bestMoves) {}

    private final GameCampaignMapper mapper;
    private final GameOpsCatalog catalog;

    public GameCampaignService(GameCampaignMapper mapper, GameOpsCatalog catalog) {
        this.mapper = mapper;
        this.catalog = catalog;
    }

    /** 已赢的最大连续关号：从 1 起连续 won 才前进（跳写进度行不会跳解锁）。无进度 0。 */
    public int highestWon(long userId) {
        Map<Integer, Boolean> won = new HashMap<>();
        for (GameCampaignMapper.ProgressRow r : mapper.progress(userId)) {
            if (r.won() != 0) won.put(r.levelSeq(), true);
        }
        int n = 0;
        while (won.containsKey(n + 1)) n++;
        return n;
    }

    /** 解锁判定：恰好下一关，且该关在目录里。 */
    public boolean unlocked(long userId, int seq) {
        return catalog != null && catalog.campaignLevel(seq) != null
            && seq == highestWon(userId) + 1;
    }

    /** 下一可打关（无目录/目录空回 0；全通关回 21 哨兵）。 */
    public int nextLevel(long userId) {
        int next = highestWon(userId) + 1;
        var levels = catalog == null ? List.<GameOpsCatalog.CampaignLevel>of() : catalog.campaignLevels();
        return levels.isEmpty() || next > levels.size() ? (levels.isEmpty() ? 0 : levels.size() + 1) : next;
    }

    /** 全目录进度的视图（seq 升序）：没打过的关也出行（won=false）。 */
    public List<LevelState> states(long userId) {
        Map<Integer, GameCampaignMapper.ProgressRow> bySeq = new HashMap<>();
        for (GameCampaignMapper.ProgressRow r : mapper.progress(userId)) bySeq.put(r.levelSeq(), r);
        List<LevelState> out = new ArrayList<>();
        if (catalog != null) {
            for (var l : catalog.campaignLevels()) {
                var p = bySeq.get(l.seq());
                out.add(new LevelState(l.seq(), p != null && p.won() != 0,
                    p == null ? null : p.bestMoves()));
            }
        }
        return out;
    }
}
