-- V118 精确回滚：只删 V118 插入的行（id 全枚举）。**恰删一枚 source（quantangshi-237——
-- 本迁移补立之骨架卷页）**；ws-t300-274/jiutangshu-wenyuan/xintangshu-wenyi 系 V018/V016 所立、
-- quantangshi-239 系 V117 所立（复用零新建——绝不删）；work-t300-274 本体及其 text_line 是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-274-scene', 'claim-bg-274-city', 'claim-bg-274-world', 'claim-bg-274-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-274-scene', 'claim-bg-274-city', 'claim-bg-274-world', 'claim-bg-274-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-274-scene', 'bg-274-city', 'bg-274-world', 'bg-274-person');
DELETE FROM poetry_background WHERE id IN ('bg-274-scene', 'bg-274-city', 'bg-274-world', 'bg-274-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-274-scene', 'claim-bg-274-city', 'claim-bg-274-world', 'claim-bg-274-person');
DELETE FROM poetry_content WHERE id IN ('bg-274-scene', 'bg-274-city', 'bg-274-world', 'bg-274-person');
DELETE FROM poetry_source WHERE id = 'source-quantangshi-237';
DELETE FROM poetry_schema_version WHERE version_no = 118;
COMMIT;
