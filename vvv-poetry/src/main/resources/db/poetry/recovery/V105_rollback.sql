-- V105 精确回滚：只删 V105 插入的行（id 全枚举）。**恰删 source-ws-t300-048 一枚**——本迁移补立
-- 唯一新建；quantangshi-784/tongjian-events/dushi-xiangzhu-03 系 V018/V015/V089 所立——绝不删；
-- work-t300-048 本体与其 text_line 4 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-048-scene', 'claim-bg-048-city', 'claim-bg-048-world', 'claim-bg-048-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-048-scene', 'claim-bg-048-city', 'claim-bg-048-world', 'claim-bg-048-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-048-scene', 'bg-048-city', 'bg-048-world', 'bg-048-person');
DELETE FROM poetry_background WHERE id IN ('bg-048-scene', 'bg-048-city', 'bg-048-world', 'bg-048-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-048-scene', 'claim-bg-048-city', 'claim-bg-048-world', 'claim-bg-048-person');
DELETE FROM poetry_content WHERE id IN ('bg-048-scene', 'bg-048-city', 'bg-048-world', 'bg-048-person');
DELETE FROM poetry_source WHERE id = 'source-ws-t300-048';
DELETE FROM poetry_schema_version WHERE version_no = 105;
COMMIT;
