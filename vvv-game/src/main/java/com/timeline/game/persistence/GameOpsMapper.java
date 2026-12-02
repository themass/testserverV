package com.timeline.game.persistence;

import org.apache.ibatis.annotations.Select;
import java.util.List;

/**
 * 只读运营目录表（game_venue / game_rule_preset；写路径在 GameAdminController 经各自 UPDATE 语句）。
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
}
