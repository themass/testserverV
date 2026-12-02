package com.timeline.game.persistence;

import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

/**
 * 只碰 game_checkin 一张表（运营层 spec §5.1：一天一行打卡状态，发币幂等归 ledger uk）。
 * 注解 SQL；record 按 SELECT 列序位置映射（全仓约定）。
 *
 * 键纪律：day_key 是 Coins.dayKey 的 yyyy-M-d 非补零格式——字符串排序不可用
 * （'2026-9-30' > '2026-12-1'），所以本 mapper 只做精确键查，"昨天"由服务层
 * 用 LocalDate 算出键再查，不做任何按 day 的扫描/排序。
 */
public interface GameCheckinMapper {
    record CheckinRow(String dayKey, int streak) {}

    @Select("SELECT day_key, streak FROM game_checkin WHERE user_id=#{userId} AND day_key=#{dayKey}")
    CheckinRow row(@Param("userId") long userId, @Param("dayKey") String dayKey);

    /** 打卡落状态：(user_id, day_key) 撞键只更新 streak；发币另走 ledger（uk 幂等）。 */
    @Insert("INSERT INTO game_checkin (user_id, day_key, streak) VALUES (#{userId}, #{dayKey}, #{streak}) "
        + "ON DUPLICATE KEY UPDATE streak=VALUES(streak)")
    int upsert(@Param("userId") long userId, @Param("dayKey") String dayKey,
               @Param("streak") int streak);
}
