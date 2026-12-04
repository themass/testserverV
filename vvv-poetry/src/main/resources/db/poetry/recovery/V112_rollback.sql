-- V112 精确回滚：只删 V112 插入的行（id 全枚举）。**恰删两枚 source（quantangshi-193/186——
-- 本迁移补立之卷页源，多源补立第三例）**；ws-t300-292/tongjian-events 系 V018/V015 所立——绝不删；
-- work-t300-292 本体及其 text_line 都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-292-scene', 'claim-bg-292-city', 'claim-bg-292-world', 'claim-bg-292-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-292-scene', 'claim-bg-292-city', 'claim-bg-292-world', 'claim-bg-292-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-292-scene', 'bg-292-city', 'bg-292-world', 'bg-292-person');
DELETE FROM poetry_background WHERE id IN ('bg-292-scene', 'bg-292-city', 'bg-292-world', 'bg-292-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-292-scene', 'claim-bg-292-city', 'claim-bg-292-world', 'claim-bg-292-person');
DELETE FROM poetry_content WHERE id IN ('bg-292-scene', 'bg-292-city', 'bg-292-world', 'bg-292-person');
DELETE FROM poetry_source WHERE id = 'source-quantangshi-193';
DELETE FROM poetry_source WHERE id = 'source-quantangshi-186';
DELETE FROM poetry_schema_version WHERE version_no = 112;
COMMIT;
