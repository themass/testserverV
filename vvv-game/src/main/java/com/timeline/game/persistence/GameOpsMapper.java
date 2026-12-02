package com.timeline.game.persistence;

import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;
import java.util.List;

/**
 * 运营目录表（game_venue / game_rule_preset）。读腿给 catalog；写腿给 GameAdminController
 * （admin 先 venueRow/presetRow 查现值合并，再整行 UPDATE——R2 只改种子行，无 INSERT/DELETE）。
 * 注解 SQL（无 XML）；结果按 record 构造器参数顺序位置映射（全仓约定）。
 */
public interface GameOpsMapper {
    record VenueRow(int capacity, String preset, String ticket, String label,
                    int fee, int reward, int enabled, int sortOrder) {}
    record PresetRow(String id, String label, int boardSize, int planeCount,
                     int turnSeconds, int hintAllowed, int enabled) {}

    /** 全量场地行（含停用——admin 列表要看到停用行；启用过滤在 catalog 内存侧做）。 */
    @Select("SELECT capacity, preset, ticket, label, fee, reward, enabled, sort_order "
        + "FROM game_venue ORDER BY sort_order")
    List<VenueRow> venues();

    @Select("SELECT id, label, board_size, plane_count, turn_seconds, hint_allowed, enabled "
        + "FROM game_rule_preset ORDER BY id")
    List<PresetRow> presets();

    /** 闯关关卡目录（V005 种子，封闭 1..20；admin 不编辑——R5 关卡即玩法内容）。 */
    record CampaignLevelRow(int seq, int chapter, String label, int boardSize, int planeCount,
                            int turnSeconds, int hintAllowed, String botTier, int rewardCoins) {}

    @Select("SELECT seq, chapter, label, board_size, plane_count, turn_seconds, "
        + "hint_allowed, bot_tier, reward_coins FROM game_campaign_level ORDER BY seq")
    List<CampaignLevelRow> campaignLevels();

    /** 三元组定位单行（uk_game_venue）；无行返回 null（admin 回 VENUE_NOT_FOUND）。 */
    @Select("SELECT capacity, preset, ticket, label, fee, reward, enabled, sort_order "
        + "FROM game_venue WHERE capacity = #{capacity} AND preset = #{preset} AND ticket = #{ticket}")
    VenueRow venueRow(@Param("capacity") int capacity, @Param("preset") String preset,
                      @Param("ticket") String ticket);

    /** 整行写回（调用方已合并现值）；返回影响行数，0 行 = 并发删除/键错，按 NOT_FOUND 处理。 */
    @Update("UPDATE game_venue SET label = #{label}, fee = #{fee}, reward = #{reward}, "
        + "enabled = #{enabled}, sort_order = #{sortOrder} "
        + "WHERE capacity = #{capacity} AND preset = #{preset} AND ticket = #{ticket}")
    int updateVenue(@Param("capacity") int capacity, @Param("preset") String preset,
                    @Param("ticket") String ticket, @Param("label") String label,
                    @Param("fee") int fee, @Param("reward") int reward,
                    @Param("enabled") int enabled, @Param("sortOrder") int sortOrder);

    @Select("SELECT id, label, board_size, plane_count, turn_seconds, hint_allowed, enabled "
        + "FROM game_rule_preset WHERE id = #{id}")
    PresetRow presetRow(@Param("id") String id);

    @Update("UPDATE game_rule_preset SET label = #{label}, board_size = #{boardSize}, "
        + "plane_count = #{planeCount}, turn_seconds = #{turnSeconds}, "
        + "hint_allowed = #{hintAllowed}, enabled = #{enabled} WHERE id = #{id}")
    int updatePreset(@Param("id") String id, @Param("label") String label,
                     @Param("boardSize") int boardSize, @Param("planeCount") int planeCount,
                     @Param("turnSeconds") int turnSeconds, @Param("hintAllowed") int hintAllowed,
                     @Param("enabled") int enabled);
}
