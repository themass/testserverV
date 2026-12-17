-- V121 回滚。只写文件，由用户在已备份的库上手工执行；DDL 非事务，逐条执行、遇错即停。
-- 说明：V121 只新增表/列/索引与一条种子争议组；新表内业务数据会随 DROP 移除，执行前确认已备份。
-- 回滚前请先下线使用新表的代码版本并停掉带 C11 审计的发布路径。

DROP TABLE IF EXISTS poetry_dispute_member;
DROP TABLE IF EXISTS poetry_dispute_group;
DROP TABLE IF EXISTS poetry_claim_time;
DROP TABLE IF EXISTS poetry_alias;
DROP TABLE IF EXISTS poetry_source_snapshot;
DROP TABLE IF EXISTS poetry_work_variant;

DROP INDEX uk_poetry_source_canonical ON poetry_source;
ALTER TABLE poetry_source DROP COLUMN canonical_key;
ALTER TABLE poetry_citation DROP COLUMN evidence_kind;
ALTER TABLE poetry_citation DROP COLUMN snapshot_id;

DELETE FROM poetry_schema_version WHERE version_no = 121;
