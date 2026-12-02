-- ============================================================================
-- H2 测试专用 schema：与 db/game/V001__core.sql 的表集合等价（仅测试用，不是 V001 的替代品）。
-- 目标：H2 2.2 MODE=MySQL（见 GamePersistenceH2Test），列名/类型/键必须与 V001 保持一致，
-- 否则 mapper 里按列序位置映射的 record 会在测试里失去意义。
-- 与 V001 的差异（均为 H2 语法限制，已验证 2.2.224）：
--   * DROP TABLE IF EXISTS 前置：每个测试方法重建干净表，互不串数据。
--   * ENGINE/CHARSET 子句照抄——H2 MySQL 模式直接忽略它们，保留是为了和 V001 逐字对齐。
--   * 业务键列的 CHARACTER SET utf8mb4 COLLATE utf8mb4_bin 照抄——H2 MySQL 模式接受该子句，
--     但 H2 按列类型而非 collation 比较，大小写敏感语义只在真库验证（audit/迁移时人工盯）。
-- 生产库永远执行真正的 V001，这里只是让 mapper 的 SQL 能在 CI 里跑起来。
-- ============================================================================

DROP TABLE IF EXISTS game_campaign_progress;
DROP TABLE IF EXISTS game_campaign_level;
DROP TABLE IF EXISTS game_admin_log;
DROP TABLE IF EXISTS game_checkin;
DROP TABLE IF EXISTS game_venue;
DROP TABLE IF EXISTS game_rule_preset;
DROP TABLE IF EXISTS game_shot;
DROP TABLE IF EXISTS game_coin_ledger;
DROP TABLE IF EXISTS game_match_player;
DROP TABLE IF EXISTS game_match;
DROP TABLE IF EXISTS game_wallet;
DROP TABLE IF EXISTS game_progress;
DROP TABLE IF EXISTS game_season;
DROP TABLE IF EXISTS game_profile;
DROP TABLE IF EXISTS game_schema_version;

