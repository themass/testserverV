-- V121: 最小结构补齐（可在旧库上直接执行；只加表/可空列/默认列，不改旧行为）。
-- 目标语法：MySQL 5.6+（实际部署已核为 8.0.46）；无外键，约束由 audit_integrity_checks.sql 的 C11 组承担。
-- DDL 在 MySQL 中非事务；逐条执行、遇错即停，不要用 `mysql --force`；执行前先备份。
--
-- 本文件只做「结构 + 一条 OPEN 争议组」：
--   1. poetry_dispute_group / poetry_dispute_member : 表达「两说并存、暂未裁决」（V017 缺的表）
--   2. poetry_claim_time                            : time.span 说法的时间区间结构化（回填在后续迁移）
--   3. poetry_alias                                 : 人物/地点等实体的别名、异名、古名
--   4. poetry_source_snapshot                       : 来源快照/存档定位（provenance）
--   5. poetry_work_variant                          : 选本异文/异读
--   6. poetry_citation.snapshot_id / evidence_kind、poetry_source.canonical_key（可空/默认值）
--   7. 《春望》757/758 一个 OPEN 争议组（成员 757=SUPPORT、758=ALTERNATIVE；展示采用仍由
--      poetry_claim_selection 决定，不在此处改写）
-- 新表全部使用 utf8mb4 / utf8mb4_bin（id 类）与显式索引；不建物理外键。
-- 注意：poetry_work_variant 的唯一键含 variant_text；MySQL 5.6 的 767 字节单列前缀限制下
-- 需要 innodb_large_prefix=ON（实际线上 8.0 默认满足）。若需回退到严格 5.6 老配置，改为
-- 仅保留普通索引并由 C11_variant_duplicate 审计兜底。

-- 1. 争议组
CREATE TABLE IF NOT EXISTS poetry_dispute_group (
  id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL PRIMARY KEY,
  subject_id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL,
  property_key VARCHAR(64) NOT NULL,
  topic VARCHAR(200) NOT NULL,
  state VARCHAR(16) NOT NULL DEFAULT 'OPEN',
  adopted_claim_id VARCHAR(64) COLLATE utf8mb4_bin NULL,
  note VARCHAR(500) NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uk_dispute_subject_prop_topic (subject_id, property_key, topic)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS poetry_dispute_member (
  dispute_group_id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL,
  claim_id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL,
  stance VARCHAR(16) NOT NULL DEFAULT 'SUPPORT',
  note VARCHAR(500) NULL,
  PRIMARY KEY (dispute_group_id, claim_id),
  KEY ix_poetry_dispute_member_claim (claim_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. 结构化时间（对应 poetry_claim.property_key='time.span'）
CREATE TABLE IF NOT EXISTS poetry_claim_time (
  claim_id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL PRIMARY KEY,
  start_year INT NOT NULL,
  end_year INT NOT NULL,
  time_precision VARCHAR(16) NOT NULL,
  approx_start TINYINT NOT NULL DEFAULT 0,
  approx_end TINYINT NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. 别名 / 异名 / 古名
CREATE TABLE IF NOT EXISTS poetry_alias (
  id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL PRIMARY KEY,
  entity_id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL,
  alias_text VARCHAR(200) NOT NULL,
  normalized_text VARCHAR(190) NOT NULL,
  alias_kind VARCHAR(24) NOT NULL,
  script VARCHAR(16) NOT NULL DEFAULT 'TRADITIONAL',
  lang VARCHAR(12) NOT NULL DEFAULT 'zh',
  is_primary TINYINT NOT NULL DEFAULT 0,
  claim_id VARCHAR(64) COLLATE utf8mb4_bin NULL,
  note VARCHAR(500) NULL,
  UNIQUE KEY uk_alias_entity_kind_norm (entity_id, alias_kind, normalized_text),
  KEY idx_alias_norm (normalized_text)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. 来源快照 / 存档定位
CREATE TABLE IF NOT EXISTS poetry_source_snapshot (
  id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL PRIMARY KEY,
  source_id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL,
  snapshot_kind VARCHAR(16) NOT NULL,
  url VARCHAR(1000) NULL,
  revid VARCHAR(64) NULL,
  sha256 CHAR(64) NOT NULL,
  fetched_at TIMESTAMP NOT NULL,
  fetched_by VARCHAR(100) NOT NULL,
  archive_locator VARCHAR(500) NULL,
  license_note VARCHAR(500) NULL,
  note VARCHAR(500) NULL,
  UNIQUE KEY uk_snapshot_source_hash (source_id, snapshot_kind, sha256),
  KEY idx_snapshot_source (source_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. 作品异文
CREATE TABLE IF NOT EXISTS poetry_work_variant (
  id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL PRIMARY KEY,
  work_id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL,
  base_version_id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL,
  line_seq INT NULL,
  variant_text VARCHAR(500) NOT NULL,
  variant_kind VARCHAR(24) NOT NULL,
  source_id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL,
  claim_id VARCHAR(64) COLLATE utf8mb4_bin NULL,
  note VARCHAR(500) NULL,
  UNIQUE KEY uk_variant_unique (work_id, base_version_id, line_seq, variant_text),
  KEY ix_poetry_work_variant_source (source_id),
  KEY ix_poetry_work_variant_base (base_version_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 6. 既有表加可空/默认列（旧行为不变）
ALTER TABLE poetry_citation ADD COLUMN snapshot_id VARCHAR(64) COLLATE utf8mb4_bin NULL;
ALTER TABLE poetry_citation ADD COLUMN evidence_kind VARCHAR(16) NOT NULL DEFAULT 'DIRECT';
ALTER TABLE poetry_source ADD COLUMN canonical_key VARCHAR(190) NULL;
CREATE UNIQUE INDEX uk_poetry_source_canonical ON poetry_source (canonical_key);

-- 7. 种子：春望 757/758 两说并存（幂等）。757 当前由 claim_selection 采用用于展示；
--    争议组本身保持 OPEN，adopted_claim_id 留空，等待产品/审核决定是否发布 758 说。
INSERT INTO poetry_dispute_group (id, subject_id, property_key, topic, state, adopted_claim_id, note)
SELECT 'dispute-chun-wang-time', 'work-chun-wang', 'time.span', '春望系年：至德二载（757）与至德元载（758）', 'OPEN', NULL,
       '两说并存；展示采用仍见 poetry_claim_selection（当前为 claim-chun-wang-time-757）。758 说为 DRAFT，待核。'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM poetry_dispute_group WHERE id = 'dispute-chun-wang-time');

INSERT INTO poetry_dispute_member (dispute_group_id, claim_id, stance, note)
SELECT 'dispute-chun-wang-time', 'claim-chun-wang-time-757', 'SUPPORT', '至德二载春困居长安说（当前展示采用）'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM poetry_dispute_member WHERE dispute_group_id = 'dispute-chun-wang-time' AND claim_id = 'claim-chun-wang-time-757');

INSERT INTO poetry_dispute_member (dispute_group_id, claim_id, stance, note)
SELECT 'dispute-chun-wang-time', 'claim-chun-wang-time-758', 'ALTERNATIVE', '至德元载说（另有年谱系于此年，待核）'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM poetry_dispute_member WHERE dispute_group_id = 'dispute-chun-wang-time' AND claim_id = 'claim-chun-wang-time-758');

INSERT INTO poetry_schema_version (version_no, description)
SELECT 121, '最小结构：dispute_group/member、claim_time、alias、source_snapshot、work_variant；citation 快照/证据类型列与 source canonical_key；春望系年 OPEN 争议组'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 121);
