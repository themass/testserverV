-- V088 精确回滚：只删 V088 插入的行（id 全枚举）。source 恰删新建一枚——
-- source-ws-t300-198（本迁移所立，恰一枚，审计断言）；quantangshi-514 系 V018 所立
-- ——绝不删；work-t300-198 本体与其 text_line 4 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-198-scene', 'claim-bg-198-city', 'claim-bg-198-world', 'claim-bg-198-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-198-scene', 'claim-bg-198-city', 'claim-bg-198-world', 'claim-bg-198-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-198-scene', 'bg-198-city', 'bg-198-world', 'bg-198-person');
DELETE FROM poetry_background WHERE id IN ('bg-198-scene', 'bg-198-city', 'bg-198-world', 'bg-198-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-198-scene', 'claim-bg-198-city', 'claim-bg-198-world', 'claim-bg-198-person');
DELETE FROM poetry_content WHERE id IN ('bg-198-scene', 'bg-198-city', 'bg-198-world', 'bg-198-person');
DELETE FROM poetry_source WHERE id = 'source-ws-t300-198';
DELETE FROM poetry_schema_version WHERE version_no = 88;
COMMIT;
