package com.timeline.vpn.dao.db;

import org.apache.ibatis.annotations.Param;

/**
 * 微信 openid → vpn.user 链接表 DAO（V003 game_wechat_bind，2026-12-01 三端开工）。
 * 只读/写 game_* 表，vpn.user 一律不碰（RADIUS 共用表，迁移纪律）。
 * SQL 见 mybatis/mapper/WxBindMapper.xml；接口在本包由 VVVLinkApplication 的 @MapperScan 装载。
 */
public interface WxBindDao {

    void insert(@Param("userId") long userId, @Param("openid") String openid,
                @Param("unionid") String unionid, @Param("boundAtMs") long boundAtMs);

    WxBindPo findByOpenid(@Param("openid") String openid);

    WxBindPo findByUserId(@Param("userId") long userId);
}
