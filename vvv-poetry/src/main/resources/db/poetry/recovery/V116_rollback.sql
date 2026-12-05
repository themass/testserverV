-- V116 精确回滚：只删 V116 插入的行（id 全枚举）。**零删 source——本迁移零新建**；四复用源
-- ws-t300-284/tongjian-events/quantangshi-188（V115 立）/quantangshi-189（V114 立）——绝不删；
-- work-t300-284 本体及其 text_line 是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-284-scene', 'claim-bg-284-city', 'claim-bg-284-world', 'claim-bg-284-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-284-scene', 'claim-bg-284-city', 'claim-bg-284-world', 'claim-bg-284-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-284-scene', 'bg-284-city', 'bg-284-world', 'bg-284-person');
DELETE FROM poetry_background WHERE id IN ('bg-284-scene', 'bg-284-city', 'bg-284-world', 'bg-284-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-284-scene', 'claim-bg-284-city', 'claim-bg-284-world', 'claim-bg-284-person');
DELETE FROM poetry_content WHERE id IN ('bg-284-scene', 'bg-284-city', 'bg-284-world', 'bg-284-person');
DELETE FROM poetry_schema_version WHERE version_no = 116;
COMMIT;
