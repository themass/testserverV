package com.timeline.vpn.dao.db;

/** game_wechat_bind 行（V003）。openid→user 一行绑定，vpn.user 不动。 */
public record WxBindPo(long id, long userId, String openid, String unionid, long boundAtMs) {}
