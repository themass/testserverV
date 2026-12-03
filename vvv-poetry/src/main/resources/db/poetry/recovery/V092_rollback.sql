-- V092 精确回滚：只删 V092 插入的行（id 全枚举）。**零 source 删除**——本迁移恰零枚
-- 新建（V083 同型第四枚）；ws-t300-283 系 V018 所立、zizhi-tongjian-events 系 V015
-- 所立、xintangshu-wenyi 系 V016 所立——绝不删；work-t300-283 本体与其 text_line 4 行
-- 都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-283-scene', 'claim-bg-283-city', 'claim-bg-283-world', 'claim-bg-283-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-283-scene', 'claim-bg-283-city', 'claim-bg-283-world', 'claim-bg-283-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-283-scene', 'bg-283-city', 'bg-283-world', 'bg-283-person');
DELETE FROM poetry_background WHERE id IN ('bg-283-scene', 'bg-283-city', 'bg-283-world', 'bg-283-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-283-scene', 'claim-bg-283-city', 'claim-bg-283-world', 'claim-bg-283-person');
DELETE FROM poetry_content WHERE id IN ('bg-283-scene', 'bg-283-city', 'bg-283-world', 'bg-283-person');
DELETE FROM poetry_schema_version WHERE version_no = 92;
COMMIT;
