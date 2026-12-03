-- V099 精确回滚：只删 V099 插入的行（id 全枚举）。**恰删 source-ws-t300-079 +
-- source-xintangshu-166 两枚**——本迁移唯一新建（恰新建两枚判例）；525/523 系 V018 所立、
-- jts-wenyuan/xintangshu-wenyi 系 V016 所立、xiangzhu-03/-05 系 V089/V025 所立、
-- tongjian-events 系 V015 所立——绝不删；
-- work-t300-079 本体与其 text_line 4 行都是 V018 的行，绝不删。
START TRANSACTION;
DELETE FROM poetry_claim_selection WHERE claim_id IN ('claim-bg-079-scene', 'claim-bg-079-city', 'claim-bg-079-world', 'claim-bg-079-person');
DELETE FROM poetry_citation WHERE claim_id IN ('claim-bg-079-scene', 'claim-bg-079-city', 'claim-bg-079-world', 'claim-bg-079-person');
DELETE FROM poetry_background_line WHERE background_id IN ('bg-079-scene', 'bg-079-city', 'bg-079-world', 'bg-079-person');
DELETE FROM poetry_background WHERE id IN ('bg-079-scene', 'bg-079-city', 'bg-079-world', 'bg-079-person');
DELETE FROM poetry_claim WHERE id IN ('claim-bg-079-scene', 'claim-bg-079-city', 'claim-bg-079-world', 'claim-bg-079-person');
DELETE FROM poetry_content WHERE id IN ('bg-079-scene', 'bg-079-city', 'bg-079-world', 'bg-079-person');
DELETE FROM poetry_source WHERE id = 'source-ws-t300-079';
DELETE FROM poetry_source WHERE id = 'source-xintangshu-166';
DELETE FROM poetry_schema_version WHERE version_no = 99;
COMMIT;
