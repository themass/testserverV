package com.timeline.game.persistence;

import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

/**
 * 管理面审计流水（game_admin_log，运营层 §5.4/§5.6）。
 * 每个 admin 写成功后一行：who 固定 "admin"（单 token 体系没有个人身份），
 * payload 是请求 body 的 JSON 序列化（controller 侧截 512）。只写读两腿，永不改删。
 */
public interface GameAdminLogMapper {
    record LogRow(String who, String action, String payload, long atMs) {}

    @Insert("INSERT INTO game_admin_log (who, action, payload, at_ms) "
        + "VALUES (#{who}, #{action}, #{payload}, #{atMs})")
    int insert(@Param("who") String who, @Param("action") String action,
               @Param("payload") String payload, @Param("atMs") long atMs);

    /** 最近 N 条（倒序）——排障用，路由暂不暴露；测试经它核对审计腿。 */
    @Select("SELECT who, action, payload, at_ms FROM game_admin_log ORDER BY id DESC LIMIT #{limit}")
    List<LogRow> logs(@Param("limit") int limit);
}
