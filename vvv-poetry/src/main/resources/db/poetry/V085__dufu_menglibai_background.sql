-- V085：杜甫《夢李白二首 一》(work-t300-248) 四层背景（阶段 D 第 66 首·校记入面与一锚两首）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014、V015、V016、V017、V018、V020–V027、V032、V033、V035、V039、
--       V042、V047、V048、V049、V052、V053、V055–V084 已执行
--       （work-t300-248 与其 text-work-t300-248-ws 十六行（version_code=vol-raw——V018 立此诗正文
--       走卷页路：底本 全唐詩/卷218，锚点「==夢李白二首==」恰一且**一锚两首**——锚下十九行装其一
--       其二；存储十六行=选本 json 八联拆二=卷面八行拼合逐字全同（生成断言）；
--       claim-t300-248-text 之 KNOWN 句读式「死別已吞聲，……無使蛟龍得。」在册零重开不碰；
--       source-quantangshi-218（V018 立——本迁移再复用零新建）、
--       source-zizhi-tongjian-events（V014/V015 立）、source-dushi-xiangzhu-05（卷五——V025 立）
--       是既有行；**本迁移恰新建一枚 source：source-ws-t300-248**（《唐詩三百首》选本页源——
--       audit 断言本文件恰一枚 poetry_source INSERT、回滚恰删此一枚）；
--       person-tang-du-fu 挂 PENDING 署名；判例在册句（V018 句读式与锚点语、V016/V032 两史李白传
--       诸句「永王謀亂，兵敗，白坐長流夜郎。」等、V055–V077 他页 75% notes 串、V081/V082/V083/V084
--       三面账诸句——只对照不重开）。
--
-- 数据源（可复现）：emit_v085.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/夢李白__死別已吞聲_.txt（恰名页存在——双页之一；<poem> 八行对句连写+六处 {{另|}}
--   校记嵌行（恰六断言；拆记取正式=存储/json/卷面逐字断言；异文六式 118 卷全零断言）；header
--   title+section 两字段拆题；notes-75%+三百首整行 6 闭域含本页；类目唐詩+五言古詩（16 闭域
--   杜甫恰此双页）；{{唐朝作品}}/onlyinclude/裸 poem 闭域含本页；无壳断言）、全唐詩快照卷218
--   （锚恰一一锚两首结构断言+其一八行=选本 json 逐字断言+其二首句恰一在册对照）、选本 json
--   （第 248 首——题面「夢李白二首 一」全快照零面断言）、V018 存储面重建三面账断言、fetch.log
--   （「全唐詩/卷218 -> vol218.txt 8825 chars」在册凭证只断言不入引）、通鑑卷217/218/219/261
--   （六枚逐字入引+六窗口断言 天寶十四年/至德元年×3/至德二年/乾寧四年）+通鑑 75 卷负证（净句
--   六针全零；永王璘恰六恰四卷闭域；夜郎恰一恰 tj-216 陷阱只计数）+全唐詩负证（异文六式全零；
--   其一二首各恰一）+史部负证（注面三针各恰一恰在卷五；净句全零；两史在册句计数不变）+既有
--   迁移引文域逐句查重——在册零重开、新源未立/复用源在册前提全部生成时断言。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（(claim,source) 主键每对恰一行）+
--   4 background_line（五言古诗十六句 **4/4/4/4 顺次**：scene→1–4 city→5–8 world→9–12
--   person→13–16，绑 text-work-t300-248-ws 的 16 行）+ 恰新建 source 一枚（source-ws-t300-248）+
--   不碰 poetry_text_line。
-- 不做：**不新建除 ws-t300-248 外的任何 source**（audit 断言恰一枚、回滚恰删此一枚）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「校记写在行里，题面有三个，锚只管到组」）：
--   * **六处校记（{{另|}}）只登记不裁决**：正异两式并列于选本页一行内，拆记取正式恰=存储=卷面
--     （断言）；不排除编者另有所据本；异文六式只在选本页 markup 有面（118 卷全零断言）；
--   * **一锚两首只登不拆**：卷页组题与其一其二之分为两制体例——不以锚铸「一首」事实；
--   * V018 此首锚点语「==夢李白二首==」在册 [V018] 零重开——本迁移引其诗行不引锚本身；
--   * 本诗不考系年：通鑑四窗口只立该段纪年——**不主张本诗作于任何年**（零铸造不变量）；
--   * **乾寧四年王建奏引永王璘前例：史引史只登不连**——奏疏不涉李白，本诗不涉奏疏；
--   * 通鑑「夜郎」恰一处系衞包貶尉——同地名异人只计数不引；
--   * 兵祸与诗为对照判决非史实因果——诗不因通鑑作，通鑑不因此诗存此段；
--   * 注面诗话/顧宸语挂 general 条目名下只登不挪（V081 判例同型），不为本诗背书；
--   * 两史李白传诸句**全部在册**（V016/V032/V058）——本迁移零入引只对照；
--   * notes-75% 串他页在册（V055–V077）——本页整行是另一面，只登记；页名消歧/拆题/类目/导航
--     模板系整理者动作：非史料声明、不升格，V048 判例；
--   * 「通鉴无名/净句全零」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第四十一例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014–V018/V020–V027/V032/V033/V035/V039/V042/V047–V049/V052/V053/V055–V084
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 84，不含 85
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-248-%';             -- 空
--   SELECT id FROM poetry_source WHERE id = 'source-ws-t300-248';       -- 空（本迁移新建）
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-218',
--     'source-zizhi-tongjian-events','source-dushi-xiangzhu-05');       -- 恰三行（全既有）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-248-ws';  -- 恰 16
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-248-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-248';                                  -- 16（4/4/4/4）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-248-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id = 'source-ws-t300-248'; -- 1
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-248'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-248';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-248-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V085_rollback.sql（按 id 全枚举删除；source 恰删 source-ws-t300-248 一枚——
--   本迁移新建（恰一枚，审计断言）；quantangshi-218 系 V018 所立、tongjian/dushi-xiangzhu-05
--   各系他迁移所立——绝不删；work-t300-248 本体与其 text_line 16 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. 新建选本页源一枚（source-ws-t300-248——此诗选本页第一次立源） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-ws-t300-248' AS id, '维基文库《唐詩三百首》页面：夢李白二首·其一（页名首句消歧形）' AS title, NULL AS author, '维基文库《唐詩三百首》录入本' AS edition, 'https://zh.wikisource.org/wiki/夢李白__死別已吞聲_.txt' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v085.py 对 /tmp/src-dl 快照逐字定位。此诗 V018 立正文用的是《御定全唐詩》卷218（source-quantangshi-218，version_code vol-raw，锚点「==夢李白二首==」恰一且一锚两首）——三面账：存储面（=选本 json）与卷面逐字全同（逐/遠/葉/魂/以/照），选本页八行嵌六处 {{另|}} 校记并列正异两式（拆记取正式=存储逐字断言——校记入面第一枚，只登记不裁决）。header 两字段拆题（title+section=其一）、页名取首句消歧、notes 自报 75%——整理者动作只登记。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-248-scene' AS id, 'BACKGROUND' AS entity_type, '248-scene' AS slug, '眼前：六处校记写在诗行里' AS title, '四层处境背景（阶段 D 第 66 首·五言古诗十六句 **4/4/4/4 顺次**——非律诗形制首枚）；史实句均有逐字引证；系年第六十次判决（不考本诗系年——通鑑四窗口只立该段纪年；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-248——V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；V082/V084 同型第三枚·与 V083 零新建成两制）；**校记入面第一枚**（选本页八行嵌六处 {{另|}}——拆记取正式=存储=卷面逐字全同断言·异文六式 118 卷全零·与 V081/V082/V083/V084 成异文五态·只登记不裁决）；**一锚两首第一枚**（==夢李白二首== 恰一锚下十九行装两首——组题只登不拆）+题面三面（json「二首 一」全快照零面断言/选本页 title+section 拆题第一枚/卷面组题）+**双页在册**（頁名恰 2·各页只有己诗）；notes-75%整行 6/其一 4/五言古詩 16（杜甫恰双页）/{{唐朝作品}} 313/onlyinclude 315/裸 poem 291 闭域（V048 不升格；75% 串他页在册只对照）；永王璘通鑑六句四窗口闭域恰六恰四卷+**史引史第一枚**（乾寧四年王建奏引前例·只登不连）；夜郎陷阱只计数（通鑑恰一衞包·同地名异人）；注面直呼本题题名第一枚+两史满册零入引（域 V016/V032/V058——与 V084 无针不同因成两制）；注面 general 条目只登不挪（V081 判例）；正文第二引第三十三例零重开；KNOWN 零如实记录第四十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-248-city' AS id, 'BACKGROUND' AS entity_type, '248-city' AS slug, '这座城：组诗三面题与一锚两首' AS title, '四层处境背景（阶段 D 第 66 首·五言古诗十六句 **4/4/4/4 顺次**——非律诗形制首枚）；史实句均有逐字引证；系年第六十次判决（不考本诗系年——通鑑四窗口只立该段纪年；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-248——V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；V082/V084 同型第三枚·与 V083 零新建成两制）；**校记入面第一枚**（选本页八行嵌六处 {{另|}}——拆记取正式=存储=卷面逐字全同断言·异文六式 118 卷全零·与 V081/V082/V083/V084 成异文五态·只登记不裁决）；**一锚两首第一枚**（==夢李白二首== 恰一锚下十九行装两首——组题只登不拆）+题面三面（json「二首 一」全快照零面断言/选本页 title+section 拆题第一枚/卷面组题）+**双页在册**（頁名恰 2·各页只有己诗）；notes-75%整行 6/其一 4/五言古詩 16（杜甫恰双页）/{{唐朝作品}} 313/onlyinclude 315/裸 poem 291 闭域（V048 不升格；75% 串他页在册只对照）；永王璘通鑑六句四窗口闭域恰六恰四卷+**史引史第一枚**（乾寧四年王建奏引前例·只登不连）；夜郎陷阱只计数（通鑑恰一衞包·同地名异人）；注面直呼本题题名第一枚+两史满册零入引（域 V016/V032/V058——与 V084 无针不同因成两制）；注面 general 条目只登不挪（V081 判例）；正文第二引第三十三例零重开；KNOWN 零如实记录第四十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-248-world' AS id, 'BACKGROUND' AS entity_type, '248-world' AS slug, '这个天下：四窗口的兵祸与百年后的前例' AS title, '四层处境背景（阶段 D 第 66 首·五言古诗十六句 **4/4/4/4 顺次**——非律诗形制首枚）；史实句均有逐字引证；系年第六十次判决（不考本诗系年——通鑑四窗口只立该段纪年；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-248——V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；V082/V084 同型第三枚·与 V083 零新建成两制）；**校记入面第一枚**（选本页八行嵌六处 {{另|}}——拆记取正式=存储=卷面逐字全同断言·异文六式 118 卷全零·与 V081/V082/V083/V084 成异文五态·只登记不裁决）；**一锚两首第一枚**（==夢李白二首== 恰一锚下十九行装两首——组题只登不拆）+题面三面（json「二首 一」全快照零面断言/选本页 title+section 拆题第一枚/卷面组题）+**双页在册**（頁名恰 2·各页只有己诗）；notes-75%整行 6/其一 4/五言古詩 16（杜甫恰双页）/{{唐朝作品}} 313/onlyinclude 315/裸 poem 291 闭域（V048 不升格；75% 串他页在册只对照）；永王璘通鑑六句四窗口闭域恰六恰四卷+**史引史第一枚**（乾寧四年王建奏引前例·只登不连）；夜郎陷阱只计数（通鑑恰一衞包·同地名异人）；注面直呼本题题名第一枚+两史满册零入引（域 V016/V032/V058——与 V084 无针不同因成两制）；注面 general 条目只登不挪（V081 判例）；正文第二引第三十三例零重开；KNOWN 零如实记录第四十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-248-person' AS id, 'BACKGROUND' AS entity_type, '248-person' AS slug, '这个人：诗话直呼题名与满册的两史' AS title, '四层处境背景（阶段 D 第 66 首·五言古诗十六句 **4/4/4/4 顺次**——非律诗形制首枚）；史实句均有逐字引证；系年第六十次判决（不考本诗系年——通鑑四窗口只立该段纪年；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-248——V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；V082/V084 同型第三枚·与 V083 零新建成两制）；**校记入面第一枚**（选本页八行嵌六处 {{另|}}——拆记取正式=存储=卷面逐字全同断言·异文六式 118 卷全零·与 V081/V082/V083/V084 成异文五态·只登记不裁决）；**一锚两首第一枚**（==夢李白二首== 恰一锚下十九行装两首——组题只登不拆）+题面三面（json「二首 一」全快照零面断言/选本页 title+section 拆题第一枚/卷面组题）+**双页在册**（頁名恰 2·各页只有己诗）；notes-75%整行 6/其一 4/五言古詩 16（杜甫恰双页）/{{唐朝作品}} 313/onlyinclude 315/裸 poem 291 闭域（V048 不升格；75% 串他页在册只对照）；永王璘通鑑六句四窗口闭域恰六恰四卷+**史引史第一枚**（乾寧四年王建奏引前例·只登不连）；夜郎陷阱只计数（通鑑恰一衞包·同地名异人）；注面直呼本题题名第一枚+两史满册零入引（域 V016/V032/V058——与 V084 无针不同因成两制）；注面 general 条目只登不挪（V081 判例）；正文第二引第三十三例零重开；KNOWN 零如实记录第四十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-248-scene' AS id, 'bg-248-scene' AS subject_id, 'context' AS property_key, '三面存原样入引：选本页 <poem> 八行对句连写+**六处 {{另|}} 校记嵌行**（恰六断言——486 处/142 页制度只档扫）、卷页其一八物理行（与存储/json 逐字全同断言·V018 KNOWN 零重开）、存储面（=选本 json 拆二）在册对照；**校记入面第一枚**（拆记取正式=存储逐字断言——与 V081 账外一字/V082 账内折叠/V083 转录指针/V084 账外两字成五态）；异文六式 118 卷全零断言；净句六枚通鑑/史部恰零；正文第二引第三十三例零重开' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-248-city' AS id, 'bg-248-city' AS subject_id, 'context' AS property_key, '**一锚两首第一枚**：==夢李白二首== 恰一锚下十九行装其一其二断言（组题只登不拆）；json 题面「夢李白二首 一」全快照零面断言+选本页 title+section **两字段拆题第一枚**（其一恰 4 闭域含本页）——三面题面只登不裁；**双页在册**（頁名恰 2/各页只有己诗断言）；notes-75%+三百首整行恰 6 闭域含本页（75% 串他页在册只对照）；五言古詩 16 闭域杜甫恰此双页；{{唐朝作品}} 313/onlyinclude 315/裸 poem 291——整理者动作不升格 V048；**恰新建 source 一枚 source-ws-t300-248**（V018 走 vol-raw 选本页无源——audit 恰一枚/回滚恰删一枚——V082/V084 同型第三枚与 V083 两制）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-248-world' AS id, 'bg-248-world' AS subject_id, 'context' AS property_key, '通鑑六句四窗口入册各恰一：天寶十四年（授节度）→至德元年三句（四道都使/镇江陵/擅引舟師東巡——江南兵祸正面）→至德二年（敗死——李白罪案之时）→乾寧四年（王建奏引前例——**史引史第一枚**：引事不系人只登不连本诗）；永王璘恰六恰四卷闭域；**夜郎陷阱只计数不引**（通鑑恰一 tj-216 衞包——同地名异人）；净句六枚通鑑恰零；窗口只立该段纪年零铸造；对照判决非史实因果' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-248-person' AS id, 'bg-248-person' AS subject_id, 'context' AS property_key, '注面三针各恰一入册：唐汝詢「夢李白寫懷見其高」（**注面直呼本题题名第一枚**）+顧宸供奉從永王璘/少陵深悲極痛（注面永王璘面与通鑑各账不互证）——挂 general 条目只登不挪（V081 判例同型）；**两史在册满册零入引**（白坐長流夜郎 V016/V032/有詔長流夜郎 V032/代宗立 V016/V032——域断言只对照——与 V084 无针不同因成两制）；KNOWN 零如实记录第四十一例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-248-scene' AS subject_id, 'context' AS property_key, 'claim-bg-248-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-248-city' AS subject_id, 'context' AS property_key, 'claim-bg-248-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-248-world' AS subject_id, 'context' AS property_key, 'claim-bg-248-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-248-person' AS subject_id, 'context' AS property_key, 'claim-bg-248-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-248-scene' AS id, 'work-t300-248' AS work_id, 'SCENE' AS layer, '**六处校记写在诗行里（校记入面第一枚）**：三面账第五态——存储面（V018 十六行，version_code=vol-raw，=选本 json 八联拆二）作「**逐**客」「路**遠**」「楓**葉**」「**魂**返」「何**以**」「猶疑**照**」；御定卷页面（vol218 其一八物理行）与之**逐字全同**（生成断言：卷面八行=选本 json 八联——V018「正文与卷页逐字一致」之 KNOWN 在册零重开）；选本页八行（对句连写有标点制）把六处校记**显式嵌进行里**：「{{另|逐|遠}}客」「路{{另|遠|迷}}」「楓{{另|葉|林}}」「{{另|魂|夢}}返」「何{{另|以|似}}」「猶疑{{另|照|見}}」——正异两式并列（{{另|}} 486 处/142 页制度闭域只档扫，本页恰六——拆记取正式=存储逐字断言）。与 V081 账外一字、V082 账内折叠、V083 转录指针、V084 账外两字**成五态**：异文差面从此有账外一处/账内一处/不露面/账外两处/校记入面五档。异文六式 118 卷全零——只此页 markup有面。**只登记不裁决**——不排除任何一面另有所据。生成时断言：存储拆二=json 逐字；卷面八行=json 八联逐字；选本页拆记=存储逐字；异文六式快照全零。正文第二引第三十三例：V018 句读式「死別已吞聲，……無使蛟龍得。」一引在先零重开硬断言。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-248-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-248-city' AS id, 'work-t300-248' AS work_id, 'CITY' AS layer, '**组诗的题面有三面，卷页一锚管两首（一锚两首第一枚）**：选本 json 题面「夢李白二首 一」——此面全快照零面（机器断言 0 命中）；选本页 header **两字段拆题第一枚**——「| title = 夢李白二首」+「| section = 其一」（「其一」恰 4 页闭域含本页；| section 行308 页只档扫）；卷面**一锚两首**——==夢李白二首== 恰一，锚下一个 <poem> 十九行装其一其二（组题只登不拆——其一其二在选本是两首，卷页是一题）。**双页在册**：ws 页名含「夢李白」恰 2（其一取其首句「死別已吞聲」/其二取「浮雲終日行」为消歧后缀——各页只有己诗断言）。页形制：notes 整行「{{Textquality|75%}}{{唐詩三百首}}」恰 6 页闭域含本页（75% 串在他页已册 V055–V077——整行另面只登不重开）；类目「唐詩+五言古詩」——五言古詩 16 页闭域，杜甫恰此**双页两页**；{{唐朝作品}} 313 页——整理者动作非史料声明、不升格（V048）。**恰新建 source 一枚**：source-ws-t300-248——此诗 V018 立正文走卷页路（vol-raw 底本卷218），选本页此前从无源行，本迁移第一次立之（audit 断言恰一枚 poetry_source INSERT、回滚恰删此一枚；V082/V084 同型第三枚——与 V083 零新建成两制）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-248-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-248-world' AS id, 'work-t300-248' AS work_id, 'WORLD' AS layer, '**诗所系的兵祸在通鑑有四窗口六句，百年后还被人引作前例（史引史第一枚）**：永王璘弧「**以永王璘為山南節度使**」（天寶十四年）→「**永王璘充山南東道、嶺南、黔中、江南西道節度都使**」「**璘領四道節度都使，鎮江陵**」「**甲辰，永王璘擅引舟師東巡**」（至德元年三句——诗里「江南瘴癘地」「路遠不可測」所指兵祸正面）→「**戊戌，永王璘敗死，其黨薛鏐等皆伏誅**」（至德二年——李白罪案之时）→「**玄宗之末，永王璘暫出江南，遽謀不軌**」（乾寧四年王建奏疏引为前例——**史引史**：奏疏距其事百四十年，引事不系人，只登不连本诗）。通鑑「永王璘」恰六处恰四卷闭域（tj-217/218/219/261）。**夜郎陷阱只计数不引**：通鑑「夜郎」恰一处（tj-216 衞包貶夜郎尉——同地名异人）。此诗净句六枚通鑑恰零；诗不考系年（零铸造不变量——窗口只立该段纪年）；兵祸与诗为对照判决非史实因果。' AS body_text, 'SENIOR' AS audience, 'claim-bg-248-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-248-person' AS id, 'work-t300-248' AS work_id, 'PERSON' AS layer, '**注家诗话直呼此诗题面（注面直呼本题题名第一枚）**：仇注卷五唐汝詢诗话「**夢李白寫懷見其高**」——注家把本题题面直接列入杜诗集评（此前各迁移注面多引人事注语，引题面入评第一枚）；顧宸「**供奉之從永王璘司户之汚禄山偽命皆文人敗名事**」「**少陵當二公貶謫時深悲極痛至欲與同生死**」——注面永王璘面与通鑑面各登各账不互证；皆挂 general 诗话条目名下——**注面条目他诗只登不挪**（V081 判例同型），不为本诗背书。**两史李白传诸句全部在册**：「永王謀亂，兵敗，白坐長流夜郎。」（域 V016/V032）、「有詔長流夜郎。會赦，還尋陽」（域 V032）、「代宗立，以左拾遺召，而白已卒」（域 V016/V032）——针面干净而**册已满**，本迁移零入引只对照（与 V084「无干净针」不同因成两制）。KNOWN 零如实记录第四十一例（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-248-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文 ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-248-scene' AS claim_id, 'source-ws-t300-248' AS source_id, '选本页 <poem> 八行对句连写存原样（**六处 {{另|}} 校记嵌行**——恰六/拆记取正式=存储逐字断言；校记入面第一枚；此页 V085 第一次立源——恰新建一枚）' AS locator, '死別已吞聲，生別常惻惻。
江南瘴癘地，{{另|逐|遠}}客無消息。
故人入我夢，明我長相憶。
恐非平生魂，路{{另|遠|迷}}不可測。……魂來楓{{另|葉|林}}青，{{另|魂|夢}}返關塞黑。
君今在羅網，何{{另|以|似}}有羽翼。
落月滿屋梁，猶疑{{另|照|見}}顏色。
水深波浪闊，無使蛟龍得。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-248-scene' AS claim_id, 'source-quantangshi-218' AS source_id, '卷218 其一八物理行存原样（与存储/json 逐字全同断言·V018 KNOWN 零重开；锚==夢李白二首==在册[V018] 只对照不入引——一锚两首结构断言在生成段）' AS locator, '死別已吞聲，生別常惻惻。
江南瘴癘地，逐客無消息。
故人入我夢，明我長相憶。
恐非平生魂，路遠不可測。……魂來楓葉青，魂返關塞黑。
君今在羅網，何以有羽翼。
落月滿屋梁，猶疑照顏色。
水深波浪闊，無使蛟龍得。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-248-city' AS claim_id, 'source-ws-t300-248' AS source_id, 'header title+section 两字段拆题（其一恰 4 闭域）；notes-75%+三百首整行恰 6 闭域（75% 串他页在册只对照）；类目唐詩+五言古詩（16 闭域杜甫恰双页——整理者动作不升格 V048）' AS locator, '| title    = 夢李白二首
| section  = 其一……| notes    = {{Textquality|75%}}{{唐詩三百首}}……[[Category:唐詩]]
[[Category:五言古詩]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-248-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑六枚各恰一四窗口（天寶十四年/至德元年×3/至德二年/乾寧四年——史引史第一枚只登不连；永王璘恰六恰四卷闭域；夜郎恰一 tj-216 陷阱只计数不引；净句通鑑恰零；对照判决非史实因果）' AS locator, '以永王璘為山南節度使……永王璘充山南東道、嶺南、黔中、江南西道節度都使……璘領四道節度都使，鎮江陵……甲辰，永王璘擅引舟師東巡……戊戌，永王璘敗死，其黨薛鏐等皆伏誅……玄宗之末，永王璘暫出江南，遽謀不軌' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-248-person' AS claim_id, 'source-dushi-xiangzhu-05' AS source_id, '仇注卷五诗话三针（注面直呼本题题名第一枚+顧宸注面永王璘面与通鑑各账不互证；general 条目只登不挪 V081 判例；注源复用零新建）' AS locator, '夢李白寫懷見其高……供奉之從永王璘司户之汚禄山偽命皆文人敗名事……少陵當二公貶謫時深悲極痛至欲與同生死' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（五言古诗十六句 4/4/4/4：scene→1–4 city→5–8 world→9–12 person→13–16） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-248-scene' AS background_id, 'text-work-t300-248-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-scene' AS background_id, 'text-work-t300-248-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-scene' AS background_id, 'text-work-t300-248-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-scene' AS background_id, 'text-work-t300-248-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-city' AS background_id, 'text-work-t300-248-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-city' AS background_id, 'text-work-t300-248-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-city' AS background_id, 'text-work-t300-248-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-city' AS background_id, 'text-work-t300-248-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-world' AS background_id, 'text-work-t300-248-ws' AS version_id, 9 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-world' AS background_id, 'text-work-t300-248-ws' AS version_id, 10 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-world' AS background_id, 'text-work-t300-248-ws' AS version_id, 11 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-world' AS background_id, 'text-work-t300-248-ws' AS version_id, 12 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-person' AS background_id, 'text-work-t300-248-ws' AS version_id, 13 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-person' AS background_id, 'text-work-t300-248-ws' AS version_id, 14 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-person' AS background_id, 'text-work-t300-248-ws' AS version_id, 15 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-248-person' AS background_id, 'text-work-t300-248-ws' AS version_id, 16 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 85, 'Du Fu''s "Dreaming of Li Bai (I)" (work-t300-248) background layers (stage-D poem 66; five-character ancient verse, sixteen lines, 4/4/4/4 — first non-regulated shape). Dating verdict sixtieth, still zero minting: the Tongjian windows only date their own passages. NEW SOURCE, exactly one: source-ws-t300-248 (V018 established the text through volume vol218, vol-raw; the anthology page never had a source row) — third of its kind with V082/V084, paired against V083''s zero into two regimes. COLLATION-INSIDE-THE-LINE, first of its kind: stored face (= selection-json) and volume vol218 are verbatim identical (generator-asserted) reading 逐/遠/葉/魂/以/照; the anthology page embeds SIX inline {{另|}} collations right inside the poem lines ({{另|逐|遠}}客, 路{{另|遠|迷}}, 楓{{另|葉|林}}, {{另|魂|夢}}返, 何{{另|以|似}}, 猶疑{{另|照|見}}) — stripping each marker to its primary form reproduces the stored text byte-for-byte (asserted), and all six variant readings have zero face across the 118 volumes. Completing the five regimes with V081 (one char out-of-ledger), V082 (in-ledger fold), V083 (transclusion pointer, text absent), V084 (two chars out-of-ledger). Registered, never adjudicated. ONE-ANCHOR-TWO-POEMS, first instance: the single volume anchor 夢李白二首 (unique) heads a nineteen-line poem block covering both poems, while the selection splits them into two numbered works — and ws keeps two disambiguated pages (each page contains only its own poem, asserted). Title faces: selection-json 「夢李白二首 一」 has zero face anywhere (asserted); the ws header splits the title across title+section fields (first field-split instance; 「其一」 closed set 4). HISTORY QUOTING HISTORY, first form: the Yong Lin arc enters through six Tongjian sentences in four windows (Tianbao 14 → Zhide 1 ×3 → Zhide 2 → Qianing 4 — where a memorialist cites the affair as precedent 140 years later; quoted events never linked to the poem). Yelang trap count-only: Tongjian 夜郎 exactly once (a different man demoted there). PERSON: the commentary''s shihua names this very title (夢李白寫懷見其高 — first direct title mention); Gu Chen''s notes give the commentary face of Yong Lin, ledgered separately from the Tongjian face; the two dynastic histories'' Li Bai sentences are ALL already on the books (domains V016/V032/V058) — clean needles, full ledger: zero quoted, a different reason from V084''s clean-needle shortage, forming two regimes. KNOWN zero honestly recorded (forty-first instance); body use-ceiling thirty-third instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 85);
COMMIT;
