-- V106 精确回滚：只删 V106 插入的行（id 全枚举）。**零 source 删除**——本迁移零枚新建（第九例）；
-- ws-t300-045/tongjian-events/jutangshu-wenyuan/xintangshu-wenyi 系 V018/V015/V016 所立——绝不删；
-- work-t300-045 本体与其 text_line 8 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-045-scene', 'claim-bg-045-city', 'claim-bg-045-world', 'claim-bg-045-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-045-scene', 'claim-bg-045-city', 'claim-bg-045-world', 'claim-bg-045-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-045-scene', 'bg-045-city', 'bg-045-world', 'bg-045-person');
DELETE FROM poetry_background WHERE id IN ('bg-045-scene', 'bg-045-city', 'bg-045-world', 'bg-045-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-045-scene', 'claim-bg-045-city', 'claim-bg-045-world', 'claim-bg-045-person');
DELETE FROM poetry_content WHERE id IN ('bg-045-scene', 'bg-045-city', 'bg-045-world', 'bg-045-person');
DELETE FROM poetry_schema_version WHERE version_no = 106;
COMMIT;
