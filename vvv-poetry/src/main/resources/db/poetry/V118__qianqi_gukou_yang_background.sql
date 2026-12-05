-- V118：《谷口書齋寄楊補闕》(work-t300-274·錢起) 四层背景（阶段 D 第 99 首·零框页断言·回环第九例·谷口对影坐标判例）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V117 已执行
--       （work-t300-274 与其 text-work-t300-274-ws 八行（version_code=ws-raw——V018 立此诗走**页面路**：
--       页源 source-ws-t300-274 已 V018 立（复用——两面复用：POEM/↑锚）；
--       claim-t300-274-text 之 KNOWN 句读式「泉壑帶茅茨，……昨與故人期。」在册零重开不碰——
--       本迁移引零框原面不引句读式；
--       source-jiutangshu-wenyuan（V016 立——复用旧唐書卷190中 賀知章传封東嶽面）；
--       source-xintangshu-wenyi（V016 立——复用 xts-203 李端轶事 錢起曰面）；
--       **source-quantangshi-239（V117 立——补立源复用第四例：山中酬楊補闕見過 锚对）**；
--       person-tang-qian-qi（V018 立——PENDING 照登零重开）；
--       **楊補闕名面题锚 V018 已引在册零重开**（excerpt 域[V018]——名面网络对照不引旧引）；
--       **V117 附传面「===附 錢起===」已引在册零重开**（excerpt 域[V117]——互指不引）；
--       **本迁移补立一枚 source-quantangshi-237（第二十一例）**；
--       判例在册句（V018 诸句读式、V092 十才子面、V097/V111/V112/V113/V114/V115/V116/V117 校记诸面、
--       V101–V117 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v118.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/谷口書齋寄楊補闕.txt（<poem> 零框八行面+↑卷237 锚面+75% 质量标记面——两面对入引）
--   +全唐詩 vol237（题锚/收录锚对——回环另一头+139/140 近对称骨架+本体四针全零断言）
--   +全唐詩 vol239（山中酬楊補闕見過 锚对——复用 V117 立源——补立源复用第四例）
--   +旧唐書 jts-卷190中（賀知章传 封東嶽留從官於谷口面——复用 V016 文苑传源）
--   +新唐書 xts-卷203（李端轶事 錢起曰面——复用 V016 文艺传源——附传面 V117 已引零重开）
--   +选本 json（第 274 首）+V018 存储面重建（拆行==存储八行——零框直取断言）
--   +fetch.log（vol237 在册恰一行——链在凭证）
--   +负证（谷口書齋寄楊補闕 ws2/qts2/tj0/hist0·楊補闕 2/6/0/0·谷口 2/18/3/4·補闕 2/57/45/37·
--   薜帷/閑鷺/蘿逕 1/0/0/0·並留於谷口 全hist恰一·75% 标记页 162 页）
--   +既有迁移引文域逐句查重——在册零重开、复用源在册前提（含 V016 两传源+V117 立源 239）、新源 id 未立前提全部生成时断言。
--   **系年第九十三次判决**：本诗零窗口立年——旧史传面「是歳」回指属贺传之十三年，诗不借——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 6 组逐字引用（SCENE 零框八行面；CITY ↑锚面+卷237 锚对；
--   WORLD 旧唐書封東嶽面；PERSON 李端轶事面[复用 V016]+卷239 楊補闕锚对[复用 V117 立源]）
--   + 4 background_line（五律 **2/2/2/2**：scene→1,2 city→3,4 world→5,6 person→7,8，绑 text-work-t300-274-ws 的 8 行）
--   + **一枚新建 source**（quantangshi-237——第二十一例）+ 不碰 poetry_text_line。
-- 不做：**不坐实三杨补阙同人**（名面网络只对照）；**不把旧史谷口挪作诗题注脚**（词同地异）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下；
--   **不重开 V018 楊補闕名面/V117 附传面**（互指不引）；**不评 75% 标记之是非**（只登账）。
--
-- 诚实边界（这首的边界是「全页无一字异文，史书里的谷口是封禅留官之地，三个杨补阙不是一个人」）：
--   * **零框即证据**：无校记不等于无版本问题——只说明本页整理层未标；不下「此诗无异文」之断；
--   * **两极不猜因**：139/140 与 109/207 都是文库收录方式，只登账；
--   * **异域不挪**：泰山谷口不是山斋谷口——两词各归各地；
--   * **三而不合**：楊補闕三卷三诗快照无一字同人证——不合并；
--   * KNOWN 零如实记录（第七十四例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V117
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 117，不含 118
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-274-%';             -- 空
--   SELECT id FROM poetry_source WHERE id='source-quantangshi-237';     -- 空（本迁移补立）
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-274',
--     'source-jiutangshu-wenyuan','source-xintangshu-wenyi','source-quantangshi-239');  -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-274-ws';     -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-274-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-274';                                  -- 8（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-274-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-274-%';  -- 6
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-274'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-274';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-274-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V118_rollback.sql（按 id 全枚举删除；**恰删一枚 source（quantangshi-237——本迁移补立）**；
--   ws-t300-274/jiutangshu-wenyuan/xintangshu-wenyi 系 V018/V016/V016 所立、quantangshi-239 系 V117 所立——
--   绝不删；work-t300-274 本体及其 text_line 是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：一枚新建（quantangshi-237——第二十一例；旧史两传面复用 V016，vol239 复用 V117） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-quantangshi-237' AS id, '全唐詩·卷237（維基文庫卷页——快照内为 transclusion 骨架）' AS title, NULL AS author, '全唐詩卷二百三十七（维基文库卷页；快照 vol237.txt 4692 chars——139 个==[[标题锚+140 个{{: 收录锚（差 1 枚——近对称，与卷239 的 109/207 差 98 枚成同谱两极——只登账不猜因），诗文本体零枚——正文各在独立页上；钱起传在新唐書卷203 附传（见 source-xintangshu-wenyi——复用））' AS edition, 'https://zh.wikisource.org/wiki/全唐詩/卷237' AS url, '御定全唐詩为公有领域古籍；维基文库卷页为整理层（骨架），录入本本身可能需据扫描版校对，核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'POETRY_COLLECTION_VOL' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-274-scene' AS id, 'BACKGROUND' AS entity_type, '274-scene' AS slug, '眼前：全页无一处异文，只有质量标记' AS title, '四层处境背景（阶段 D 第 99 首·五律 **2/2/2/2**——n=8）；史实句均有逐字引证；**零校记框页断言**：本页框恰零枚+一作注恰零枚（拆行==存储八行逐字全同机器断言——无枝可择，与 V112–V117 择枝谱系成反面·V105 零标先例对照）+{{Textquality|75%}} 质量标记面（ws 快照 162 页——只登账）；薜帷/閑鷺/蘿逕 ws恰一余全零诗语零史面断言；**底本回环第九例**：页 ↑卷237 锚入引+fetch 在册恰一行（4692 chars）+139/140 骨架（差 1 枚近对称——与 V117 卷239 109/207 差 98 枚成同谱两极如实登账不猜因）+本体四针全零断言；**补立单源 source-quantangshi-237（第二十一例）**——回滚恰删一枚；**谷口地理词对影**：旧唐書賀知章传封東嶽「並留於谷口」面入引（复用 V016 文苑传源·全 hist 恰一）——旧史谷口是封禅留从官禁隔之地，与诗题山斋词同地异坐标对照不坐实；传面是歳回指属贺传不借给诗——系年第九十三次判决·零铸造不变量（谷口 2/18/3/4·補闕 2/57/45/37 满库登账）；**名面网络不坐实同人续枚**：楊補闕 ws2/qts6 三卷三诗（140/237/239）不坐实同人；vol239 锚对入引=**补立源复用第四例**（source-quantangshi-239 域[V117]——V113 186/V116 188·189 之后）；xts-203 李端轶事錢起曰面入引（复用 V016·全 hist 恰一——开口说话例；附传面 V117 已引互指零重开）；署名 PENDING 照登；正文第二引第六十六例零重开；KNOWN 零如实记录第七十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-274-city' AS id, 'BACKGROUND' AS entity_type, '274-city' AS slug, '这条链：底本已是第九张回环纸' AS title, '四层处境背景（阶段 D 第 99 首·五律 **2/2/2/2**——n=8）；史实句均有逐字引证；**零校记框页断言**：本页框恰零枚+一作注恰零枚（拆行==存储八行逐字全同机器断言——无枝可择，与 V112–V117 择枝谱系成反面·V105 零标先例对照）+{{Textquality|75%}} 质量标记面（ws 快照 162 页——只登账）；薜帷/閑鷺/蘿逕 ws恰一余全零诗语零史面断言；**底本回环第九例**：页 ↑卷237 锚入引+fetch 在册恰一行（4692 chars）+139/140 骨架（差 1 枚近对称——与 V117 卷239 109/207 差 98 枚成同谱两极如实登账不猜因）+本体四针全零断言；**补立单源 source-quantangshi-237（第二十一例）**——回滚恰删一枚；**谷口地理词对影**：旧唐書賀知章传封東嶽「並留於谷口」面入引（复用 V016 文苑传源·全 hist 恰一）——旧史谷口是封禅留从官禁隔之地，与诗题山斋词同地异坐标对照不坐实；传面是歳回指属贺传不借给诗——系年第九十三次判决·零铸造不变量（谷口 2/18/3/4·補闕 2/57/45/37 满库登账）；**名面网络不坐实同人续枚**：楊補闕 ws2/qts6 三卷三诗（140/237/239）不坐实同人；vol239 锚对入引=**补立源复用第四例**（source-quantangshi-239 域[V117]——V113 186/V116 188·189 之后）；xts-203 李端轶事錢起曰面入引（复用 V016·全 hist 恰一——开口说话例；附传面 V117 已引互指零重开）；署名 PENDING 照登；正文第二引第六十六例零重开；KNOWN 零如实记录第七十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-274-world' AS id, 'BACKGROUND' AS entity_type, '274-world' AS slug, '这朝代：史书里的谷口是封禅留官之地' AS title, '四层处境背景（阶段 D 第 99 首·五律 **2/2/2/2**——n=8）；史实句均有逐字引证；**零校记框页断言**：本页框恰零枚+一作注恰零枚（拆行==存储八行逐字全同机器断言——无枝可择，与 V112–V117 择枝谱系成反面·V105 零标先例对照）+{{Textquality|75%}} 质量标记面（ws 快照 162 页——只登账）；薜帷/閑鷺/蘿逕 ws恰一余全零诗语零史面断言；**底本回环第九例**：页 ↑卷237 锚入引+fetch 在册恰一行（4692 chars）+139/140 骨架（差 1 枚近对称——与 V117 卷239 109/207 差 98 枚成同谱两极如实登账不猜因）+本体四针全零断言；**补立单源 source-quantangshi-237（第二十一例）**——回滚恰删一枚；**谷口地理词对影**：旧唐書賀知章传封東嶽「並留於谷口」面入引（复用 V016 文苑传源·全 hist 恰一）——旧史谷口是封禅留从官禁隔之地，与诗题山斋词同地异坐标对照不坐实；传面是歳回指属贺传不借给诗——系年第九十三次判决·零铸造不变量（谷口 2/18/3/4·補闕 2/57/45/37 满库登账）；**名面网络不坐实同人续枚**：楊補闕 ws2/qts6 三卷三诗（140/237/239）不坐实同人；vol239 锚对入引=**补立源复用第四例**（source-quantangshi-239 域[V117]——V113 186/V116 188·189 之后）；xts-203 李端轶事錢起曰面入引（复用 V016·全 hist 恰一——开口说话例；附传面 V117 已引互指零重开）；署名 PENDING 照登；正文第二引第六十六例零重开；KNOWN 零如实记录第七十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-274-person' AS id, 'BACKGROUND' AS entity_type, '274-person' AS slug, '这些人：三个杨补阙，钱起在史书里开过口' AS title, '四层处境背景（阶段 D 第 99 首·五律 **2/2/2/2**——n=8）；史实句均有逐字引证；**零校记框页断言**：本页框恰零枚+一作注恰零枚（拆行==存储八行逐字全同机器断言——无枝可择，与 V112–V117 择枝谱系成反面·V105 零标先例对照）+{{Textquality|75%}} 质量标记面（ws 快照 162 页——只登账）；薜帷/閑鷺/蘿逕 ws恰一余全零诗语零史面断言；**底本回环第九例**：页 ↑卷237 锚入引+fetch 在册恰一行（4692 chars）+139/140 骨架（差 1 枚近对称——与 V117 卷239 109/207 差 98 枚成同谱两极如实登账不猜因）+本体四针全零断言；**补立单源 source-quantangshi-237（第二十一例）**——回滚恰删一枚；**谷口地理词对影**：旧唐書賀知章传封東嶽「並留於谷口」面入引（复用 V016 文苑传源·全 hist 恰一）——旧史谷口是封禅留从官禁隔之地，与诗题山斋词同地异坐标对照不坐实；传面是歳回指属贺传不借给诗——系年第九十三次判决·零铸造不变量（谷口 2/18/3/4·補闕 2/57/45/37 满库登账）；**名面网络不坐实同人续枚**：楊補闕 ws2/qts6 三卷三诗（140/237/239）不坐实同人；vol239 锚对入引=**补立源复用第四例**（source-quantangshi-239 域[V117]——V113 186/V116 188·189 之后）；xts-203 李端轶事錢起曰面入引（复用 V016·全 hist 恰一——开口说话例；附传面 V117 已引互指零重开）；署名 PENDING 照登；正文第二引第六十六例零重开；KNOWN 零如实记录第七十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-274-scene' AS id, 'bg-274-scene' AS subject_id, 'context' AS property_key, '零框直取：{{另|}} 框恰零枚+一作注恰零枚断言（拆行==存储八行逐字全同——无枝可择，与 V112–V117 择枝谱系成反面·V105 零标先例对照）；75% 质量标记页 ws 快照 162 页登账；薜帷/閑鷺/蘿逕 ws恰一余全零诗语断言；V018 句读式零重开——正文第二引第六十六例；五律 2/2/2/2' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-274-city' AS id, 'bg-274-city' AS subject_id, 'context' AS property_key, '底本回环第九例：页 ↑卷237 锚恰一入引+fetch 在册恰一行（4692 chars）+139/140 骨架（差 1 枚近对称——与 V117 卷239 109/207 差 98 枚成同谱两极如实登账）+本体四针全零断言（{{:指回选本页）；补立单源 source-quantangshi-237（第二十一例）——回滚恰删一枚其余零删除' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-274-world' AS id, 'bg-274-world' AS subject_id, 'context' AS property_key, '谷口对影坐标判例：旧唐書賀知章传 封東嶽留從官於谷口面入引（复用 V016 source-jiutangshu-wenyuan·是歳玄宗封東嶽/並留於谷口全 hist 恰一断言）；词同地异坐标对照不坐实；传面「是歳」回指属贺传不借给诗——系年第九十三次判决·零铸造不变量；谷口 2/18/3/4·補闕 2/57/45/37 满库登账' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-274-person' AS id, 'bg-274-person' AS subject_id, 'context' AS property_key, '名面网络不坐实同人续枚：楊補闕 ws2/qts6 三卷三诗（140/237/239）快照无一字坐实同人；vol239 锚对入引=补立源复用第四例（source-quantangshi-239 域[V117]——V113/V116 之后）；xts-203 李端轶事錢起曰素爲之請賦起姓面入引（复用 V016·全 hist 恰一——开口说话例）；附传面 V117 已引互指零重开；署名 PENDING 照登；KNOWN 零如实记录第七十四例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-274-scene' AS subject_id, 'context' AS property_key, 'claim-bg-274-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-274-city' AS subject_id, 'context' AS property_key, 'claim-bg-274-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-274-world' AS subject_id, 'context' AS property_key, 'claim-bg-274-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-274-person' AS subject_id, 'context' AS property_key, 'claim-bg-274-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-274-scene' AS id, 'work-t300-274' AS work_id, 'SCENE' AS layer, '**零校记框页断言**：本页 <poem> 全篇 {{另|}} 框**恰零枚**+一作注恰零枚断言——拆行==存储八行逐字全同（无枝可择——与 V112–V117 择枝谱系成反面，V105 零标先例对照）；页注带 {{Textquality|75%}} 质量标记面（ws 快照 162 页有此标记——文库整理层自评，只登账不评诗）；「薜帷/閑鷺/蘿逕」ws 恰一/余域全零断言——诗语零史面；V018 句读式在册零重开不碰——**正文第二引第六十六例**。五律形制 **2/2/2/2**' AS body_text, 'PRIMARY' AS audience, 'claim-bg-274-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-274-city' AS id, 'work-t300-274' AS work_id, 'CITY' AS layer, '**底本回环第九例**：页注自书 ↑[[全唐詩/卷237#谷口書齋寄楊補闕|全唐詩·卷237]] 恰一入引断言；卷237 在册（fetch 恰一行 4692 chars——链在且卷在）骨架 **139/140** 断言（差 1 枚近对称——与 V117 卷239 的 109/207 差 98 枚成**同谱两极**，两极都在谱系里如实登账不猜因）+本体四针（泉壑帶茅茨/竹憐新雨後/閑鷺棲常早/昨與故人期）全零断言：{{:谷口書齋寄楊補闕}} 指回的就是选本页指上去的那张纸（V109–V117 之后**第九张回环纸**——题锚+收录锚对入引）；**补立单源 source-quantangshi-237（第二十一例）**——回滚恰删这一枚，其余复用源零删除断言' AS body_text, 'JUNIOR' AS audience, 'claim-bg-274-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-274-world' AS id, 'work-t300-274' AS work_id, 'WORLD' AS layer, '**谷口地理词对影（坐标判例）**：詩题有「谷口」——旧唐書賀知章传「是歳，玄宗封東嶽，有詔應行從群臣，並留於谷口，上獨與宰臣及外壇行事官登於嶽上齋宮之所」入引断言（复用 V016 立的 source-jiutangshu-wenyuan·各面全 hist 恰一断言——旧史里「谷口」是**封禅时留从官的禁隔之地**）；诗里的谷口是山斋，史里的谷口是泰山下——**词同地异坐标对照不坐实**；传面自带「是歳」回指（贺传之十三年）——那是贺知章的年，不借给诗；「谷口」ws2/qts18/tj3/hist4、「補闕」ws2/qts57/tj45/hist37 断言（官称满库各归各人不挪）。系年第九十三次判决：本诗零窗口立年——纪传面系年属传主不借——**零铸造不变量**' AS body_text, 'SENIOR' AS audience, 'claim-bg-274-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-274-person' AS id, 'work-t300-274' AS work_id, 'PERSON' AS layer, '**名面网络不坐实同人（续枚）+钱起开口面**：「楊補闕」ws2/qts6 断言——三卷三诗名面网络（vol140 聽彈風入松闋贈楊補闕/vol237 谷口書齋寄楊補闕/vol239 山中酬楊補闕見過——同一称呼三处寄诗，快照无一字坐实同人，不挪）；vol239 锚对「==[[山中酬楊補闕見過]]==」入引断言——**补立源复用第四例**（source-quantangshi-239 系 V117 所立·域[V117]断言——V113 186/V116 188·189 之后）；xts-203 李端轶事「曖嘗進官，大集客，端賦詩最工，錢起曰：『素爲之，請賦起姓。』」入引断言（复用 V016 文艺传源·全 hist 恰一——钱起在史书里开口说话的一例；附传面 V117 已引零重开互指）；署名 person-tang-qian-qi V018 已立 PENDING 照登零重开断言。KNOWN 零如实记录第七十四例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-274-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 零框八行面；CITY ↑锚面+卷237 锚对；WORLD 旧唐書封東嶽面；PERSON 轶事面+卷239 锚对） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-274-scene' AS claim_id, 'source-ws-t300-274' AS source_id, '选本页 <poem> 八行零框面（{{另|}} 框恰零枚+一作注恰零枚断言——零框页断言硬卡；拆行==存储八行机器断言在生成段；75% 质量标记面 162 页登账；页源 V018 已立——复用零新建）' AS locator, '<poem>
泉壑帶茅茨，雲霞生薜帷。
竹憐新雨後，山愛夕陽時。
閑鷺棲常早，秋花落更遲。
家童掃蘿逕，昨與故人期。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-274-city' AS claim_id, 'source-ws-t300-274' AS source_id, '页注 ↑底本锚面（↑[[全唐詩/卷237#谷口書齋寄楊補闕|全唐詩·卷237]]——链在且卷在自证恰一；fetch 恰一行与 139/140 近对称骨架+本体零枚账在生成段——与 V117 卷239 109/207 成同谱两极）' AS locator, '↑ [[全唐詩/卷237#谷口書齋寄楊補闕|全唐詩·卷237]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-274-city' AS claim_id, 'source-quantangshi-237' AS source_id, '卷237 题锚+收录锚对（==[[谷口書齋寄楊補闕]]==+{{:谷口書齋寄楊補闕}}——回环另一头恰一；骨架 139/140差 1 枚断言在生成段；本源本迁移补立——第二十一例）' AS locator, '==[[谷口書齋寄楊補闕]]==
{{:谷口書齋寄楊補闕}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-274-world' AS claim_id, 'source-jiutangshu-wenyuan' AS source_id, '旧唐書卷190中 賀知章本传 封東嶽留從官面（「是歳，玄宗封東嶽」+「有詔應行從群臣，並留於谷口」+「上獨與宰臣及外壇行事官登於嶽上齋宮之所」——各全 hist 恰一断言；旧史谷口=封禅禁隔之地与诗题山斋坐标对照不坐实；传面是歳回指属贺传之十三年不借给诗；本源 V016 已立——复用零新建）' AS locator, '是歳，玄宗封東嶽，有詔應行從群臣，並留於谷口，上獨與宰臣及外壇行事官登於嶽上齋宮之所。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-274-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, 'xts-203 李端轶事 錢起曰面（「曖嘗進官，大集客，端賦詩最工，錢起曰：『素爲之，請賦起姓。』」——全 hist 恰一断言——钱起在史书里开口说话的一例；附传面「===附 錢起===」V117 已引零重开互指；本源 V016 已立——复用零新建）' AS locator, '曖嘗進官，大集客，端賦詩最工，錢起曰：「素爲之，請賦起姓。」端立獻一章，又工-{於}-前，客乃服，主賜帛百。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-274-person' AS claim_id, 'source-quantangshi-239' AS source_id, '卷239 山中酬楊補闕見過 锚对（==[[山中酬楊補闕見過]]==+{{:山中酬楊補闕見過}}——楊補闕名面网络三卷三诗对照面恰一；本源 **V117 所立**——补立源复用第四例断言（域[V117]在生成段））' AS locator, '==[[山中酬楊補闕見過]]==
{{:山中酬楊補闕見過}}' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（五律 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-274-scene' AS background_id, 'text-work-t300-274-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-274-scene' AS background_id, 'text-work-t300-274-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-274-city' AS background_id, 'text-work-t300-274-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-274-city' AS background_id, 'text-work-t300-274-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-274-world' AS background_id, 'text-work-t300-274-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-274-world' AS background_id, 'text-work-t300-274-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-274-person' AS background_id, 'text-work-t300-274-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-274-person' AS background_id, 'text-work-t300-274-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 118, 'The "Valley-Mouth Study: To Supplementary-Reviewer Yang" (work-t300-274, Qian Qi) background layers (stage-D poem 99; five-character regulated verse, bgline 2/2/2/2). Dating verdict ninety-third: zero windows — the dynastic-history face carries its own biographical year (that "this year" belongs to He Zhizhang''s biography, not to the poem) — zero minting. ZERO-FRAME PAGE: this page''s <poem> carries exactly zero collation frames and zero variant notes (asserted); splitting equals all eight stored lines byte for byte — nothing to choose, the mirror image of the V112-V117 branch-picking family, with V105''s zero-mark precedent for contrast; the page bears a 75% Textquality note (162 such pages in the snapshot — ledgered, not judged on the poem); 薜帷/閑鷺/蘿逕 exist only inside poetry. THE CIRCLE, NINTH TIME: the page points up to juan-237, present (one fetch line, 4692 chars), a 139/140 skeleton — off by one, near-symmetric, the opposite pole from V117''s juan-239 (109/207, off by 98): both poles ledgered, cause unguessed — with zero body tokens. One new source enthroned (twenty-first single-source instance); rollback deletes exactly it. GUKOU, SAME WORD ANOTHER PLACE: the title names a valley mouth; the Old Tang History''s He Zhizhang biography has the Emperor sealing Mount Tai and "leaving the attendant officers at the valley mouth" (reusing the V016 source; each face unique in all histories) — in the histories this valley mouth is a ritual exclusion line; coordinates side by side, never glued. NETWORK NOT PERSON: 楊補闕 2/6 — three poems in three juans (140/237/239) address "Reviewer Yang"; nothing in the snapshot pins them to one man. The juan-239 anchor pair is cited — the fourth reuse of a migration-enthroned source (quantangshi-239 was enthroned by V117). And Qian Qi speaks in the histories: at Guo Ai''s banquet, "Su made it; now compose on my surname," says Qi (xts-203, unique across all histories; the appended-biography face already quoted by V117, cross-pointed not reopened). Person node PENDING since V018. Body use-ceiling sixty-sixth. KNOWN zero honestly recorded (seventy-fourth instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 118);
COMMIT;
