-- V100 精确回滚：只删 V100 插入的行（id 全枚举）。**恰删 source-quantangshi-117 一枚**——
-- 本迁移唯一新建；ws-t300-053 系 V018 所立、jts-wenyuan/xintangshu-wenyi 系 V016 所立、
-- xiangzhu-03/-05 系 V089/V025 所立、tongjian-events 系 V015 所立——绝不删；
-- work-t300-053 本体与其 text_line 4 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-053-scene', 'claim-bg-053-city', 'claim-bg-053-world', 'claim-bg-053-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-053-scene', 'claim-bg-053-city', 'claim-bg-053-world', 'claim-bg-053-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-053-scene', 'bg-053-city', 'bg-053-world', 'bg-053-person');
DELETE FROM poetry_background WHERE id IN ('bg-053-scene', 'bg-053-city', 'bg-053-world', 'bg-053-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-053-scene', 'claim-bg-053-city', 'claim-bg-053-world', 'claim-bg-053-person');
DELETE FROM poetry_content WHERE id IN ('bg-053-scene', 'bg-053-city', 'bg-053-world', 'bg-053-person');
DELETE FROM poetry_source WHERE id = 'source-quantangshi-117';
DELETE FROM poetry_schema_version WHERE version_no = 100;
COMMIT;
