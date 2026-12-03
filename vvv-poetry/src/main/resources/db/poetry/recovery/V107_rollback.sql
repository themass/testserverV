-- V107 精确回滚：只删 V107 插入的行（id 全枚举）。**零 source 删除**——本迁移零枚新建（第十例）；
-- ws-t300-047/quantangshi-301/tongjian-events 系 V018/V015 所立——绝不删；
-- work-t300-047 与 work-t300-009 本体及其 text_line 都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-047-scene', 'claim-bg-047-city', 'claim-bg-047-world', 'claim-bg-047-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-047-scene', 'claim-bg-047-city', 'claim-bg-047-world', 'claim-bg-047-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-047-scene', 'bg-047-city', 'bg-047-world', 'bg-047-person');
DELETE FROM poetry_background WHERE id IN ('bg-047-scene', 'bg-047-city', 'bg-047-world', 'bg-047-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-047-scene', 'claim-bg-047-city', 'claim-bg-047-world', 'claim-bg-047-person');
DELETE FROM poetry_content WHERE id IN ('bg-047-scene', 'bg-047-city', 'bg-047-world', 'bg-047-person');
DELETE FROM poetry_schema_version WHERE version_no = 107;
COMMIT;
