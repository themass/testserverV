package com.timeline.game.persistence;

import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

/**
 * 闯关（运营层 §5.5，R5）：进度表读写。关卡目录（game_campaign_level）读腿在
 * GameOpsMapper（catalog 统一刷）；这里只有用户进度。
 * 注解 SQL；record 按 SELECT 列序位置映射（全仓约定）。
 */
public interface GameCampaignMapper {
    record ProgressRow(int levelSeq, int won, Integer bestMoves) {}

    /**
     * 关卡奖励额（结算腿用；目录读腿在 GameOpsMapper.catalog）。种子封闭且 admin 不可编辑
     * （R5），settle 内现读即玩法口径；行不存在回 null（调用方按 0 处理）。
     */
    @Select("SELECT reward_coins FROM game_campaign_level WHERE seq = #{seq}")
    Integer rewardCoins(@Param("seq") int seq);

    @Select("SELECT level_seq, won, best_moves FROM game_campaign_progress "
        + "WHERE user_id = #{userId}")
    List<ProgressRow> progress(@Param("userId") long userId);

    /**
     * 赢一关落状态（重放安全）：撞键 won 恒置 1、best_moves 取历史最小（LEAST）——
     * 同关再赢一次发数更差也不劣化最好成绩（Review Focus #3）。发币幂等归 ledger uk，
     * 此语句只记状态；updated_at 交给列的 ON UPDATE CURRENT_TIMESTAMP（同 game_checkin 口径，
     * 审计时刻另有 ledger，这里不传长整型时钟）。
     */
    @Insert("INSERT INTO game_campaign_progress (user_id, level_seq, won, best_moves) "
        + "VALUES (#{userId}, #{levelSeq}, 1, #{moves}) "
        + "ON DUPLICATE KEY UPDATE won = 1, "
        + "best_moves = LEAST(COALESCE(best_moves, VALUES(best_moves)), VALUES(best_moves))")
    int upsertWin(@Param("userId") long userId, @Param("levelSeq") int levelSeq,
                  @Param("moves") int moves);
}
