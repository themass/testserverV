-- V090 精确回滚：只删 V090 插入的行（id 全枚举）。**零 source 删除**——本迁移恰零枚
-- 新建（V083 同型第二枚）；ws-t300-298 系 V018 所立、zizhi-tongjian-events 系 V015
-- 所立、dushi-xiangzhu-03 系 V089 所立——绝不删；work-t300-298 本体与其 text_line 8 行
-- 都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-298-scene', 'claim-bg-298-city', 'claim-bg-298-world', 'claim-bg-298-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-298-scene', 'claim-bg-298-city', 'claim-bg-298-world', 'claim-bg-298-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-298-scene', 'bg-298-city', 'bg-298-world', 'bg-298-person');
DELETE FROM poetry_background WHERE id IN ('bg-298-scene', 'bg-298-city', 'bg-298-world', 'bg-298-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-298-scene', 'claim-bg-298-city', 'claim-bg-298-world', 'claim-bg-298-person');
DELETE FROM poetry_content WHERE id IN ('bg-298-scene', 'bg-298-city', 'bg-298-world', 'bg-298-person');
DELETE FROM poetry_schema_version WHERE version_no = 90;
COMMIT;
