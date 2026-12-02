-- V078 精确回滚：只删 V078 插入的行（id 全枚举）。**source 只删一行**——
-- source-quantangshi-151 是本迁移新建的卷页源（恰一枚，审计断言），按 id 删除；
-- source-ws-t300-358 与 source-quantangshi-18 都是 V018 所立（本迁移复用——卷页源复用首枚），绝不删；
-- work-t300-358 本体与其 text_line 8 行都是 V018 的行，绝不删；
-- source-xintangshu-wenyi / source-zizhi-tongjian-events 为他迁移所立，零删除。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-358-scene', 'claim-bg-358-city', 'claim-bg-358-world', 'claim-bg-358-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-358-scene', 'claim-bg-358-city', 'claim-bg-358-world', 'claim-bg-358-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-358-scene', 'bg-358-city', 'bg-358-world', 'bg-358-person');
DELETE FROM poetry_background WHERE id IN ('bg-358-scene', 'bg-358-city', 'bg-358-world', 'bg-358-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-358-scene', 'claim-bg-358-city', 'claim-bg-358-world', 'claim-bg-358-person');
DELETE FROM poetry_content WHERE id IN ('bg-358-scene', 'bg-358-city', 'bg-358-world', 'bg-358-person');
DELETE FROM poetry_source WHERE id = 'source-quantangshi-151';
DELETE FROM poetry_schema_version WHERE version_no = 78;
COMMIT;
