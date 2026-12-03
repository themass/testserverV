-- V089 精确回滚：只删 V089 插入的行（id 全枚举）。source 恰删新建一枚——
-- source-dushi-xiangzhu-03（本迁移所立，恰一枚，审计断言）；ws-t300-296 系 V018 所立、
-- zizhi-tongjian-events 系 V015 所立——绝不删；work-t300-296 本体与其 text_line 18 行
-- 都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-296-scene', 'claim-bg-296-city', 'claim-bg-296-world', 'claim-bg-296-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-296-scene', 'claim-bg-296-city', 'claim-bg-296-world', 'claim-bg-296-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-296-scene', 'bg-296-city', 'bg-296-world', 'bg-296-person');
DELETE FROM poetry_background WHERE id IN ('bg-296-scene', 'bg-296-city', 'bg-296-world', 'bg-296-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-296-scene', 'claim-bg-296-city', 'claim-bg-296-world', 'claim-bg-296-person');
DELETE FROM poetry_content WHERE id IN ('bg-296-scene', 'bg-296-city', 'bg-296-world', 'bg-296-person');
DELETE FROM poetry_source WHERE id = 'source-dushi-xiangzhu-03';
DELETE FROM poetry_schema_version WHERE version_no = 89;
COMMIT;
