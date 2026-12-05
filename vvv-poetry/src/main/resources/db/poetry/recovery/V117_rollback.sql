-- V117 精确回滚：只删 V117 插入的行（id 全枚举）。**恰删一枚 source（quantangshi-239——
-- 本迁移补立之骨架卷页）**；ws-t300-276/tongjian-events/xintangshu-wenyi 系 V018/V015/V016
-- 所立——绝不删；work-t300-276 本体及其 text_line 是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-276-scene', 'claim-bg-276-city', 'claim-bg-276-world', 'claim-bg-276-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-276-scene', 'claim-bg-276-city', 'claim-bg-276-world', 'claim-bg-276-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-276-scene', 'bg-276-city', 'bg-276-world', 'bg-276-person');
DELETE FROM poetry_background WHERE id IN ('bg-276-scene', 'bg-276-city', 'bg-276-world', 'bg-276-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-276-scene', 'claim-bg-276-city', 'claim-bg-276-world', 'claim-bg-276-person');
DELETE FROM poetry_content WHERE id IN ('bg-276-scene', 'bg-276-city', 'bg-276-world', 'bg-276-person');
DELETE FROM poetry_source WHERE id = 'source-quantangshi-239';
DELETE FROM poetry_schema_version WHERE version_no = 117;
COMMIT;
