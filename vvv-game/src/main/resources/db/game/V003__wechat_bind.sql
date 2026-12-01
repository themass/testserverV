-- V003__wechat_bind.sql —— 微信 openid → 平台账号 链接表（2026-12-01 三端开工）
--
-- 纪律：只碰 game_* 前缀，绝不改 vpn.user（与 RADIUS/VPN 共用，uk_name + pwd NOT NULL）。
-- 语义：openid→user_id 一行绑定；"绑定已有网页账号" = 往这张表插一行；
--       wxlogin 无绑定 → 先经 UserService.reg 建最小 user，再插本表一行。
-- 写法：只用 MySQL 5.6 子集（前向兼容，真库 8.0.46 一次通过，同 V001/V002 口径）。
CREATE TABLE IF NOT EXISTS game_wechat_bind (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT NOT NULL,
  openid VARCHAR(64) NOT NULL,
  unionid VARCHAR(64) DEFAULT NULL,
  bound_at BIGINT NOT NULL COMMENT 'epoch ms',
  UNIQUE KEY uk_openid (openid),
  KEY idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO game_schema_version (version_no, description)
  VALUES (3, 'wechat openid -> user link table');
