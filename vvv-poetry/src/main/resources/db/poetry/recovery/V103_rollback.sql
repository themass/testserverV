-- V103 精确回滚：只删 V103 插入的行（id 全枚举）。**恰删 source-ws-t300-036 一枚**——本迁移补立
-- 唯一新建；quantangshi-697 系 V018 所立、tongjian-events 系 V015 所立——绝不删；
-- work-t300-036 本体与其 text_line 4 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-036-scene', 'claim-bg-036-city', 'claim-bg-036-world', 'claim-bg-036-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-036-scene', 'claim-bg-036-city', 'claim-bg-036-world', 'claim-bg-036-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-036-scene', 'bg-036-city', 'bg-036-world', 'bg-036-person');
DELETE FROM poetry_background WHERE id IN ('bg-036-scene', 'bg-036-city', 'bg-036-world', 'bg-036-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-036-scene', 'claim-bg-036-city', 'claim-bg-036-world', 'claim-bg-036-person');
DELETE FROM poetry_content WHERE id IN ('bg-036-scene', 'bg-036-city', 'bg-036-world', 'bg-036-person');
DELETE FROM poetry_source WHERE id = 'source-ws-t300-036';
DELETE FROM poetry_schema_version WHERE version_no = 103;
COMMIT;
