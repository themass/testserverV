-- V102 精确回滚：只删 V102 插入的行（id 全枚举）。**恰删 source-quantangshi-018 一枚**——
-- 本迁移唯一新建；ws-t300-189 系 V018 所立、tongjian-events 系 V015 所立——绝不删；
-- work-t300-189 本体与其 text_line 8 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-189-scene', 'claim-bg-189-city', 'claim-bg-189-world', 'claim-bg-189-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-189-scene', 'claim-bg-189-city', 'claim-bg-189-world', 'claim-bg-189-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-189-scene', 'bg-189-city', 'bg-189-world', 'bg-189-person');
DELETE FROM poetry_background WHERE id IN ('bg-189-scene', 'bg-189-city', 'bg-189-world', 'bg-189-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-189-scene', 'claim-bg-189-city', 'claim-bg-189-world', 'claim-bg-189-person');
DELETE FROM poetry_content WHERE id IN ('bg-189-scene', 'bg-189-city', 'bg-189-world', 'bg-189-person');
DELETE FROM poetry_source WHERE id = 'source-quantangshi-018';
DELETE FROM poetry_schema_version WHERE version_no = 102;
COMMIT;
