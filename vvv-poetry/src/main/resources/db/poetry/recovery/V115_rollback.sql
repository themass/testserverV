-- V115 精确回滚：只删 V115 插入的行（id 全枚举）。**恰删一枚 source（quantangshi-188——
-- 本迁移补立之骨架卷页）**；ws-t300-285/tongjian-events 系 V018/V015 所立——绝不删；
-- work-t300-285 本体及其 text_line 是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-285-scene', 'claim-bg-285-city', 'claim-bg-285-world', 'claim-bg-285-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-285-scene', 'claim-bg-285-city', 'claim-bg-285-world', 'claim-bg-285-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-285-scene', 'bg-285-city', 'bg-285-world', 'bg-285-person');
DELETE FROM poetry_background WHERE id IN ('bg-285-scene', 'bg-285-city', 'bg-285-world', 'bg-285-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-285-scene', 'claim-bg-285-city', 'claim-bg-285-world', 'claim-bg-285-person');
DELETE FROM poetry_content WHERE id IN ('bg-285-scene', 'bg-285-city', 'bg-285-world', 'bg-285-person');
DELETE FROM poetry_source WHERE id = 'source-quantangshi-188';
DELETE FROM poetry_schema_version WHERE version_no = 115;
COMMIT;
