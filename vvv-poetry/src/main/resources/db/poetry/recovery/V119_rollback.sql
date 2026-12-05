-- V119 精确回滚：只删 V119 插入的行（id 全枚举）。**零 source DELETE——本迁移未立任何源
--（断链第一例：卷187 不在快照，无物可立无凭可立）**；ws-t300-334/tongjian-events 系 V018/V015
-- 所立——绝不删；work-t300-334 本体及其 text_line 是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-334-scene', 'claim-bg-334-city', 'claim-bg-334-world', 'claim-bg-334-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-334-scene', 'claim-bg-334-city', 'claim-bg-334-world', 'claim-bg-334-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-334-scene', 'bg-334-city', 'bg-334-world', 'bg-334-person');
DELETE FROM poetry_background WHERE id IN ('bg-334-scene', 'bg-334-city', 'bg-334-world', 'bg-334-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-334-scene', 'claim-bg-334-city', 'claim-bg-334-world', 'claim-bg-334-person');
DELETE FROM poetry_content WHERE id IN ('bg-334-scene', 'bg-334-city', 'bg-334-world', 'bg-334-person');
DELETE FROM poetry_schema_version WHERE version_no = 119;
COMMIT;
