-- V082 精确回滚：只删 V082 插入的行（id 全枚举）。**source 只删一行**——
-- source-ws-t300-215 是本迁移新建的选本页源（恰一枚，审计断言），按 id 删除；
-- source-quantangshi-227 是 V018 所立/V052 复用的卷页源（本迁移复用），绝不删；
-- source-zizhi-tongjian-events / source-jiutangshu-dufu / source-xintangshu-wenyi
-- 为他迁移所立，零删除；
-- work-t300-215 本体与其 text_line 8 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-215-scene', 'claim-bg-215-city', 'claim-bg-215-world', 'claim-bg-215-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-215-scene', 'claim-bg-215-city', 'claim-bg-215-world', 'claim-bg-215-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-215-scene', 'bg-215-city', 'bg-215-world', 'bg-215-person');
DELETE FROM poetry_background WHERE id IN ('bg-215-scene', 'bg-215-city', 'bg-215-world', 'bg-215-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-215-scene', 'claim-bg-215-city', 'claim-bg-215-world', 'claim-bg-215-person');
DELETE FROM poetry_content WHERE id IN ('bg-215-scene', 'bg-215-city', 'bg-215-world', 'bg-215-person');
DELETE FROM poetry_source WHERE id = 'source-ws-t300-215';
DELETE FROM poetry_schema_version WHERE version_no = 82;
COMMIT;
