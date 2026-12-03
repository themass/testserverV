-- V111 精确回滚：只删 V111 插入的行（id 全枚举）。**恰删一枚 source（source-quantangshi-147——
-- 本迁移补立之卷页源）**；ws-t300-097/tongjian-events 系 V018/V015 所立——绝不删；
-- work-t300-097 本体及其 text_line 都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-097-scene', 'claim-bg-097-city', 'claim-bg-097-world', 'claim-bg-097-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-097-scene', 'claim-bg-097-city', 'claim-bg-097-world', 'claim-bg-097-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-097-scene', 'bg-097-city', 'bg-097-world', 'bg-097-person');
DELETE FROM poetry_background WHERE id IN ('bg-097-scene', 'bg-097-city', 'bg-097-world', 'bg-097-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-097-scene', 'claim-bg-097-city', 'claim-bg-097-world', 'claim-bg-097-person');
DELETE FROM poetry_content WHERE id IN ('bg-097-scene', 'bg-097-city', 'bg-097-world', 'bg-097-person');
DELETE FROM poetry_source WHERE id = 'source-quantangshi-147';
DELETE FROM poetry_schema_version WHERE version_no = 111;
COMMIT;
