-- V101 精确回滚：只删 V101 插入的行（id 全枚举）。**恰删 source-ws-t300-037 一枚**——
-- 本迁移唯一新建；quantangshi-697 系 V018 所立、xiangzhu-05 系 V025 所立、
-- tongjian-events 系 V015 所立——绝不删；
-- work-t300-037 本体与其 text_line 4 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-037-scene', 'claim-bg-037-city', 'claim-bg-037-world', 'claim-bg-037-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-037-scene', 'claim-bg-037-city', 'claim-bg-037-world', 'claim-bg-037-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-037-scene', 'bg-037-city', 'bg-037-world', 'bg-037-person');
DELETE FROM poetry_background WHERE id IN ('bg-037-scene', 'bg-037-city', 'bg-037-world', 'bg-037-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-037-scene', 'claim-bg-037-city', 'claim-bg-037-world', 'claim-bg-037-person');
DELETE FROM poetry_content WHERE id IN ('bg-037-scene', 'bg-037-city', 'bg-037-world', 'bg-037-person');
DELETE FROM poetry_source WHERE id = 'source-ws-t300-037';
DELETE FROM poetry_schema_version WHERE version_no = 101;
COMMIT;
