-- V083 精确回滚：只删 V083 插入的行（id 全枚举）。**source 零删除**——
-- 本迁移零新建 source（恰零枚，审计断言）：ws-t300-216 系 V018 所立、
-- quantangshi-227 系 V018 所立（V052/V082 复用）、tongjian/jiutangshu/xintangshu/
-- dushi-xiangzhu(-05) 各系他迁移所立——七个用源全是既有行，绝不删；
-- work-t300-216 本体与其 text_line 8 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-216-scene', 'claim-bg-216-city', 'claim-bg-216-world', 'claim-bg-216-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-216-scene', 'claim-bg-216-city', 'claim-bg-216-world', 'claim-bg-216-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-216-scene', 'bg-216-city', 'bg-216-world', 'bg-216-person');
DELETE FROM poetry_background WHERE id IN ('bg-216-scene', 'bg-216-city', 'bg-216-world', 'bg-216-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-216-scene', 'claim-bg-216-city', 'claim-bg-216-world', 'claim-bg-216-person');
DELETE FROM poetry_content WHERE id IN ('bg-216-scene', 'bg-216-city', 'bg-216-world', 'bg-216-person');
DELETE FROM poetry_schema_version WHERE version_no = 83;
COMMIT;
