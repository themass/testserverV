-- V095 精确回滚：只删 V095 插入的行（id 全枚举）。source 恰删新建一枚——
-- source-ws-t300-074（本迁移所立，恰一枚，审计断言）；quantangshi-523 系 V018 所立、
-- zizhi-tongjian-events 系 V015 所立、xintangshu-wenyi 系 V016 所立——绝不删；
-- work-t300-074 本体与其 text_line 4 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-074-scene', 'claim-bg-074-city', 'claim-bg-074-world', 'claim-bg-074-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-074-scene', 'claim-bg-074-city', 'claim-bg-074-world', 'claim-bg-074-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-074-scene', 'bg-074-city', 'bg-074-world', 'bg-074-person');
DELETE FROM poetry_background WHERE id IN ('bg-074-scene', 'bg-074-city', 'bg-074-world', 'bg-074-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-074-scene', 'claim-bg-074-city', 'claim-bg-074-world', 'claim-bg-074-person');
DELETE FROM poetry_content WHERE id IN ('bg-074-scene', 'bg-074-city', 'bg-074-world', 'bg-074-person');
DELETE FROM poetry_source WHERE id = 'source-ws-t300-074';
DELETE FROM poetry_schema_version WHERE version_no = 95;
COMMIT;
