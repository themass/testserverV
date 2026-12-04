-- V114 精确回滚：只删 V114 插入的行（id 全枚举）。**恰删两枚 source（quantangshi-190+189——
-- 本迁移补立之骨架卷页）**；ws-t300-289/tongjian-events 系 V018/V015 所立——绝不删；
-- work-t300-289 本体及其 text_line 是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-289-scene', 'claim-bg-289-city', 'claim-bg-289-world', 'claim-bg-289-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-289-scene', 'claim-bg-289-city', 'claim-bg-289-world', 'claim-bg-289-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-289-scene', 'bg-289-city', 'bg-289-world', 'bg-289-person');
DELETE FROM poetry_background WHERE id IN ('bg-289-scene', 'bg-289-city', 'bg-289-world', 'bg-289-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-289-scene', 'claim-bg-289-city', 'claim-bg-289-world', 'claim-bg-289-person');
DELETE FROM poetry_content WHERE id IN ('bg-289-scene', 'bg-289-city', 'bg-289-world', 'bg-289-person');
DELETE FROM poetry_source WHERE id = 'source-quantangshi-190';
DELETE FROM poetry_source WHERE id = 'source-quantangshi-189';
DELETE FROM poetry_schema_version WHERE version_no = 114;
COMMIT;
