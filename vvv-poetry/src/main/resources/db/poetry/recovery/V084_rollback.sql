-- V084 精确回滚：只删 V084 插入的行（id 全枚举）。source 恰删新建一枚——
-- source-ws-t300-210（本迁移所立，恰一枚，审计断言）；quantangshi-225 系 V018 所立
-- （V021/V080 复用）、tongjian/dushi-xiangzhu(-05) 各系他迁移所立——绝不删；
-- work-t300-210 本体与其 text_line 8 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-210-scene', 'claim-bg-210-city', 'claim-bg-210-world', 'claim-bg-210-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-210-scene', 'claim-bg-210-city', 'claim-bg-210-world', 'claim-bg-210-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-210-scene', 'bg-210-city', 'bg-210-world', 'bg-210-person');
DELETE FROM poetry_background WHERE id IN ('bg-210-scene', 'bg-210-city', 'bg-210-world', 'bg-210-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-210-scene', 'claim-bg-210-city', 'claim-bg-210-world', 'claim-bg-210-person');
DELETE FROM poetry_content WHERE id IN ('bg-210-scene', 'bg-210-city', 'bg-210-world', 'bg-210-person');
DELETE FROM poetry_source WHERE id = 'source-ws-t300-210';
DELETE FROM poetry_schema_version WHERE version_no = 84;
COMMIT;
