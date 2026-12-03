-- V081 精确回滚：只删 V081 插入的行（id 全枚举）。**source 只删一行**——
-- source-ws-t300-214 是本迁移新建的选本页源（恰一枚，审计断言），按 id 删除；
-- source-quantangshi-226 是 V018 所立的卷页源（本迁移复用），绝不删；
-- source-zizhi-tongjian-events / source-jiutangshu-dufu / source-xintangshu-wenyi /
-- source-dushi-xiangzhu-05 为他迁移所立，零删除；
-- work-t300-214 本体与其 text_line 8 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-214-scene', 'claim-bg-214-city', 'claim-bg-214-world', 'claim-bg-214-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-214-scene', 'claim-bg-214-city', 'claim-bg-214-world', 'claim-bg-214-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-214-scene', 'bg-214-city', 'bg-214-world', 'bg-214-person');
DELETE FROM poetry_background WHERE id IN ('bg-214-scene', 'bg-214-city', 'bg-214-world', 'bg-214-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-214-scene', 'claim-bg-214-city', 'claim-bg-214-world', 'claim-bg-214-person');
DELETE FROM poetry_content WHERE id IN ('bg-214-scene', 'bg-214-city', 'bg-214-world', 'bg-214-person');
DELETE FROM poetry_source WHERE id = 'source-ws-t300-214';
DELETE FROM poetry_schema_version WHERE version_no = 81;
COMMIT;
