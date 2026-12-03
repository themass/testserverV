-- V091 精确回滚：只删 V091 插入的行（id 全枚举）。**零 source 删除**——本迁移恰零枚
-- 新建（V083 同型第三枚）；ws-t300-300 系 V018 所立、zizhi-tongjian-events 系 V015
-- 所立、quantangshi-201 系 V025 所立、dushi-xiangzhu 系 V017 所立——绝不删；
-- work-t300-300 本体与其 text_line 4 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-300-scene', 'claim-bg-300-city', 'claim-bg-300-world', 'claim-bg-300-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-300-scene', 'claim-bg-300-city', 'claim-bg-300-world', 'claim-bg-300-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-300-scene', 'bg-300-city', 'bg-300-world', 'bg-300-person');
DELETE FROM poetry_background WHERE id IN ('bg-300-scene', 'bg-300-city', 'bg-300-world', 'bg-300-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-300-scene', 'claim-bg-300-city', 'claim-bg-300-world', 'claim-bg-300-person');
DELETE FROM poetry_content WHERE id IN ('bg-300-scene', 'bg-300-city', 'bg-300-world', 'bg-300-person');
DELETE FROM poetry_schema_version WHERE version_no = 91;
COMMIT;
