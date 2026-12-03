-- V110 精确回滚：只删 V110 插入的行（id 全枚举）。**零 source 删除**——本迁移零枚新建（第十二例）；
-- ws-t300-157/jts-wenyuan/xts-wenyi/tongjian-events 系 V018/V016/V015 所立——绝不删；
-- work-t300-157 本体及其 text_line 都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-157-scene', 'claim-bg-157-city', 'claim-bg-157-world', 'claim-bg-157-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-157-scene', 'claim-bg-157-city', 'claim-bg-157-world', 'claim-bg-157-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-157-scene', 'bg-157-city', 'bg-157-world', 'bg-157-person');
DELETE FROM poetry_background WHERE id IN ('bg-157-scene', 'bg-157-city', 'bg-157-world', 'bg-157-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-157-scene', 'claim-bg-157-city', 'claim-bg-157-world', 'claim-bg-157-person');
DELETE FROM poetry_content WHERE id IN ('bg-157-scene', 'bg-157-city', 'bg-157-world', 'bg-157-person');
DELETE FROM poetry_schema_version WHERE version_no = 110;
COMMIT;
