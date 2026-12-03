-- V104 精确回滚：只删 V104 插入的行（id 全枚举）。**恰删 source-ws-t300-028 一枚**——本迁移补立
-- 唯一新建；quantangshi-540/tongjian-events/dushi-xiangzhu-05/xintangshu-wenyi 系 V018/V015/V025/
-- V016 所立——绝不删；work-t300-028 本体与其 text_line 4 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-028-scene', 'claim-bg-028-city', 'claim-bg-028-world', 'claim-bg-028-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-028-scene', 'claim-bg-028-city', 'claim-bg-028-world', 'claim-bg-028-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-028-scene', 'bg-028-city', 'bg-028-world', 'bg-028-person');
DELETE FROM poetry_background WHERE id IN ('bg-028-scene', 'bg-028-city', 'bg-028-world', 'bg-028-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-028-scene', 'claim-bg-028-city', 'claim-bg-028-world', 'claim-bg-028-person');
DELETE FROM poetry_content WHERE id IN ('bg-028-scene', 'bg-028-city', 'bg-028-world', 'bg-028-person');
DELETE FROM poetry_source WHERE id = 'source-ws-t300-028';
DELETE FROM poetry_schema_version WHERE version_no = 104;
COMMIT;