CREATE TABLE game_schema_version (
  version_no INT NOT NULL PRIMARY KEY,
  description VARCHAR(200) NOT NULL,
  applied_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE game_profile (
  user_id BIGINT NOT NULL PRIMARY KEY,
  nickname VARCHAR(32) NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  last_seen_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY ix_game_profile_seen (last_seen_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE game_progress (
  user_id BIGINT NOT NULL PRIMARY KEY,
  season_no INT NOT NULL,
  tier TINYINT NOT NULL DEFAULT 0,
  stars TINYINT NOT NULL DEFAULT 0,
  mmr INT NOT NULL DEFAULT 1200,
  loss_streak TINYINT NOT NULL DEFAULT 0,
  wins INT NOT NULL DEFAULT 0,
  losses INT NOT NULL DEFAULT 0,
  total_hits INT NOT NULL DEFAULT 0,
  best_tier TINYINT NOT NULL DEFAULT 0,
  best_stars TINYINT NOT NULL DEFAULT 0,
  streak INT NOT NULL DEFAULT 0,
  scoring_games INT NOT NULL DEFAULT 0,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY ix_game_progress_board (tier, stars, wins)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE game_wallet (
  user_id BIGINT NOT NULL PRIMARY KEY,
  coin_balance INT NOT NULL DEFAULT 0,
  day_key VARCHAR(10) NOT NULL,
  login_done TINYINT NOT NULL DEFAULT 0,
  game_grants INT NOT NULL DEFAULT 0,
  ticket_plays INT NOT NULL DEFAULT 0,
  ad_grants INT NOT NULL DEFAULT 0,
  net_gain INT NOT NULL DEFAULT 0,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE game_coin_ledger (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT NOT NULL,
  entry_key VARCHAR(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  reason VARCHAR(16) NOT NULL,
  delta INT NOT NULL,
  ref VARCHAR(64) DEFAULT NULL,
  at_ms BIGINT NOT NULL,
  capped TINYINT NOT NULL DEFAULT 0,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uk_game_coin_ledger_entry (user_id, entry_key),
  KEY ix_game_coin_ledger_user (user_id, id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE game_match (
  match_id VARCHAR(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL PRIMARY KEY,
  season_no INT NOT NULL,
  mode VARCHAR(12) NOT NULL,
  preset VARCHAR(12) NOT NULL,
  capacity TINYINT NOT NULL,
  ticket VARCHAR(12) NOT NULL DEFAULT 'free',
  board_size TINYINT NOT NULL,
  plane_count TINYINT NOT NULL,
  started_at_ms BIGINT NOT NULL,
  ended_at_ms BIGINT DEFAULT NULL,
  duration_ms INT DEFAULT NULL,
  finished TINYINT NOT NULL DEFAULT 0,
  close_reason VARCHAR(16) DEFAULT NULL,
  human_count TINYINT NOT NULL DEFAULT 0,
  -- V004 用 ALTER 加列；镜像直接在 CREATE 里带列（DROP/CREATE 重建等价）
  ticket_fee INT NOT NULL DEFAULT 0,
  ticket_reward INT NOT NULL DEFAULT 0,
  KEY ix_game_match_season (season_no, started_at_ms)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE game_match_player (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  match_id VARCHAR(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  seat TINYINT NOT NULL,
  user_id BIGINT DEFAULT NULL,
  bot TINYINT NOT NULL DEFAULT 0,
  final_rank TINYINT DEFAULT NULL,
  eliminated_round INT DEFAULT NULL,
  hits INT NOT NULL DEFAULT 0,
  win TINYINT NOT NULL DEFAULT 0,
  delta_star TINYINT NOT NULL DEFAULT 0,
  mmr_before INT DEFAULT NULL,
  mmr_after INT DEFAULT NULL,
  scoring TINYINT NOT NULL DEFAULT 0,
  UNIQUE KEY uk_game_match_player_seat (match_id, seat),
  KEY ix_game_match_player_user (user_id, match_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE game_season (
  season_no INT NOT NULL PRIMARY KEY,
  started_at_ms BIGINT NOT NULL,
  ends_at_ms BIGINT NOT NULL,
  status VARCHAR(12) NOT NULL DEFAULT 'ACTIVE',
  granted_at DATETIME DEFAULT NULL,
  reset_at DATETIME DEFAULT NULL,
  note VARCHAR(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- V002 的表一并建好：mapper 位置映射约定对 shot 表同样适用，测试环境保持全表在位。
CREATE TABLE game_shot (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  match_id VARCHAR(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  seq INT NOT NULL,
  by_user BIGINT DEFAULT NULL,
  target_user BIGINT DEFAULT NULL,
  row_no TINYINT NOT NULL,
  col_no TINYINT NOT NULL,
  result VARCHAR(8) NOT NULL,
  plane_id VARCHAR(24) DEFAULT NULL,
  at_ms BIGINT NOT NULL,
  UNIQUE KEY uk_game_shot_seq (match_id, seq),
  KEY ix_game_shot_user (by_user, match_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- V004 运营表 + 种子（测试钉种子数值：GameOpsCatalogTest）。列与 db/game/V004__operations.sql 逐字对齐。
CREATE TABLE game_rule_preset (
  id VARCHAR(12) NOT NULL PRIMARY KEY,
  label VARCHAR(32) NOT NULL,
  board_size SMALLINT NOT NULL,
  plane_count SMALLINT NOT NULL,
  turn_seconds SMALLINT NOT NULL,
  hint_allowed TINYINT NOT NULL DEFAULT 0,
  enabled TINYINT NOT NULL DEFAULT 1,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE game_venue (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  capacity TINYINT NOT NULL,
  preset VARCHAR(12) NOT NULL,
  ticket VARCHAR(12) NOT NULL,
  label VARCHAR(32) NOT NULL,
  fee INT NOT NULL DEFAULT 0,
  reward INT NOT NULL DEFAULT 0,
  enabled TINYINT NOT NULL DEFAULT 1,
  sort_order INT NOT NULL DEFAULT 0,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uk_game_venue (capacity, preset, ticket)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE game_checkin (
  user_id BIGINT NOT NULL,
  day_key VARCHAR(10) NOT NULL,
  streak INT NOT NULL,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, day_key)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE game_admin_log (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  who VARCHAR(64) NOT NULL,
  action VARCHAR(32) NOT NULL,
  payload VARCHAR(512) DEFAULT NULL,
  at_ms BIGINT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO game_rule_preset (id, label, board_size, plane_count, turn_seconds, hint_allowed) VALUES
  ('beginner',  '新手',  8, 1, 30, 1),
  ('standard',  '标准', 10, 1, 20, 1),
  ('advanced',  '进阶', 12, 2, 20, 0),
  ('expert',    '专家', 14, 3, 15, 0);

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

-- ---- V005 闯关（与 db/game/V005__campaign.sql 等价） ----
CREATE TABLE game_campaign_level (
  seq INT NOT NULL PRIMARY KEY,
  chapter INT NOT NULL,
  label VARCHAR(32) NOT NULL,
  board_size SMALLINT NOT NULL,
  plane_count SMALLINT NOT NULL,
  turn_seconds SMALLINT NOT NULL,
  hint_allowed TINYINT NOT NULL DEFAULT 0,
  bot_tier VARCHAR(8) NOT NULL,
  reward_coins INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE game_campaign_progress (
  user_id BIGINT NOT NULL,
  level_seq INT NOT NULL,
  won TINYINT NOT NULL DEFAULT 0,
  best_moves INT DEFAULT NULL,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, level_seq)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO game_campaign_level (seq, chapter, label, board_size, plane_count, turn_seconds, hint_allowed, bot_tier, reward_coins) VALUES
  ( 1, 1, '第 1 关',  8, 1, 30, 1, 'easy',   30),
  ( 2, 1, '第 2 关',  8, 1, 30, 1, 'easy',   40),
  ( 3, 1, '第 3 关',  8, 1, 30, 1, 'easy',   50),
  ( 4, 1, '第 4 关',  8, 1, 30, 1, 'easy',   60),
  ( 5, 1, '第 5 关',  8, 1, 30, 1, 'easy',   70),
  ( 6, 2, '第 6 关', 10, 1, 20, 1, 'normal',  80),
  ( 7, 2, '第 7 关', 10, 1, 20, 1, 'normal',  90),
  ( 8, 2, '第 8 关', 10, 1, 20, 1, 'normal', 100),
  ( 9, 2, '第 9 关', 10, 1, 20, 1, 'normal', 110),
  (10, 2, '第 10 关', 10, 1, 20, 1, 'normal', 120),
  (11, 3, '第 11 关', 12, 2, 20, 0, 'normal', 130),
  (12, 3, '第 12 关', 12, 2, 20, 0, 'normal', 140),
  (13, 3, '第 13 关', 12, 2, 20, 0, 'hard',   150),
  (14, 3, '第 14 关', 12, 2, 20, 0, 'hard',   160),
  (15, 3, '第 15 关', 12, 2, 20, 0, 'hard',   170),
  (16, 4, '第 16 关', 14, 3, 15, 0, 'hard',   180),
  (17, 4, '第 17 关', 14, 3, 15, 0, 'hard',   190),
  (18, 4, '第 18 关', 14, 3, 15, 0, 'hard',   200),
  (19, 4, '第 19 关', 14, 3, 15, 0, 'hard',   210),
  (20, 4, '第 20 关', 14, 3, 15, 0, 'hard',   220);
