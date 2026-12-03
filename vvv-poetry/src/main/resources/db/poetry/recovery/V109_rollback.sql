-- V109 精确回滚：只删 V109 插入的行（id 全枚举）。**只删一枚 source**——source-quantangshi-115
-- 系本迁移补立（既往零域）；ws-t300-052/tongjian-events 系 V018/V015 所立——绝不删；
-- work-t300-052 本体及其 text_line 都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-052-scene', 'claim-bg-052-city', 'claim-bg-052-world', 'claim-bg-052-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-052-scene', 'claim-bg-052-city', 'claim-bg-052-world', 'claim-bg-052-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-052-scene', 'bg-052-city', 'bg-052-world', 'bg-052-person');
DELETE FROM poetry_background WHERE id IN ('bg-052-scene', 'bg-052-city', 'bg-052-world', 'bg-052-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-052-scene', 'claim-bg-052-city', 'claim-bg-052-world', 'claim-bg-052-person');
DELETE FROM poetry_content WHERE id IN ('bg-052-scene', 'bg-052-city', 'bg-052-world', 'bg-052-person');
DELETE FROM poetry_source WHERE id = 'source-quantangshi-115';
DELETE FROM poetry_schema_version WHERE version_no = 109;
COMMIT;
