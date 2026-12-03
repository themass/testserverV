-- V087 精确回滚：只删 V087 插入的行（id 全枚举）。source 恰删新建一枚——
-- source-ws-t300-193（本迁移所立，恰一枚，审计断言）；quantangshi-511/523 各系 V018
-- 所立——绝不删；work-t300-193 本体与其 text_line 4 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-193-scene', 'claim-bg-193-city', 'claim-bg-193-world', 'claim-bg-193-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-193-scene', 'claim-bg-193-city', 'claim-bg-193-world', 'claim-bg-193-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-193-scene', 'bg-193-city', 'bg-193-world', 'bg-193-person');
DELETE FROM poetry_background WHERE id IN ('bg-193-scene', 'bg-193-city', 'bg-193-world', 'bg-193-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-193-scene', 'claim-bg-193-city', 'claim-bg-193-world', 'claim-bg-193-person');
DELETE FROM poetry_content WHERE id IN ('bg-193-scene', 'bg-193-city', 'bg-193-world', 'bg-193-person');
DELETE FROM poetry_source WHERE id = 'source-ws-t300-193';
DELETE FROM poetry_schema_version WHERE version_no = 87;
COMMIT;
