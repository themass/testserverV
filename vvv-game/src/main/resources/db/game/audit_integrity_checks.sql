-- ============================================================================
-- audit_integrity_checks.sql —— game_* 一致性核查清单（全部只读 SELECT，不写任何数据）
--
-- 怎么跑（手工）：
--   mysql -h <库主机> -P <端口> -u <账号> -p <库名> < audit_integrity_checks.sql
--   或用任意只读客户端整段粘贴执行。每一条都应返回 0 行（或差值 0）。
--   任何一条返回非 0，先别改数据：按 docs/game/data-model.md 的幂等约定回放结算
--   （finished=0 的行可安全重放），确认根因后再动，改数前后各留一份备份。
--
-- 约定（见 data-model.md）：coin_balance == SUM(ledger.delta)；
-- finished=1 必须已写 ended_at_ms；finished=0 超过 24h = 结算卡住需要回放。
-- ============================================================================

-- (a) 钱包余额 != 流水求和：应返回 0 行。
--     注意：余额与流水在两条语句里写，读到两者之间的瞬时窗口属正常，
--     复查同一 user_id 两次仍不一致才是真差异。
SELECT w.user_id,
       w.coin_balance,
       COALESCE(SUM(l.delta), 0) AS ledger_sum,
       w.coin_balance - COALESCE(SUM(l.delta), 0) AS diff
  FROM game_wallet w
  LEFT JOIN game_coin_ledger l ON l.user_id = w.user_id
 GROUP BY w.user_id, w.coin_balance
HAVING diff <> 0;

-- (a2) 有流水但没有钱包行：应返回 0 行（钱包缺失意味着后续所有 CAS 更新全部失效）。
SELECT DISTINCT l.user_id
  FROM game_coin_ledger l
  LEFT JOIN game_wallet w ON w.user_id = l.user_id
 WHERE w.user_id IS NULL;

-- (b) 已宣告完成（finished=1）却没写 ended_at_ms：应返回 0 行。
SELECT match_id, season_no, mode, started_at_ms, close_reason
  FROM game_match
 WHERE finished = 1
   AND ended_at_ms IS NULL;

-- (c) finished=0 且开局超过 24 小时：结算卡住的局，可按 finished=0 CAS 安全重放；
--     应返回 0 行。非 0 时把 match_id 交给回放任务，而不是手工 UPDATE。
SELECT match_id, season_no, mode, started_at_ms, human_count
  FROM game_match
 WHERE finished = 0
   AND started_at_ms < (UNIX_TIMESTAMP() - 24 * 3600) * 1000;

-- (d) 已结束的局，座位行数 != capacity：应返回 0 行。
--     缺座 = 结算只结了一部分人（发币/星/MMR 半途中断），按 finished=0 回放前先人工核对。
SELECT m.match_id, m.capacity, COUNT(p.id) AS seat_rows
  FROM game_match m
  LEFT JOIN game_match_player p ON p.match_id = m.match_id
 WHERE m.finished = 1
 GROUP BY m.match_id, m.capacity
HAVING seat_rows <> m.capacity;

-- (e) 参考项（非告警）：progress.season_no 落后于当前 ACTIVE 赛季的行数。
--     赛季翻页是分批跑的（staleUserIds 扫描 + 逐行 seasonCross，跑批期间非 0 属正常；
--     重置完成后仍非 0 才说明漏行。期望值：重置完成后 = 0。
SELECT COUNT(*) AS stale_progress_rows
  FROM game_progress g
 CROSS JOIN (SELECT MAX(season_no) AS cur FROM game_season WHERE status = 'ACTIVE') s
 WHERE g.season_no <> s.cur;

-- (f) 闯关桶口径（R5，V005）：mode='campaign' 的局必须是 preset='campaign'、免费票、
--     2 座 1 人。Hub 写歪（漏了 campaign 分支/参数不对）在这里现形；应返回 0 行。
SELECT match_id, mode, preset, ticket, capacity, human_count
  FROM game_match
 WHERE mode = 'campaign'
   AND (preset <> 'campaign' OR ticket <> 'free' OR capacity <> 2 OR human_count <> 1);

-- (g) 闯关发币对账（按用户）：campaign:{uid}:{seq} 流水条数 != 进度表 won=1 行数。
--     发币与进度同事务、双幂等（ledger uk + LEAST），长期不等 = 半途账；应返回 0 行。
--     seq 封闭 1..20，发币天然有界（20 笔/人上限），不是可刷产出。
SELECT w.user_id,
       COALESCE(c.n_campaign, 0) AS campaign_grants,
       COALESCE(p.n_won, 0)      AS won_levels
  FROM game_wallet w
  LEFT JOIN (SELECT user_id, COUNT(*) AS n_campaign
               FROM game_coin_ledger WHERE entry_key LIKE 'campaign:%' GROUP BY user_id) c
    ON c.user_id = w.user_id
  LEFT JOIN (SELECT user_id, COUNT(*) AS n_won
               FROM game_campaign_progress WHERE won = 1 GROUP BY user_id) p
    ON p.user_id = w.user_id
 GROUP BY w.user_id, c.n_campaign, p.n_won
HAVING campaign_grants <> won_levels;
