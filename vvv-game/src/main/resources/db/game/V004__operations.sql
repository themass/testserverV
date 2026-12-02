-- V004__operations.sql —— 运营层目录表（venue 场地 / rule_preset 规则 / checkin 打卡 / admin_log 审计）+ game_match 费用快照列
--
-- 设计：docs/superpowers/specs/2026-12-02-operations-layer-design.md §5.2/§5.3/§5.1/§5.6，裁决 R1/R4。
-- 纪律：只碰 game_* 前缀；只用 MySQL 5.6 子集（同 V001/V003 口径，真库 8.0.46 兼容）；逐条执行、禁 --force。
-- 语义：
--   * game_venue 一行 = (capacity,preset,ticket) 三元组（R1：与现 wire 的 queue key 完全同形）。
--     种子 = TICKETS 常量全组合展开（3×4×3=36 行），数值与线上一致 ⇒ 上线行为零变化（spec §7.6）。
--   * game_rule_preset 种子 = Ruleset.PRESETS 现值；id 是封闭枚举，admin 只编辑/启停种子行（R2）。
--   * game_checkin (user_id,day) 一天一行；streak=连击天数。发币幂等靠 ledger uk，此表只记状态。
--   * game_admin_log 追加式审计（who/action/payload/at_ms）。
--   * game_match.ticket_fee/ticket_reward = 付费时点快照（R4）：退款/胜利奖励读快照不读活配置。
--     默认 0：历史行与 free 局语义即"无门票费"。
CREATE TABLE IF NOT EXISTS game_venue (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  capacity TINYINT NOT NULL,
  preset VARCHAR(12) NOT NULL,                          -- beginner/standard/advanced/expert（封闭枚举）
  ticket VARCHAR(12) NOT NULL,                          -- free/standard/advanced（封闭枚举）
  label VARCHAR(32) NOT NULL,
  fee INT NOT NULL DEFAULT 0,                           -- 进桌门票扣费（分币）
  reward INT NOT NULL DEFAULT 0,                        -- 获胜门票返还/奖励
  enabled TINYINT NOT NULL DEFAULT 1,
  sort_order INT NOT NULL DEFAULT 0,                    -- 大厅展示序
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uk_game_venue (capacity, preset, ticket)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS game_rule_preset (
  id VARCHAR(12) NOT NULL PRIMARY KEY,                  -- beginner/standard/advanced/expert（封闭枚举，不可新增 id）
  label VARCHAR(32) NOT NULL,
  board_size SMALLINT NOT NULL,
  plane_count SMALLINT NOT NULL,
  turn_seconds SMALLINT NOT NULL,
  hint_allowed TINYINT NOT NULL DEFAULT 0,
  enabled TINYINT NOT NULL DEFAULT 1,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS game_checkin (
  user_id BIGINT NOT NULL,
  day_key VARCHAR(10) NOT NULL,                         -- '2026-12-02'，服务端本地日（同 game_wallet.day_key 口径；day 是 H2 保留字，故用 day_key）
  streak INT NOT NULL,                                  -- 连击天数（断日回 1）
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, day_key)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS game_admin_log (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  who VARCHAR(64) NOT NULL,                             -- 'admin'（单 token，无角色，spec §7.5）
  action VARCHAR(32) NOT NULL,                          -- venue.update / preset.update / room.close …
  payload VARCHAR(512) DEFAULT NULL,                    -- 请求 JSON（截 512）
  at_ms BIGINT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- R4：费用快照列（历史行 = 0，等价"当时无门票费"）
ALTER TABLE game_match ADD COLUMN ticket_fee INT NOT NULL DEFAULT 0;
ALTER TABLE game_match ADD COLUMN ticket_reward INT NOT NULL DEFAULT 0;

-- ---------- 种子：规则预设（= Ruleset.PRESETS 现值） ----------
INSERT INTO game_rule_preset (id, label, board_size, plane_count, turn_seconds, hint_allowed) VALUES
  ('beginner',  '新手',  8, 1, 30, 1),
  ('standard',  '标准', 10, 1, 20, 1),
  ('advanced',  '进阶', 12, 2, 20, 0),
  ('expert',    '专家', 14, 3, 15, 0);

-- ---------- 种子：场地 = 现常量全组合（fee/reward = Coins.TICKETS 现值） ----------
INSERT INTO game_venue (capacity, preset, ticket, label, fee, reward, sort_order) VALUES
  (2, 'beginner',  'free',     '免费',   0,   0,  0),
  (2, 'beginner',  'standard', '标准',  50,  80,  1),
  (2, 'beginner',  'advanced', '高级', 100, 160,  2),
  (2, 'standard',  'free',     '免费',   0,   0,  3),
  (2, 'standard',  'standard', '标准',  50,  80,  4),
  (2, 'standard',  'advanced', '高级', 100, 160,  5),
  (2, 'advanced',  'free',     '免费',   0,   0,  6),
  (2, 'advanced',  'standard', '标准',  50,  80,  7),
  (2, 'advanced',  'advanced', '高级', 100, 160,  8),
  (2, 'expert',    'free',     '免费',   0,   0,  9),
  (2, 'expert',    'standard', '标准',  50,  80, 10),
  (2, 'expert',    'advanced', '高级', 100, 160, 11),
  (3, 'beginner',  'free',     '免费',   0,   0, 12),
  (3, 'beginner',  'standard', '标准',  50,  80, 13),
  (3, 'beginner',  'advanced', '高级', 100, 160, 14),
  (3, 'standard',  'free',     '免费',   0,   0, 15),
  (3, 'standard',  'standard', '标准',  50,  80, 16),
  (3, 'standard',  'advanced', '高级', 100, 160, 17),
  (3, 'advanced',  'free',     '免费',   0,   0, 18),
  (3, 'advanced',  'standard', '标准',  50,  80, 19),
  (3, 'advanced',  'advanced', '高级', 100, 160, 20),
  (3, 'expert',    'free',     '免费',   0,   0, 21),
  (3, 'expert',    'standard', '标准',  50,  80, 22),
  (3, 'expert',    'advanced', '高级', 100, 160, 23),
  (4, 'beginner',  'free',     '免费',   0,   0, 24),
  (4, 'beginner',  'standard', '标准',  50,  80, 25),
  (4, 'beginner',  'advanced', '高级', 100, 160, 26),
  (4, 'standard',  'free',     '免费',   0,   0, 27),
  (4, 'standard',  'standard', '标准',  50,  80, 28),
  (4, 'standard',  'advanced', '高级', 100, 160, 29),
  (4, 'advanced',  'free',     '免费',   0,   0, 30),
  (4, 'advanced',  'standard', '标准',  50,  80, 31),
  (4, 'advanced',  'advanced', '高级', 100, 160, 32),
  (4, 'expert',    'free',     '免费',   0,   0, 33),
  (4, 'expert',    'standard', '标准',  50,  80, 34),
  (4, 'expert',    'advanced', '高级', 100, 160, 35);

INSERT INTO game_schema_version (version_no, description)
  VALUES (4, 'operations: venue/rule_preset/checkin/admin_log + match fee snapshot cols');
