-- V085 精确回滚：只删 V085 插入的行（id 全枚举）。source 恰删新建一枚——
-- source-ws-t300-248（本迁移所立，恰一枚，审计断言）；quantangshi-218 系 V018 所立、
-- tongjian/dushi-xiangzhu-05 各系他迁移所立——绝不删；
-- work-t300-248 本体与其 text_line 16 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-248-scene', 'claim-bg-248-city', 'claim-bg-248-world', 'claim-bg-248-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-248-scene', 'claim-bg-248-city', 'claim-bg-248-world', 'claim-bg-248-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-248-scene', 'bg-248-city', 'bg-248-world', 'bg-248-person');
DELETE FROM poetry_background WHERE id IN ('bg-248-scene', 'bg-248-city', 'bg-248-world', 'bg-248-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-248-scene', 'claim-bg-248-city', 'claim-bg-248-world', 'claim-bg-248-person');
DELETE FROM poetry_content WHERE id IN ('bg-248-scene', 'bg-248-city', 'bg-248-world', 'bg-248-person');
DELETE FROM poetry_source WHERE id = 'source-ws-t300-248';
DELETE FROM poetry_schema_version WHERE version_no = 85;
COMMIT;
