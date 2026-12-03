-- V081：杜甫《客至》(work-t300-214) 四层背景（阶段 D 第 62 首·异文三面见证与无评级页）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014、V015、V016、V018、V020、V021–V024、V026、V027、V033、V035、V039、
--       V042、V048、V049、V053、V055–V080 已执行
--       （work-t300-214 与其 text-work-t300-214-ws（version_code=vol-fold——V018 立此诗正文
--       走的是**卷页路**：底本 全唐詩/卷226，锚 ==[[客至（喜崔明府相過）]]==——而存储八行
--       实为**选本 json 面**拆八（存储之 桮 卷页无有——**存储面即选本 json 面·选本 json 定読
--       第一枚**，与 V080 卷页定読恰成对））与其源 source-quantangshi-226（V018 立——本迁移
--       第二次复用零新建）；source-zizhi-tongjian-events（V014/V015 立）、source-jiutangshu-dufu
--       （V010 立/V011 核验）、source-xintangshu-wenyi（V016 立）、source-dushi-xiangzhu-05
--       （《杜詩詳註》卷五）是既有行；person-tang-du-fu 挂 PENDING 署名；
--       **本迁移恰新建一枚 source：source-ws-t300-214**——《唐詩三百首》选本页源（字形面+
--       形制面；audit 断言本文件恰一枚 poetry_source INSERT、回滚恰删此一枚）；判例在册句
--       （V018 句读式「舍南舍北皆春水，……隔籬呼取盡餘桮。」、V018 锚点括号脱落登记语、
--       V016/V022/V023/V024 严武奏段「嚴武鎮成都，奏為節度…」——在册零重开、本迁移不引；
--       V078 Category:七言律詩 类目行在册（本迁移以三行连写首引）、V080 三面账诸句——
--       只对照不重开）。
--
-- 数据源（可复现）：emit_v081.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（exit 0：V018 依赖面不断链，
--   214 vol 锚+fold 逐字符复现）：
--   ws-poems/客至.txt（poem 四组物理行存原样——群/為/飧/杯；全页零 {{另}}/{{*}}+全页无
--   Textquality 机器断言；消歧帽 18 闭域/VH1+Vtext 双壳 24 闭域/notes 裸挂 16 闭域/无评级页
--   37 闭域均含本页；类目三行——简体 34/七律 38/杜甫 7）、
--   全唐詩快照卷226（poem 三物理行羣/爲/餐/杯——行1/行2=存储拼合逐字、末行差杯/桮一字断言；
--   锚原面恰一；全卷 桮恰零）、选本 json 四分句=存储拆四逐字断言（chinese-poetry 唐诗三百首.json
--   第 214 首）、V018 存储面重建比对（三面拼合双向断言：2/4/5/8 差行断言）、
--   fetch.log（卷226 在册行「全唐詩/卷226 -> vol226.txt 8060 chars」——底本在册凭证只断言
--   不入引）、通鑑卷204/213/222（明府两处+徐知道两枚逐字入引+四处年窗口断言）+通鑑 75 卷
--   负证（诗面语全零；明府恰2/嚴武恰9 四卷/徐知道恰2 在222/喜崔恰1 只计数）+全唐詩负证
--   （羣/群、餐/飧、杯/桮 三面用字卷分布断言）+史部负证（褊躁/登床/嚴挺之兒/浣花/田夫野老/
--   傲誕 恰一在 jts-190下；渾涵汪茫/沾丐/未有如子美者 恰一在 xts-201；崔明府/明府本謂 恰一
--   在 qss-卷04）+ws 闭域（蓬門两页只计数）+既有迁移引文域逐句查重——在册零重开、新源未立/
--   复用源在册前提全部生成时断言。
--
-- 做：4 BACKGROUND content/claim/background + 8 组逐字引用（(claim,source) 主键每对恰一行）+
--   4 background_line（八句七律 **2/2/2/2 顺次**：scene→1,2 city→3,4 world→5,6 person→7,8，
--   绑 text-work-t300-214-ws 的 8 行）+ 恰新建 source 一枚（source-ws-t300-214）+
--   不碰 poetry_text_line。
-- 不做：**不新建除 ws-t300-214 外的任何 source**（audit 断言恰一枚、回滚恰删此一枚）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「三张页面都在，存储面认的是选本，账上只折了一个字」）：
--   * 三面异文（2/4/5/8 行、差 1/4/3 处）**只登记不裁决**（异文只登记不裁决总判例）——
--     不排除编者另有所据本；V018 以 vol-fold 名号存选本 json 面是其存储事实的登记，
--     非本迁移裁定孰优；
--   * **V018 折叠账外一字**（盤飧/盤餐不在其 桮/杯 账）：只登差异，不重开 V018 text 判定
--     （KNOWN 在册零触碰）——账外一字不构成对 V018 的指摘，V018 的比较轴是选本 json 对卷页；
--   * 本诗不考系年：寶應元年窗口只立通鉴该段的纪年，**不主张本诗作于该年**（无编年注可采）；
--   * 徐知道兵乱与诗为对照判决非史实因果——通鑑不因此诗存此段，诗不因通鑑作此句；
--   * 「明府」两处尊称只立称谓账——**崔明府何人不考**（详注条目系另题；不与任何崔姓人物挂钩）；
--   * 嚴武九处通鉴自有一账——不挪用为本诗证明；褊躁登床与隔篱呼翁同传主两笔只登不裁；
--   * 「醉登武牀」与「与田夫野老相狎」对读是读法声明——**不主张此诗即传所指**；
--   * 卷226 锚原面入引不重开 V018 括号脱落登记语（V018 的归属账 LIKELY 在册）；
--   * 页尾类目/双壳/消歧帽/无评级系整理者动作：非史料声明、不升格，V048 判例；
--   * 「通鉴无名」严格限于本地 75 卷快照——不排除全鉴另有名字（无快照即不能说）；
--   * KNOWN 零如实记录（第卅七例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向
--     断言本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014/V015/V016/V018/V020/V021–V024/V026/V027/V033/V035/V039/V042/V048/V049/
--     V053/V055–V080 已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 80，不含 81
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-214-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-226',
--     'source-ws-t300-214','source-zizhi-tongjian-events','source-jiutangshu-dufu',
--     'source-xintangshu-wenyi','source-dushi-xiangzhu-05');            -- 恰五行（ws-t300-214 新建前不存在）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-214-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-214-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-214';                                  -- 8（2/2/2/2）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-214-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id='source-ws-t300-214';   -- 恰 1（本迁移所立）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-214'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-214';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-214-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V081_rollback.sql（按 id 全枚举删除；**source 只删一行**——
--   source-ws-t300-214 是本迁移新建的选本页源（恰一枚，审计断言）按 id 删除；
--   source-quantangshi-226 是 V018 所立的卷页源（本迁移复用），绝不删；
--   source-zizhi-tongjian-events / source-jiutangshu-dufu / source-xintangshu-wenyi /
--   source-dushi-xiangzhu-05 为他迁移所立，零删除；
--   work-t300-214 本体与其 text_line 8 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. 新建选本页源一枚（source-ws-t300-214——此诗选本页第一次立源） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-ws-t300-214' AS id, '维基文库《唐詩三百首》页面：客至' AS title, NULL AS author, '维基文库《唐詩三百首》录入本' AS edition, 'https://zh.wikisource.org/wiki/客至' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v081.py 对 /tmp/src-dl 快照逐字定位。此诗 V018 立正文用的是《御定全唐詩》卷226 卷页（source-quantangshi-226，version_code vol-fold）——三面独立见证：选本页作「群鷗」「為君」「盤飧」「餘杯」，卷页作「羣鷗」「爲君」「盤餐」「餘杯」，存储面（=选本 json）作「羣鷗」「爲君」「盤餐」「餘桮」；选本页全页零 {{另}}/{{*}} 标记、无 Textquality 评级（裸差非编者异读装置，不自评级，只登记不裁决）。本迁移引选本页非新源不能承载（audit 断言恰一枚 source INSERT、回滚恰删此一枚）。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-214-scene' AS id, 'BACKGROUND' AS entity_type, '214-scene' AS slug, '眼前：三张页面，字各写各的' AS title, '四层处境背景（阶段 D 第 62 首·八句七律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十六次判决（不考本诗系年——通鉴只立寶應元年剑南兵乱与明府两处尊称，四处年标题窗口机器断言，零铸造）；异文三面见证第一枚（存储面/御定卷页面/选本页三面各逐字入引——三面差账 1/4/3 生成时逐行断言）；存储面即选本 json 面·选本 json 定読第一枚（存储拆四=选本 json 逐字、存储之桮卷页无有——与 V080 卷页定読恰成对）；V018 折叠账外一字（盤飧/盤餐不在其 桮/杯 账——不重开 KNOWN）；选本页零 {{另}}/{{*}} 裸差只登记不裁决；锚原面带链带括号入引——V018 括号脱落登记语在册零重开；恰新建 source-ws-t300-214 一枚+226 卷源第二次复用+详注卷四注源复用；无评级页 37 闭域（与五〇自报页成两态）+消歧帽 18 闭域+VH1/Vtext 双壳 24 闭域+类目三行闭域（V048 不升格）+蓬門两页只计数；同字两界第二十六形态（明府恰二落县令——诗题落门牌）；嚴武九处四卷只档扫；徐知道两枚窗口断言；喜崔恰一（籍贯撞——只计数不入引硬断言）；两唐书未引段首入册（褊躁登床/浣花草堂/赞浑涵/元稹语——登床事两史同事两形（嚴挺之语恰二恰分两书——中銜之对不以為忤并登只登不裁）；登床对严武呼翁对邻翁同传主两笔；严武奏段四迁移在册零重开）；正文第二引第二十九例零重开；KNOWN 零如实记录第卅七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-214-city' AS id, 'BACKGROUND' AS entity_type, '214-city' AS slug, '这座城：无评级页与同名消歧帽' AS title, '四层处境背景（阶段 D 第 62 首·八句七律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十六次判决（不考本诗系年——通鉴只立寶應元年剑南兵乱与明府两处尊称，四处年标题窗口机器断言，零铸造）；异文三面见证第一枚（存储面/御定卷页面/选本页三面各逐字入引——三面差账 1/4/3 生成时逐行断言）；存储面即选本 json 面·选本 json 定読第一枚（存储拆四=选本 json 逐字、存储之桮卷页无有——与 V080 卷页定読恰成对）；V018 折叠账外一字（盤飧/盤餐不在其 桮/杯 账——不重开 KNOWN）；选本页零 {{另}}/{{*}} 裸差只登记不裁决；锚原面带链带括号入引——V018 括号脱落登记语在册零重开；恰新建 source-ws-t300-214 一枚+226 卷源第二次复用+详注卷四注源复用；无评级页 37 闭域（与五〇自报页成两态）+消歧帽 18 闭域+VH1/Vtext 双壳 24 闭域+类目三行闭域（V048 不升格）+蓬門两页只计数；同字两界第二十六形态（明府恰二落县令——诗题落门牌）；嚴武九处四卷只档扫；徐知道两枚窗口断言；喜崔恰一（籍贯撞——只计数不入引硬断言）；两唐书未引段首入册（褊躁登床/浣花草堂/赞浑涵/元稹语——登床事两史同事两形（嚴挺之语恰二恰分两书——中銜之对不以為忤并登只登不裁）；登床对严武呼翁对邻翁同传主两笔；严武奏段四迁移在册零重开）；正文第二引第二十九例零重开；KNOWN 零如实记录第卅七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-214-world' AS id, 'BACKGROUND' AS entity_type, '214-world' AS slug, '这个天下：明府两处称县令，剑南有兵乱' AS title, '四层处境背景（阶段 D 第 62 首·八句七律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十六次判决（不考本诗系年——通鉴只立寶應元年剑南兵乱与明府两处尊称，四处年标题窗口机器断言，零铸造）；异文三面见证第一枚（存储面/御定卷页面/选本页三面各逐字入引——三面差账 1/4/3 生成时逐行断言）；存储面即选本 json 面·选本 json 定読第一枚（存储拆四=选本 json 逐字、存储之桮卷页无有——与 V080 卷页定読恰成对）；V018 折叠账外一字（盤飧/盤餐不在其 桮/杯 账——不重开 KNOWN）；选本页零 {{另}}/{{*}} 裸差只登记不裁决；锚原面带链带括号入引——V018 括号脱落登记语在册零重开；恰新建 source-ws-t300-214 一枚+226 卷源第二次复用+详注卷四注源复用；无评级页 37 闭域（与五〇自报页成两态）+消歧帽 18 闭域+VH1/Vtext 双壳 24 闭域+类目三行闭域（V048 不升格）+蓬門两页只计数；同字两界第二十六形态（明府恰二落县令——诗题落门牌）；嚴武九处四卷只档扫；徐知道两枚窗口断言；喜崔恰一（籍贯撞——只计数不入引硬断言）；两唐书未引段首入册（褊躁登床/浣花草堂/赞浑涵/元稹语——登床事两史同事两形（嚴挺之语恰二恰分两书——中銜之对不以為忤并登只登不裁）；登床对严武呼翁对邻翁同传主两笔；严武奏段四迁移在册零重开）；正文第二引第二十九例零重开；KNOWN 零如实记录第卅七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-214-person' AS id, 'BACKGROUND' AS entity_type, '214-person' AS slug, '这个人：醉登武床，种竹浣花里' AS title, '四层处境背景（阶段 D 第 62 首·八句七律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十六次判决（不考本诗系年——通鉴只立寶應元年剑南兵乱与明府两处尊称，四处年标题窗口机器断言，零铸造）；异文三面见证第一枚（存储面/御定卷页面/选本页三面各逐字入引——三面差账 1/4/3 生成时逐行断言）；存储面即选本 json 面·选本 json 定読第一枚（存储拆四=选本 json 逐字、存储之桮卷页无有——与 V080 卷页定読恰成对）；V018 折叠账外一字（盤飧/盤餐不在其 桮/杯 账——不重开 KNOWN）；选本页零 {{另}}/{{*}} 裸差只登记不裁决；锚原面带链带括号入引——V018 括号脱落登记语在册零重开；恰新建 source-ws-t300-214 一枚+226 卷源第二次复用+详注卷四注源复用；无评级页 37 闭域（与五〇自报页成两态）+消歧帽 18 闭域+VH1/Vtext 双壳 24 闭域+类目三行闭域（V048 不升格）+蓬門两页只计数；同字两界第二十六形态（明府恰二落县令——诗题落门牌）；嚴武九处四卷只档扫；徐知道两枚窗口断言；喜崔恰一（籍贯撞——只计数不入引硬断言）；两唐书未引段首入册（褊躁登床/浣花草堂/赞浑涵/元稹语——登床事两史同事两形（嚴挺之语恰二恰分两书——中銜之对不以為忤并登只登不裁）；登床对严武呼翁对邻翁同传主两笔；严武奏段四迁移在册零重开）；正文第二引第二十九例零重开；KNOWN 零如实记录第卅七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-214-scene' AS id, 'bg-214-scene' AS subject_id, 'context' AS property_key, '诗三面逐字入引：选本页 poem 四组物理行（群/為/飧/杯）、卷页 poem 三物理行（羣/爲/餐/杯）、**存储面即选本 json 面·选本 json 定読第一枚**——V018 八行拆四=选本 json 四分句逐字断言、存储之 桮 卷页无有（卷226 桮恰零）——与 V080 卷页定読恰成对；三面差账：存储vs卷页恰一处(杯/桮)、存储vs选本恰四处、卷页vs选本恰三处（生成时逐行断言 2/4/5/8）；**V018 折叠账只列 桮/杯——盤飧/盤餐 系折叠账外一字**（不重开 V018 text 判定 KNOWN 在册）；选本页零 {{另}}/{{*}} 标记机器断言——裸差只登记不裁决；锚点原面带链带括号入引——V018 括号脱落登记语在册零重开；正文第二引第二十九例零重开硬断言' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-214-city' AS id, 'bg-214-city' AS subject_id, 'context' AS property_key, '**此诗选本页第一次立源**：恰新建 source-ws-t300-214 一枚（audit 正反断言+回滚恰删此一枚）；notes 整值仅挂 {{唐詩三百首}} 全页无 Textquality——无评级页 37 页闭域含本页（与 V080 五〇自报页成两态）；消歧帽 {{Other uses|客至 (宦儒章)}} 18 页闭域含本页首引；{{VH1|}}+{{Vtext|}} 双转录壳 24 页闭域含本页（两壳同页集断言）；类目三行（简体 34/七律 38/杜甫 7 闭域含本页——整理者动作不升格 V048）；蓬門两页闭域只计数不入引；source-quantangshi-226 第二次复用零新建' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-214-world' AS id, 'bg-214-world' AS subject_id, 'context' AS property_key, '「明府」的通鉴账恰二：周明府（永昌元年窗口）+吐蕃呼瓜州县令（開元十五年窗口）——各逐字入引；杜詩詳註「明府本謂太守唐直屬縣令矣」全史部恰一首入册（条目九日楊奉先㑹白水崔明府系另题——崔明府只登账不考其人）；同字两界第二十六形态（尊称两处落县令、诗题落门牌——闭域机器断言入引）；劍南兵乱两枚：徐知道反拒嚴武+徐知道死劍南悉平（寶應元年七六二窗口双断言、全快照各恰一）；嚴武九处四卷闭域档扫（其人不挪用为诗证）；诗面语全零；喜崔恰一处（崔仁師籍贯——只计数不入引硬断言）；对照判决非史实因果' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-214-person' AS id, 'bg-214-person' AS subject_id, 'context' AS property_key, '两唐书未引段首入册：旧唐書褊躁登床段（褊躁無器度/醉登武之牀/武雖急暴不以為忤各恰一）+浣花里草堂段（浣花恰一/田夫野老恰一/其傲誕如此恰一——客至的草堂登记在此段传内）；新唐書同一登床事另一形（褊躁傲誕/嘗醉登武床无之字/瞪視曰无武字/武亦暴猛/中銜之各恰一；「嚴挺之乃有此兒」全史部恰二恰分两书——同事两形只登不裁）；新唐書赞渾涵汪茫段+元稹语（各恰一——史臣定语与转引面）；严武奏段 V016/V022/V023/V024 在册零重开本迁移不引（域断言）；登床对严武/呼翁对邻翁同传主两笔+中銜之与不以為忤并登只登不裁；对照非主张；V018 作者判定在册零重开；KNOWN 零如实记录第卅七例；传次序非纪年一律不铸' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-214-scene' AS subject_id, 'context' AS property_key, 'claim-bg-214-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-214-city' AS subject_id, 'context' AS property_key, 'claim-bg-214-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-214-world' AS subject_id, 'context' AS property_key, 'claim-bg-214-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-214-person' AS subject_id, 'context' AS property_key, 'claim-bg-214-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-214-scene' AS id, 'work-t300-214' AS work_id, 'SCENE' AS layer, '**异文三面：一首诗存了三张页面，字在各页各写**：存储面（V018 八行，version_code=vol-fold）作「羣鷗」「爲君」「盤餐」「餘**桮**」；御定卷页面（卷226 三物理行）作「羣鷗」「爲君」「盤餐」「餘**杯**」；选本页（wiki）作「群鷗」「為君」「盤**飧**」「餘杯」。**存储面即选本 json 面·选本 json 定読第一枚**（与 V080 卷页定読恰成对——相邻两首一存御定面一存选本面，version_code 却同为 vol-fold）：存储之 桮 卷页无有（卷226 全卷 桮 恰零、选本页亦无），生成时断言存储拆四=选本 json 四分句逐字、卷页行1/行2=存储行拼合逐字、末行差恰 杯/桮 一字。**V018 折叠账只列 桮/杯——盤飧/盤餐 之差不在其账**：选本页行5「飧」与存储面「餐」之差是折叠账外的一字，本迁移只登三面差异、**不重开 V018 text 判定（KNOWN 在册零触碰）**。选本页零 {{另}}/{{*}} 标记（全页机器断言）——三处差都不是编者登记的异读装置，**只登记不裁决**。锚点原面「==[[客至（喜崔明府相過）]]==」带链带括号入引——V018 登记语「==客至喜崔明府相過==」是括号脱落形，在册零重开，形差只登不判。正文第二引第二十九例：V018 句读式「舍南舍北皆春水，……隔籬呼取盡餘桮。」一引在先零重开硬断言，此后此诗正文关闭。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-214-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-214-city' AS id, 'work-t300-214' AS work_id, 'CITY' AS layer, '**此诗第一次有了选本页源**：V018 立正文走卷页路（底本 全唐詩/卷226），选本页从未立源——本迁移恰新建 source-ws-t300-214 一枚（audit 正反断言+回滚恰删此一枚），承载选本页的实存面（字形面+形制面）。**无评级页**：notes 整值只挂 {{唐詩三百首}}、全页无 Textquality 评级（37 页闭域含本页——与 V080 的五〇自报页恰成两态：一自评五成、一根本不自评——不自评页在此承载上面那三处裸差）。页首消歧帽「{{Other uses|客至 (宦儒章)|other=宦儒章詩}}」——整理者提醒此题另有宦儒章诗（18 页闭域含本页——首引：同名之患在选本之前）。{{VH1}} 标题壳+{{Vtext|}} 裸八行与 poem 句读块双转录（24 页闭域含本页——裸行存 飧/杯 面与句读块同页各从其录）。页尾类目三行「杜甫/唐诗(简体)/七言律詩」（简体 34/七律 38/杜甫 7 闭域均含本页——整理者动作：非史料声明、不升格，V048 判例）。「蓬門」全库两页（本页+秦韜玉《貧女》——只计数不入引）。source-quantangshi-226 第二次复用零新建。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-214-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-214-world' AS id, 'work-t300-214' AS work_id, 'WORLD' AS layer, '**诗题里那个「明府」，通鑑里有两处同样的称呼**：永昌元年段魏玄同对周興「**周明府可去矣**」、開元十五年段吐蕃对瓜州县令贾师顺「**明府既不降，宜斂城中財相贈，吾當退**」——通鑑 75 卷「明府」恰二，两处都落在县令身上（年标题窗口机器断言各一）；杜詩詳註卷四另有一笔称谓账「**明府本謂太守唐直屬縣令矣**」（全史部恰一——清注对唐称谓的考订；其条目「九日楊奉先㑹白水崔明府」是另一首杜诗的题，崔明府三字全史部恰在此一处——**称谓只登账，崔明府何人不考**）。**同字两界第二十六形态**：尊称「明府」在史书是两位县令的当下称呼，在诗题是杜甫待客的门牌——同一个称呼，两处人间。**客至所在的剑南在通鑑的这一年有兵乱**：寶應元年（壬寅，七六二）段「**癸巳，劍南兵馬使徐知道反，以兵守要害，拒嚴武，武不得進**」+「**己未，徐知道為其將李忠勇所殺，劍南悉平**」（各全快照恰一、窗口断言）；「嚴武」通鑑九处四卷（220/222/223/224 闭域档扫——严武其人通鑑自有一账，不挪用为本诗证明）。诗面语 舍南/花徑/蓬門/盤飧/舊醅/鄰翁/崔明府 通鑑全零（闭域档扫）；「喜崔」通鑑恰一处（tj-192 崔仁師籍贯——字面撞、只计数不入引）。**春水旧醅是诗面对照、兵乱尊称是史面实账**——对照判决，非史实因果。' AS body_text, 'SENIOR' AS audience, 'claim-bg-214-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-214-person' AS id, 'work-t300-214' AS work_id, 'PERSON' AS layer, '**两部唐书里没被引过的杜甫，都在成都——连同一件事的两副笔墨**：旧唐書——「**甫性褊躁無器度，恃恩放恣，甞慿醉登武之牀瞪視武曰：「嚴挺之乃有此兒！」武雖急暴，不以為忤**」（褊躁無器度/醉登武**之**牀/瞪視**武**曰/武雖急暴各全史部恰一——首入册）；新唐書同一事作另一形——「**而性褊躁傲誕，嘗醉登武床，瞪視曰：「嚴挺之乃有此兒！」武亦暴猛，外若不為忤，中銜之**」（褊躁傲誕/嘗醉登武床无「之」字/瞪視曰无「武」字/武亦暴猛/中銜之各恰一；「嚴挺之乃有此兒」全史部恰二恰分两书——**同事两形只登不裁**：孰近实录两书自账，本迁移不判）。旧唐書又「**甫於成都浣花里種竹植樹，結廬枕江，縱酒嘯詠，與田夫野老相狎，蕩無拘檢，嚴武過之，有時不冠，其傲誕如此**」（浣花恰一/田夫野老恰一——首入册：**客至的草堂就登记在这段传里**——严武奏段 V016/V022/V023/V024 在册零重开，本迁移不引）。新唐書杜甫赞——「**至甫，渾涵汪茫…殘膏賸馥，沾丐後人多矣**」+「**故元稹謂：「詩人以來，未有如子美者。」**」（各恰一——首入册：史臣定语与其转引元稹语的在册面）。**醉登武床的褊躁与隔篱呼翁的随便是同一个传主的两笔**——登床对严武、呼翁对邻翁；新史「中銜之」一笔与旧史「不以為忤」一笔亦只并登——**对照非主张**此诗即传所指。V018 作者判定（锚点无署名，LIKELY）在册零重开；KNOWN 零如实记录第卅七例（audit 反向断言）。传次序非纪年——本迁移一律不铸年代。草堂中人、简傲之名——系读法声明。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-214-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文 ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-214-scene' AS claim_id, 'source-ws-t300-214' AS source_id, '页面 客至（《唐詩三百首》第 214 首选本页——poem 四组物理行存原样以「……」相连：群/為/飧/杯 四面；全页零 {{另}}/{{*}} 标记机器断言——裸差不系编者异读装置；全页无 Textquality——无评级页；本迁移恰新建此页源一枚）' AS locator, '舍南舍北皆春水，
但見群鷗日日來。……花徑不曾緣客掃，
蓬門今始為君開。……盤飧市遠無兼味，
樽酒家貧只舊醅。……肯與鄰翁相對飲，
隔籬呼取盡餘杯。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-214-scene' AS claim_id, 'source-quantangshi-226' AS source_id, '卷二百二十六·poem 三物理行存原样（羣/爲/餐/杯——御定面；与 V018 存储面对账：行1/行2逐字=存储拼合、末行差恰杯/桮一字——存储之桮卷页无有（全卷桮恰零）——**存储面即选本json 面·选本 json 定読第一枚**；正文第二引第二十九例零重开）' AS locator, '舍南舍北皆春水，但見羣鷗日日來。花徑不曾緣客掃，……蓬門今始爲君開。盤餐市遠無兼味，樽酒家貧只舊醅。……肯與鄰翁相對飲，隔籬呼取盡餘杯。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-214-city' AS claim_id, 'source-ws-t300-214' AS source_id, '页面 客至（页首消歧帽 {{Other uses|客至 (宦儒章)}}——18 页闭域含本页首引；notes 仅挂三百首全页无评级——37 页闭域含本页；{{VH1|}}+{{Vtext|}} 裸行（24 页闭域含本页——双转录各从其录）；页尾类目三行（简体唐诗 34/七律 38/杜甫 7 闭域含本页——整理者动作：非史料声明、不升格，V048））' AS locator, '{{Other uses|客至 (宦儒章)|other=宦儒章詩}}……{{VH1|客至}}……{{Vtext|盤飧市遠無兼味}}……{{Vtext|隔籬呼取盡餘杯}}……| notes    = {{唐詩三百首}}
}}……[[Category:杜甫]]
[[Category:唐诗]]
[[Category:七言律詩]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-214-city' AS claim_id, 'source-quantangshi-226' AS source_id, '卷二百二十六·条目锚原面「==[[客至（喜崔明府相過）]]==」恰一（带链带括号——V018 归属账以锚点立（其括号脱落登记语「==客至喜崔明府相過==」在册零重开，形差只登不判），本迁移引卷页原面；226 卷源第二次复用零新建）' AS locator, '==[[客至（喜崔明府相過）]]==' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-214-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑三段逐字（永昌元年段「周明府可去矣」+開元十五年段「明府既不降…吾當退」——明府全 75 卷恰二各在其年窗口——尊称落两位县令；寶應元年（壬寅七六二）段徐知道反拒嚴武+徐知道為其將李忠勇所殺劍南悉平——窗口双断言各全快照恰一；嚴武九处四卷闭域只档扫不挪用；对照判决非史实因果）' AS locator, '謂之曰：「周明府可去矣。」……吐蕃曰：「明府既不降，宜斂城中財相贈，吾當退。」……癸巳，劍南兵馬使徐知道反，以兵守要害，拒嚴武，武不得進。……己未，徐知道為其將李忠勇所殺，劍南悉平。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-214-world' AS claim_id, 'source-dushi-xiangzhu-05' AS source_id, '《杜詩詳註》卷四（清仇兆鰲注——注源复用零新建）·称谓注「明府本謂太守唐直屬縣令矣」全史部恰一首入册；其条目锚「九日楊奉先㑹白水崔明府」系另首杜诗题——崔明府三字全史部恰在此一处：称谓只登账不考其人；本诗诗面语此注无涉零引）' AS locator, '{{SK anchor|九日楊奉先㑹白水崔明府}}……明府本謂太守唐直屬縣令矣' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-214-person' AS claim_id, 'source-jiutangshu-dufu' AS source_id, '卷一百九十下·杜甫传两段（褊躁登床段：醉登武之牀瞪視武曰嚴挺之乃有此兒——褊躁無器度/醉登武之牀/武雖急暴各恰一、嚴挺之语恰二恰分两书各引其面——首入册；浣花里草堂段：種竹植樹結廬枕江與田夫野老相狎——浣花/田夫野老各恰一首入册：客至的草堂登记在此段传内；严武奏段在册四迁移零重开本迁移不引；传次序非纪年不铸年代）' AS locator, '甫性褊躁無器度，恃恩放恣，甞慿醉登武之牀瞪視武曰：「嚴挺之乃有此兒！」武雖急暴，不以為忤。……甫於成都浣花里種竹植樹，結廬枕江，縱酒嘯詠，與田夫野老相狎，蕩無拘檢，嚴武過之，有時不冠，其傲誕如此。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-214-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, '卷二百一·文藝上·杜甫传登床段另一形+赞两段（「而性褊躁傲誕，嘗醉登武床，瞪視曰…武亦暴猛，外若不為忤，中銜之」——与旧唐書段同事两形：无「之」床/无「武」瞪視曰/「中銜之」对「不以為忤」——各恰一首入册只登不裁；「嚴挺之乃有此兒」全史部恰二恰分两书各引其面；「至甫，渾涵汪茫…沾丐後人多矣」+「故元稹謂：「詩人以來，未有如子美者。」」——各恰一首入册：史臣定语与其转引元稹语的在册面；不挪用为本诗证明）' AS locator, '而性褊躁傲誕，嘗醉登武床，瞪視曰：「嚴挺之乃有此兒！」武亦暴猛，外若不為忤，中銜之。……至甫，渾涵汪茫，千匯萬狀，兼古今而有之，它人不足，甫乃厭餘，殘膏賸馥，沾丐後人多矣。……故元稹謂：「詩人以來，未有如子美者。」' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（八句七律 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-214-scene' AS background_id, 'text-work-t300-214-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-214-scene' AS background_id, 'text-work-t300-214-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-214-city' AS background_id, 'text-work-t300-214-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-214-city' AS background_id, 'text-work-t300-214-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-214-world' AS background_id, 'text-work-t300-214-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-214-world' AS background_id, 'text-work-t300-214-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-214-person' AS background_id, 'text-work-t300-214-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-214-person' AS background_id, 'text-work-t300-214-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 81, 'Du Fu''s "A Guest Arrives" (work-t300-214) background layers (stage-D poem 62; seven-character regulated verse, eight lines, 2/2/2/2): dating verdict fifty-six, no dating minted -- the Tongjian only establishes the world (the Jianan rebellion of Baoying 1, 762, and two uses of the honorific 明府, all under machine-asserted year-heading windows). THREE-FACE VARIANT WITNESS, first of its series: this poem lives on three faces -- the stored face (V018, eight lines) reads 羣/爲/餐/餘桮; the imperial volume face (vol226, three physical lines) reads 羣/爲/餐/餘杯; the anthology wiki page reads 群/為/飧/餘杯. THE STORED FACE IS THE SELECTION-JSON FACE, first instance paired with V080''s volume-face reading: the stored 桮 exists on neither other face (vol226 has zero 桮), and the generator asserts stored-pairs == selection-json paragraphs verbatim, volume lines 1/2 == stored join verbatim, final line differing in exactly the single character 杯/桮. Face-diff ledger computed at generation: stored-vs-volume = 1, stored-vs-anthology = 4, volume-vs-anthology = 3. V018''s fold note registers only 桮/杯 -- the 盤飧/盤餐 divergence is outside its ledger; registered, its KNOWN text claim untouched and un-reopened. The anthology page carries zero {{另}}/{{*}} markers (whole-page machine assertion) -- naked divergences, registered not adjudicated. The anchor''s live face "==[[客至（喜崔明府相過）]]==" (with link and brackets) is quoted verbatim; V018''s bracket-dropped register wording stays closed. NEW SOURCE: exactly one -- source-ws-t300-214; the 226 volume source is reused for the second time; the Du-shi xiangzhu commentary source is reused. Page form on the 320-page baseline: an UNRATED page (notes hangs only {{唐詩三百首}}, no Textquality anywhere -- closed set of 37 including this one, pairing with V080''s 50%-self-rated page into two states); a {{Other uses}} disambiguation hatnote naming a same-titled poem by 宦儒章 (closed set of 18, first cite); {{VH1|}}+{{Vtext|}} twin shells (closed set of 24, identical page sets asserted); the three-line category footer (simplified 34 / seven-character 38 / Du Fu 7 -- curator action, not upgraded, V048); 蓬門 on exactly two pages (counted only). WORLD: same-character-two-realms, twenty-sixth shape -- the Tongjian uses 明府 exactly twice, both for county magistrates (周明府 under Yongchang 1; the Tibetan appeal to Jia Shixun under Kaiyuan 15), while the poem''s title wears it as a doorplate; the xiangzhu note "明府本謂太守唐直屬縣令矣" enters first (its host entry 九日楊奉先㑹白水崔明府 is a different Du Fu poem -- the name 崔明府 appears exactly once in the history snapshot; the title-holder is registered, never identified). Jianan arms: "the Jianan commander Xu Zhidao rebelled, holding the passes against Yan Wu, who could not advance" and "Xu Zhidao was killed by his own officer Li Zhongyong; Jianan was entirely pacified" (both unique, both under the Baoying-1 window); Yan Wu himself appears nine times across four Tongjian volumes (filed, never borrowed as proof). Poem words zero across the Tongjian; 喜崔 occurs once (a birthplace of Cui Renshi -- counted only, never quoted). PERSON: never-cited biography segments enter first -- old Tangshu "Fu was temperamental and narrow... once drunk he climbed Yan Wu''s bed, glaring: ‘Such a son of Yan Tingzhi!’ Wu, though impetuous, took no offense" and "Fu, in the Huanhua ward of Chengdu, planted bamboo and trees, built his hut against the river, sang drinking with field-elders and old farmers" (each needle exactly once; the thatched hut of this poem stands inside that biography passage); the new Tangshu records the same bed anecdote in a second shape -- "temperamental, arrogant and reckless... once drunk he climbed Wu''s bed (without the particle), glared (without naming Wu): the same quote; Wu too was violent, outwardly unoffended, inwardly nursing it" (褊躁傲誕/醉登武床/瞪視曰/武亦暴猛/中銜之 each exactly once; the quoted line itself occurs exactly twice in the whole history snapshot, once per history -- same event two shapes, registered not adjudicated); new Tangshu eulogy "arriving at Fu, vast and brimming... his leftovers nourished later ages" plus "hence Yuan Zhen said: since poets were, none has been like Zimei" (each exactly once). Climbing Wu''s bed and calling the neighbor-old over the hedge are two strokes of one传主 -- registered, not adjudicated; the Yan-Wu memorial segment cited by V016/V022/V023/V024 stays closed and unquoted. V018''s anchor-based authorship claim (LIKELY) stays closed; KNOWN zero honestly recorded (thirty-seventh instance); body use-ceiling twenty-ninth instance -- V018''s punctuated excerpt stays first and un-reopened.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 81);
COMMIT;
