-- V086 精确回滚：只删 V086 插入的行（id 全枚举）。source 恰删新建一枚——
-- source-ws-t300-169（本迁移所立，恰一枚，审计断言）；quantangshi-18 系 V018 所立、
-- tongjian/xintangshu-wenyi 各系他迁移所立——绝不删；
-- work-t300-169 本体与其 text_line 4 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-169-scene', 'claim-bg-169-city', 'claim-bg-169-world', 'claim-bg-169-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-169-scene', 'claim-bg-169-city', 'claim-bg-169-world', 'claim-bg-169-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-169-scene', 'bg-169-city', 'bg-169-world', 'bg-169-person');
DELETE FROM poetry_background WHERE id IN ('bg-169-scene', 'bg-169-city', 'bg-169-world', 'bg-169-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-169-scene', 'claim-bg-169-city', 'claim-bg-169-world', 'claim-bg-169-person');
DELETE FROM poetry_content WHERE id IN ('bg-169-scene', 'bg-169-city', 'bg-169-world', 'bg-169-person');
DELETE FROM poetry_source WHERE id = 'source-ws-t300-169';
DELETE FROM poetry_schema_version WHERE version_no = 86;
COMMIT;
