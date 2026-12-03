-- V098 精确回滚：只删 V098 插入的行（id 全枚举）。**恰删 source-ws-t300-041 一枚**——
-- 本迁移唯一新建（V095 对偶面第二枚）；quantangshi-557 系 V018 所立、zizhi-tongjian-events
-- 系 V015 所立——绝不删；
-- work-t300-041 本体与其 text_line 4 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-041-scene', 'claim-bg-041-city', 'claim-bg-041-world', 'claim-bg-041-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-041-scene', 'claim-bg-041-city', 'claim-bg-041-world', 'claim-bg-041-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-041-scene', 'bg-041-city', 'bg-041-world', 'bg-041-person');
DELETE FROM poetry_background WHERE id IN ('bg-041-scene', 'bg-041-city', 'bg-041-world', 'bg-041-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-041-scene', 'claim-bg-041-city', 'claim-bg-041-world', 'claim-bg-041-person');
DELETE FROM poetry_content WHERE id IN ('bg-041-scene', 'bg-041-city', 'bg-041-world', 'bg-041-person');
DELETE FROM poetry_source WHERE id = 'source-ws-t300-041';
DELETE FROM poetry_schema_version WHERE version_no = 98;
COMMIT;
