-- V113 精确回滚：只删 V113 插入的行（id 全枚举）。**恰删一枚 source（quantangshi-191——
-- 本迁移补立之骨架卷页）**；ws-t300-290/tongjian-events/quantangshi-186（V112 补立——本迁移复用）
-- 系 V018/V015/V112 所立——绝不删；work-t300-290 本体及其 text_line 是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-290-scene', 'claim-bg-290-city', 'claim-bg-290-world', 'claim-bg-290-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-290-scene', 'claim-bg-290-city', 'claim-bg-290-world', 'claim-bg-290-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-290-scene', 'bg-290-city', 'bg-290-world', 'bg-290-person');
DELETE FROM poetry_background WHERE id IN ('bg-290-scene', 'bg-290-city', 'bg-290-world', 'bg-290-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-290-scene', 'claim-bg-290-city', 'claim-bg-290-world', 'claim-bg-290-person');
DELETE FROM poetry_content WHERE id IN ('bg-290-scene', 'bg-290-city', 'bg-290-world', 'bg-290-person');
DELETE FROM poetry_source WHERE id = 'source-quantangshi-191';
DELETE FROM poetry_schema_version WHERE version_no = 113;
COMMIT;
