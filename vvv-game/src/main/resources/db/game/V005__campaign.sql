-- V005__campaign.sql —— 闯关 PvE（运营层 spec §5.5，裁决 R5）
--
-- 纪律：只碰 game_* 前缀；只用 MySQL 5.6 子集（同 V001-V004 口径，真库 8.0.46 兼容）；逐条执行、禁 --force。
-- 语义：
--   * game_campaign_level 是种子目录（seq 封闭 1..20，admin 不编辑——R5：关卡参数即玩法内容）。
--     quad 沿四章递进（8/1/30/hint → 10/1/20/hint → 12/2/20/0 → 14/3/15/0），bot_tier
--     easy/normal/hard 分三段，reward_coins = 30 + 10*(seq-1)。
--   * game_campaign_progress (user_id, level_seq) 一行一关；won=1 才计解锁，best_moves
--     取历史最小发数（LEAST 重放安全）。发币幂等归 ledger uk（campaign:{uid}:{seq}），此表只记状态。
--   * R5 审计口径：campaign 局在 game_match 里 mode='campaign' preset='campaign'
--     ticket='free' capacity=2 human_count=1 —— 与匹配局天然分桶，audit 可查。
CREATE TABLE IF NOT EXISTS game_campaign_level (
  seq INT NOT NULL PRIMARY KEY,                         -- 1..20（封闭种子）
  chapter INT NOT NULL,                                 -- 1..4
  label VARCHAR(32) NOT NULL,
  board_size SMALLINT NOT NULL,
  plane_count SMALLINT NOT NULL,
  turn_seconds SMALLINT NOT NULL,
  hint_allowed TINYINT NOT NULL DEFAULT 0,
  bot_tier VARCHAR(8) NOT NULL,                         -- easy/normal/hard（Hub mapTier 映射预设难度）
  reward_coins INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS game_campaign_progress (
  user_id BIGINT NOT NULL,
  level_seq INT NOT NULL,
  won TINYINT NOT NULL DEFAULT 0,
  best_moves INT DEFAULT NULL,                          -- 历史最小发数；未赢 NULL
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, level_seq)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 种子 20 关（ch1-4 各 5 关；reward = 30+10*(seq-1)；tier 1-5 easy / 6-12 normal / 13-20 hard）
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

INSERT INTO game_schema_version (version_no, description)
  VALUES (5, 'campaign levels & progress');
