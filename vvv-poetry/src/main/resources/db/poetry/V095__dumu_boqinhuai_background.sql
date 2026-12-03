-- V095：杜牧《泊秦淮》(work-t300-074) 四层背景（阶段 D 第 76 首·两面源账与本传零锚）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052、V053、V055–V094 已执行
--       （work-t300-074 与其 text-work-t300-074-ws 四行（version_code=ws-raw——V018 立此诗正文走
--       **卷面路**：底本 全唐詩/卷523（维基文库录入本），锚点「===泊秦淮===」；存储四行=选本 json
--       两联拆分=**vol523 卷面两行逐字全同**（生成断言——零校记账：页面 {{另|}} 零枚，无剥记可剥——
--       V090/V091/V094 同型）；claim-t300-074-text 之 KNOWN 句读式「煙籠寒水月籠沙，……隔江猶唱後庭花。」
--       在册零重开不碰；claim-t300-074-author 之 LIKELY 自认（锚点未含署名）零重开不碰；
--       source-quantangshi-523（V018 立）、source-zizhi-tongjian-events（V015 立）、
--       source-xintangshu-wenyi（V016 立——品目/阿房宮两面之本）都是既有行——**本迁移恰新建
--       source-ws-t300-074 一枚**（V082/V084/V085/V086/V087/V088 同型第七枚——选本页此前无源；
--       audit 断言本文件恰一枚 poetry_source INSERT、回滚恰删此一枚、复用三枚零删除）；
--       person-tang-du-mu（V018 挂名）；判例在册句（V018 诸首句读式、V087 可憐故國三千里面、
--       V090–V094 岑面/寒食窗/卢纶传面/张九齡窗——只对照不重开）。
--
-- 数据源（可复现）：emit_v095.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/泊秦淮.txt（<poem> 联行 　　 分隔面存原样·{{另|}} 零枚；页头十行含「| times
--   = 唐」域空首引+notes 行 {{唐詩三百首}}{{Textquality|75%}} 连排+「| edition= yes」行 18 页闭域；
--   category 四行块——**ws 全库恰仅此页**（七絕 42/懷古 10/千家 26 页闭域）；{{VH1|}} 24 页闭域+
--   {{VtextStart}} 四行面只登记）；全唐詩快照卷523（锚「===泊秦淮===」qts-wide 恰一+本诗正文面——
--   **V018 立正文即此锚（卷面路）——复用**；json 两联=卷面两行逐字全同断言）+选本 json（第 74 首
--   題/作者/两联）+V018 存储面重建（四行=json 拆分=卷面全同断言）+fetch.log（卷523 6824 chars 在册
--   凭证只断言不入引）+通鑑 75 卷（**两通鉴窗口**：tj-192 貞觀論樂「御史大夫杜淹曰：「齊之將亡，作
--   《伴侶曲》，陳之將亡，作《玉樹後庭花》」…太宗「悲喜在人心，非由樂也」」全快照恰一·域空首引·
--   窗口断言；tj-247 會昌四年「黃州刺史杜牧上李德裕書…多致敗亡。」全快照恰一·域空首引·窗口断言；
--   tj-243 制科/tj-244《罪言》/tj-248《丹遺愛碑》三面只登不引（窗口断言不满足——诚实记账）；
--   「後庭花」tj1/hist1/qts4、「秦淮」tj0/hist0/qts3、「亡國恨」qts1/tj0/hist0、「叔寶」tj3 皆秦叔寶
--   面（「陳叔寶」三库全零——跨域消歧）、「杜牧」tj4 拆账断言）+史部 14 文件（**本传零锚断言**：
--   快照无「==杜牧==」锚——新唐書无杜牧本传；**品目面入引**：xts-卷201「譎怪則李賀、杜牧、李商隱，
--   皆卓然以所長為一世冠，其可尚已。」全hist恰一·域空首引；**阿房宮赋面入引**：xts-卷203「乃杜牧
--   所賦阿房宮，辭既警拔，而武陵音吐鴻暢，坐客大驚。」全hist恰一·域空首引——「阿房宮」qts/tj 全零
--   消歧断言；xts-119 評白居易面/qss-03 張公子面/qss-03 萬人敵面/qss-05 望昭陵面只登不引——卷119
--   不在文藝源域、qss-03/05 非卷04 源域）+全唐詩负证（净句四针通鑑/史部全零而 qts 各恰一——两制）+
--   既有迁移引文域逐句查重——在册零重开、复用源在册前提全部生成时断言。**系年第七十次判决**：
--   两通鉴窗口只立该段纪年（后世语境面/本人际遇面与本诗语境不相连）——零铸造不变量——不主张本诗
--   作于任何年。
--
-- 做：恰一枚新建 source（source-ws-t300-074——ANTHOLOGY_PAGE/PENDING/MEDIUM）+4 BACKGROUND
--   content/claim/background + 5 组逐字引用（SCENE 双源：选本页 <poem> 面+卷523 正文面）+
--   4 background_line（七绝四句 **1/1/1/1**：scene→1 city→2 world→3 person→4，
--   绑 text-work-t300-074-ws 的 4 行）+ 不碰 poetry_text_line。
-- 不做：**不再新建其他 source**（audit 断言恰一枚、回滚恰删一枚；复用三枚绝不删）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「本传在史部无锚、卷119/qss 面有文无源、通鑑三面对不上窗口」）：
--   * **两面源账**：V018 走卷面（quantangshi-523），本次补立选本页源（ws-t300-074）——同一首诗
--     两代迁移各立一源是账，不是重复（引文 claim 各异）；三面排面（存储/json 拆分/卷面逐字全同；
--     选本页 　　 分隔形净文全同）只登记不裁决谁「更对」；
--   * **净句全零只在通鑑/史部**：qts 各恰一（卷面在）——与 V094 全零对照，两制并行；
--   * **类目即类目**：四行块/千家詩/懷古詩/三百首标记/edition 行全是整理者动作——不升格（V048）；
--   * **两通鉴窗口只立该段纪年**：貞觀論樂是本诗曲名在后世语境的通鑑唯一面（627 年之议不是本诗的
--     本事）；會昌四年上书是杜牧本人际遇面（不是本诗的作年）——宁对照不并读；tj-243/244/248 诸面
--     虽在通鑑，但该三卷年题结构不满足窗口断言——宁登不引（诚实记账）；
--   * **无源即不引**：xts-119（卷119 不在文藝源域）、qss-03/05（非卷04 源域）四面只登账不入引；
--   * 「通鉴无名/净句全零」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第五十一例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014–V018/V020–V027/V029/V032/V033/V035/V039/V042/V047–V049/V052/V053/V055–V094
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 94，不含 95
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-074-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-523','source-zizhi-tongjian-events',
--          'source-xintangshu-wenyi','source-ws-t300-074');             -- 前三各恰一行（复用），ws-074 空
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-074-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-074-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-074';                                  -- 4（1/1/1/1 绑四行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-074-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id IN ('source-quantangshi-523',
--          'source-zizhi-tongjian-events','source-xintangshu-wenyi',
--          'source-ws-t300-074');                                       -- 各恰 1（ws-074 本次新建）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-074'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-074';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-074-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V095_rollback.sql（按 id 全枚举删除；**source 恰删新建一枚**——source-ws-t300-074
--   本迁移所立；quantangshi-523/tongjian-events/xintangshu-wenyi 系 V018/V015/V016 所立——绝不删；
--   work-t300-074 本体与其 text_line 4 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. 恰新建 source 一枚（V088 同型第七枚：V018 走卷面路，选本页此前无源） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-ws-t300-074' AS id, '维基文库《唐詩三百首》页面：泊秦淮' AS title, NULL AS author, '全唐詩' AS edition, 'https://zh.wikisource.org/wiki/泊秦淮.txt' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v095.py 对 /tmp/src-dl 快照逐字定位。此诗 V018 立正文用的是《御定全唐詩》卷523（source-quantangshi-523，version_code vol-raw，锚点「===泊秦淮===」）——三面账：存储面（=选本 json 两联拆分）与 vol523 卷面两行**逐字全同**断言；选本页 <poem> 面是**联行 　　 分隔形**（净文全同·分隔异形只登记）；页面另有 {{VtextStart}} 四行无标点面（只登记不入引）。页头 notes 行 {{唐詩三百首}}{{Textquality|75%}} 连排+「| edition= yes」行（18 页闭域）、category 四行块（ws 全库恰仅此页）、{{VH1|}}（24 页闭域）——整理者动作只登记。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-074-scene' AS id, 'BACKGROUND' AS entity_type, '074-scene' AS slug, '眼前：三面排面与零校记' AS title, '四层处境背景（阶段 D 第 76 首·七绝四句 **1/1/1/1 每层一句**——V086/V087/V088 同形制谱系）；史实句均有逐字引证；系年第七十次判决（两通鉴窗口只立该段纪年——貞觀論樂/會昌四年上书——皆后世语境面/本人际遇面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**两面源账（V088 对偶面）**：source-quantangshi-523（V018 立·锚「===泊秦淮===」）复用+**恰新建 source-ws-t300-074 一枚**（V082/84/85/86/87/88 同型第七枚·audit 断言 INSERT 恰一枚/回滚恰删一枚）；**零校记账+三面排面**（全页 {{另|}} 零枚·存储=json 两联拆分=vol523 卷面两行逐字全同·选本页 <poem> 联行 　　 分隔形净文全同只登记·{{VtextStart}} 四行面只登记）；**净句四针通鑑/史部全零而 qts 各恰一**（与 V094 全零对照成两制）；**两通鉴窗口**（tj-192 貞觀論樂——本诗曲名通鑑唯一面+tj-247 會昌四年杜牧上书——各恰一·域空首引·tj-243/244/248 只登不引诚实记账·後庭花 tj1/hist1/qts4·秦淮 tj0/hist0/qts3·亡國恨 qts1·叔寶 tj3 皆秦叔寶面 陳叔寶全零跨域消歧拆账）；**本传零锚+两张旁及面**（快照无 ==杜牧== 本传锚断言·卷201 品目面+卷203 阿房宮赋面入引（复用 xintangshu-wenyi 域内·阿房宮 qts/tj 全零消歧）·xts-119/qss-03/qss-05 面只登不引——无源即不引·V018 署名 LIKELY 自认零重开）；正文第二引第四十三例零重开；KNOWN 零如实记录第五十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-074-city' AS id, 'BACKGROUND' AS entity_type, '074-city' AS slug, '这座城：卷面与选本页两面源' AS title, '四层处境背景（阶段 D 第 76 首·七绝四句 **1/1/1/1 每层一句**——V086/V087/V088 同形制谱系）；史实句均有逐字引证；系年第七十次判决（两通鉴窗口只立该段纪年——貞觀論樂/會昌四年上书——皆后世语境面/本人际遇面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**两面源账（V088 对偶面）**：source-quantangshi-523（V018 立·锚「===泊秦淮===」）复用+**恰新建 source-ws-t300-074 一枚**（V082/84/85/86/87/88 同型第七枚·audit 断言 INSERT 恰一枚/回滚恰删一枚）；**零校记账+三面排面**（全页 {{另|}} 零枚·存储=json 两联拆分=vol523 卷面两行逐字全同·选本页 <poem> 联行 　　 分隔形净文全同只登记·{{VtextStart}} 四行面只登记）；**净句四针通鑑/史部全零而 qts 各恰一**（与 V094 全零对照成两制）；**两通鉴窗口**（tj-192 貞觀論樂——本诗曲名通鑑唯一面+tj-247 會昌四年杜牧上书——各恰一·域空首引·tj-243/244/248 只登不引诚实记账·後庭花 tj1/hist1/qts4·秦淮 tj0/hist0/qts3·亡國恨 qts1·叔寶 tj3 皆秦叔寶面 陳叔寶全零跨域消歧拆账）；**本传零锚+两张旁及面**（快照无 ==杜牧== 本传锚断言·卷201 品目面+卷203 阿房宮赋面入引（复用 xintangshu-wenyi 域内·阿房宮 qts/tj 全零消歧）·xts-119/qss-03/qss-05 面只登不引——无源即不引·V018 署名 LIKELY 自认零重开）；正文第二引第四十三例零重开；KNOWN 零如实记录第五十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-074-world' AS id, 'BACKGROUND' AS entity_type, '074-world' AS slug, '这个天下：貞觀論樂與會昌上书' AS title, '四层处境背景（阶段 D 第 76 首·七绝四句 **1/1/1/1 每层一句**——V086/V087/V088 同形制谱系）；史实句均有逐字引证；系年第七十次判决（两通鉴窗口只立该段纪年——貞觀論樂/會昌四年上书——皆后世语境面/本人际遇面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**两面源账（V088 对偶面）**：source-quantangshi-523（V018 立·锚「===泊秦淮===」）复用+**恰新建 source-ws-t300-074 一枚**（V082/84/85/86/87/88 同型第七枚·audit 断言 INSERT 恰一枚/回滚恰删一枚）；**零校记账+三面排面**（全页 {{另|}} 零枚·存储=json 两联拆分=vol523 卷面两行逐字全同·选本页 <poem> 联行 　　 分隔形净文全同只登记·{{VtextStart}} 四行面只登记）；**净句四针通鑑/史部全零而 qts 各恰一**（与 V094 全零对照成两制）；**两通鉴窗口**（tj-192 貞觀論樂——本诗曲名通鑑唯一面+tj-247 會昌四年杜牧上书——各恰一·域空首引·tj-243/244/248 只登不引诚实记账·後庭花 tj1/hist1/qts4·秦淮 tj0/hist0/qts3·亡國恨 qts1·叔寶 tj3 皆秦叔寶面 陳叔寶全零跨域消歧拆账）；**本传零锚+两张旁及面**（快照无 ==杜牧== 本传锚断言·卷201 品目面+卷203 阿房宮赋面入引（复用 xintangshu-wenyi 域内·阿房宮 qts/tj 全零消歧）·xts-119/qss-03/qss-05 面只登不引——无源即不引·V018 署名 LIKELY 自认零重开）；正文第二引第四十三例零重开；KNOWN 零如实记录第五十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-074-person' AS id, 'BACKGROUND' AS entity_type, '074-person' AS slug, '这个人：无本传的两张旁及面' AS title, '四层处境背景（阶段 D 第 76 首·七绝四句 **1/1/1/1 每层一句**——V086/V087/V088 同形制谱系）；史实句均有逐字引证；系年第七十次判决（两通鉴窗口只立该段纪年——貞觀論樂/會昌四年上书——皆后世语境面/本人际遇面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**两面源账（V088 对偶面）**：source-quantangshi-523（V018 立·锚「===泊秦淮===」）复用+**恰新建 source-ws-t300-074 一枚**（V082/84/85/86/87/88 同型第七枚·audit 断言 INSERT 恰一枚/回滚恰删一枚）；**零校记账+三面排面**（全页 {{另|}} 零枚·存储=json 两联拆分=vol523 卷面两行逐字全同·选本页 <poem> 联行 　　 分隔形净文全同只登记·{{VtextStart}} 四行面只登记）；**净句四针通鑑/史部全零而 qts 各恰一**（与 V094 全零对照成两制）；**两通鉴窗口**（tj-192 貞觀論樂——本诗曲名通鑑唯一面+tj-247 會昌四年杜牧上书——各恰一·域空首引·tj-243/244/248 只登不引诚实记账·後庭花 tj1/hist1/qts4·秦淮 tj0/hist0/qts3·亡國恨 qts1·叔寶 tj3 皆秦叔寶面 陳叔寶全零跨域消歧拆账）；**本传零锚+两张旁及面**（快照无 ==杜牧== 本传锚断言·卷201 品目面+卷203 阿房宮赋面入引（复用 xintangshu-wenyi 域内·阿房宮 qts/tj 全零消歧）·xts-119/qss-03/qss-05 面只登不引——无源即不引·V018 署名 LIKELY 自认零重开）；正文第二引第四十三例零重开；KNOWN 零如实记录第五十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-074-scene' AS id, 'bg-074-scene' AS subject_id, 'context' AS property_key, '零校记账+三面账（V090/V091/V094 同型零校记）：全页 {{另|}} 零枚断言；存储面=选本 json 两联拆分=vol523 卷面两行逐字全同断言；选本页 <poem> 联行 　　 分隔形净文全同断言（分隔异形只登记）；净句四针通鑑/史部全零而 qts 各恰一断言（与 V094 全零成两制）；正文第二引第四十三例零重开（V018 句读式不重开断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-074-city' AS id, 'bg-074-city' AS subject_id, 'context' AS property_key, '两面源账（V088 对偶面）：source-quantangshi-523（V018 立·锚「===泊秦淮===」qts-wide 恰一断言）复用+**恰新建 source-ws-t300-074 一枚**（V082/84/85/86/87/88 同型第七枚·audit INSERT 恰一/回滚恰删一）；页头十行 times 行域空首引+notes {{唐詩三百首}}{{Textquality|75%}}（268/162 页闭域）+edition= yes 18 页闭域；category 四行块 ws 恰仅此页（七絕 42/懷古 10/千家 26 页闭域断言——整理者动作不升格 V048）；「泊秦淮」簇 qts2/ws4/tj0/hist0 拆账断言' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-074-world' AS id, 'bg-074-world' AS subject_id, 'context' AS property_key, '**两通鉴窗口**：W1 tj-192 貞觀論樂杜淹面+太宗「悲喜在人心」对答（本诗曲名通鑑唯一面——全快照恰一·域空首引·窗口断言）+ W2 tj-247 會昌四年杜牧上李德裕書（全快照恰一·域空首引·窗口断言）；tj-243/244/248 只登不引（窗口断言不满足——诚实记账）；「後庭花」tj1/hist1/qts4+「秦淮」tj0/hist0/qts3+「亡國恨」qts1/tj0/hist0+「叔寶」tj3 皆秦叔寶面（陳叔寶全零——跨域消歧断言）拆账；净句四针通鑑/史部全零；系年第七十次判决两窗口只立该段纪年（后世语境面/本人际遇面与本诗不相连）——零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-074-person' AS id, 'bg-074-person' AS subject_id, 'context' AS property_key, '**本传零锚+两面入引**：快照无杜牧本传锚断言（==杜牧==0——新唐書无本传）；卷201 品目面+卷203 阿房宮赋面入引（各全hist恰一·域空首引·复用 source-xintangshu-wenyi 域内）；「阿房宮」qts/tj 全零消歧断言；xts-119 評白居易面+qss-03/05 三面只登不引（无源即不引——诚实边界）；「杜牧」tj4/hist6 拆账；V018 署名 LIKELY 自认零重开；**恰新建 source 一枚**（ws-t300-074）+复用三枚（quantangshi-523/tongjian-events/xintangshu-wenyi）——audit 恰一 INSERT/回滚恰删一/复用零删除；KNOWN 零如实记录第五十一例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-074-scene' AS subject_id, 'context' AS property_key, 'claim-bg-074-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-074-city' AS subject_id, 'context' AS property_key, 'claim-bg-074-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-074-world' AS subject_id, 'context' AS property_key, 'claim-bg-074-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-074-person' AS subject_id, 'context' AS property_key, 'claim-bg-074-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-074-scene' AS id, 'work-t300-074' AS work_id, 'SCENE' AS layer, '**零校记账+三面账（V090/V091/V094 同型零校记）**：全页 {{另|}} **零枚**断言。存储面（V018 四行句读式）=选本 json 两联拆分=**vol523 卷面两行逐字全同**断言；选本页 <poem> 面是**联行 　　 分隔形**（净文全同·分隔异形只登记——同一首诗在同一快照的三种排面）。净句四针通鑑/史部**全零**断言而 qts 各恰一（只此卷面）——与 V094「海上生明月」三库全零对照成**两制**：此诗在卷面有面、在通鑑史部无面。**正文第二引第四十三例**：V018 句读式「煙籠寒水月籠沙，……隔江猶唱後庭花。」一引在先零重开硬断言——本迁移引存原样整面，句读式不再入引。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-074-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-074-city' AS id, 'work-t300-074' AS work_id, 'CITY' AS layer, '**两面源账（V088 对偶面）**：此诗 V018 立正文走**卷面**（source-quantangshi-523 V018 已立·锚「===泊秦淮===」qts-wide 恰一断言），**选本页源未立**——本迁移**恰新建 source-ws-t300-074 一枚**（V082/V084/V085/V086/V087/V088 同型第七枚·audit 断言 INSERT 恰一枚/回滚恰删一枚），与 V094 等零新建成两制并立。页头十行含「| times    = 唐」域空首引；notes 行 {{唐詩三百首}}+{{Textquality|75%}} 连排一枚（268 页闭域/75% 162 页闭域）；「| edition= yes」行 18 页闭域；category 四行块**ws 全库恰仅此页**（七言絕句 42 页/懷古詩 10 页/千家詩 26 页闭域断言）——类目与标记是整理者动作（非史料声明、不升格 V048）；「泊秦淮」题面簇 qts=2（锚+句）/ws=4（title 行+VH1+Vtext 行+<poem>）/tj=hist=0 拆账。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-074-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-074-world' AS id, 'work-t300-074' AS work_id, 'WORLD' AS layer, '**两通鉴窗口（曲名面与本人面）**：W1 tj-192 貞觀君臣論樂——杜淹「齊之將亡，作《伴侶曲》，陳之將亡，作《玉樹後庭花》」+太宗「悲喜在人心，非由樂也」（本诗曲名在后世语境的**通鑑唯一面**——全快照恰一·域空首引·窗口断言）；W2 tj-247 會昌四年「黃州刺史杜牧上李德裕書」（杜牧本人政论面——全快照恰一·域空首引·窗口断言）。tj-243 制科面/tj-244《罪言》面/tj-248《丹遺愛碑》面**只登不引**（该三卷年题结构不满足窗口断言——诚实记账）；「後庭花」tj1/hist1（xts-119 合生論「陳滅，有《玉樹後庭花》…皆亡國之音」面——无源域只登）/qts4、「秦淮」tj0/hist0/qts3、「亡國恨」qts1/tj0/hist0、「叔寶」tj3 **皆秦叔寶面**（「陳叔寶」三库全零——跨域消歧断言）拆账。净句四针通鑑/史部全零。**系年第七十次判决**：两窗口只立该段纪年（貞觀論樂/會昌四年上书——皆后世语境面/本人际遇面，与本诗语境不相连）——**零铸造不变量**——不主张本诗作于任何年。' AS body_text, 'SENIOR' AS audience, 'claim-bg-074-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-074-person' AS id, 'work-t300-074' AS work_id, 'PERSON' AS layer, '**本传零锚+两面入引**：快照十四史文件**无杜牧本传锚**断言（「==杜牧==」=0——杜牧在新唐書无本传，只有旁及面；无锚即无锚）。入引两面全在复用源 source-xintangshu-wenyi（V016 立·文藝卷201–203）域内：①卷201 文学史品目面「譎怪則李賀、杜牧、李商隱，皆卓然以所長為一世冠」（全hist恰一·域空首引）；②卷203 吴武陵献赋故事面「乃杜牧所賦阿房宮，辭既警拔」（全hist恰一·域空首引——「阿房宮」qts/tj 全零断言：赋名面只在此史面）。xts-119「而杜牧謂：「纖豔不逞…」」評白居易面、qss-03「張公子」/「萬人敵」引句面、qss-05「樂游原上望昭陵」面**只登不引**——卷119 不在文藝源域、qss-03/05 非卷04 源域：**无源即不引**（诚实边界）。「杜牧」tj4/hist6 拆账。V018 署名 claim 挂 LIKELY（锚点未含署名之自认）零重开。**恰新建 source 一枚**（source-ws-t300-074）+复用三枚：source-quantangshi-523（V018 立）/source-zizhi-tongjian-events（V015 立）/source-xintangshu-wenyi（V016 立）——audit 断言本文件恰一枚 source INSERT、回滚恰删此一枚、复用三枚零删除。**KNOWN 零如实记录第五十一例**（audit 反向断言；V018 本诗 text claim 之 KNOWN 在册零重开不碰）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-074-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 双源：选本页 <poem> 面+卷523 正文面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-074-scene' AS claim_id, 'source-ws-t300-074' AS source_id, '选本页 <poem> 联行面存原样（　　 分隔形——**零校记账**·全页 {{另|}} 零枚断言在生成段；V018 句读式零重开不碰；本源本迁移新建——恰新建一枚 V088 同型第七枚）' AS locator, '<poem>
煙籠寒水月籠沙　　夜泊秦淮近酒家
商女不知亡國恨　　隔江猶唱後庭花
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-074-scene' AS claim_id, 'source-quantangshi-523' AS source_id, '全唐詩卷523 本诗正文面（锚「===泊秦淮===」+<poem> 存原样整面——V018 立正文即此锚（卷面路），本次引存原样面，句读式不重开；卷面两行=json 两联逐字全同断言在生成段；本源 V018 已立——复用零新建）' AS locator, '===泊秦淮===
<poem>
煙籠寒水月籠沙，夜泊秦淮近酒家。
商女不知亡國恨，隔江猶唱後庭花。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-074-city' AS claim_id, 'source-ws-t300-074' AS source_id, '页头 header 十行（times 行域空首引/notes 行 {{唐詩三百首}}{{Textquality|75%}} 连排/edition= yes 行——整行域空首引）+category 四行块（**四行块 ws 全库恰仅此页**——七絕 42/懷古 10/千家 26 页闭域断言：整理者动作非史料声明、不升格 V048；题面簇拆账在生成段）' AS locator, '{{header
| title    = 泊秦淮
| section  = 
| times    = 唐
| author   = 杜牧
| previous = 
| next     = 
| notes    = {{唐詩三百首}}{{Textquality|75%}}
| edition= yes……[[Category:唐詩]]
[[Category:七言絕句]]
[[Category:懷古詩]]
[[Category:千家詩]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-074-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '两通鉴窗口：貞觀君臣論樂（杜淹「陳之將亡，作《玉樹後庭花》」+太宗「悲喜在人心，非由樂也」——本诗曲名通鑑唯一面·全快照恰一·域空首引·窗口断言）……會昌四年杜牧上李德裕書（本人政论面·全快照恰一·域空首引·窗口断言）；tj-243/244/248 只登不引（窗口断言不满足——诚实记账）；後庭花/秦淮/亡國恨/叔寶消歧拆账；零铸造不变量' AS locator, '御史大夫杜淹曰：「齊之將亡，作《伴侶曲》，陳之將亡，作《玉樹後庭花》，其聲哀思，行路聞之皆悲泣，何得言治之隆替不在樂也！」上曰：「不然。夫樂能感人，故樂者聞之則喜，憂者聞之則悲，悲喜在人心，非由樂也。……黃州刺史杜牧上李德裕書，自言：「嘗問淮西將董重制以三州之眾四歲不破之由，重質以為由朝廷徵兵太雜，客軍數少，既不能自成一軍，事須貼付地主。勢贏力弱，心志不一，多致敗亡。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-074-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, '新唐書卷201 品目面「譎怪則李賀、杜牧、李商隱」……卷203 武陵獻賦面「乃杜牧所賦阿房宮」——各全hist恰一·域空首引；本传零锚断言+xts-119/qss 三面只登不引（无源即不引）在生成段；本源 V016 已立——复用零新建' AS locator, '譎怪則李賀、杜牧、李商隱，皆卓然以所長為一世冠，其可尚已。……乃杜牧所賦阿房宮，辭既警拔，而武陵音吐鴻暢，坐客大驚。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七绝四句 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-074-scene' AS background_id, 'text-work-t300-074-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-074-city' AS background_id, 'text-work-t300-074-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-074-world' AS background_id, 'text-work-t300-074-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-074-person' AS background_id, 'text-work-t300-074-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 95, 'Du Mu''s "Mooring on the Qinhuai" (work-t300-074) background layers (stage-D poem 76; seven-character quatrain, four lines, bgline mapping 1/1/1/1 — same lineage as V086/V087/V088). Dating verdict seventieth: the two Tongjian windows establish only their own segments'' chronology (Zhenguan court debate on music — the poem''s tune name''s only Tongjian face; Huichang 4th year — Du Mu''s own memorial to Li Deyu) — later-context / personal-career faces, unconnected to the poem — zero minting, no claim about the poem''s date. NEW SOURCE, exactly ONE: source-ws-t300-074 (seventh instance of the V082/V084/V085/V086/V087/V088 type — the dual of the zero-new-source regime: V018 established this poem''s text from the volume face, source-quantangshi-523, so the anthology page had no source until now); rollback deletes exactly it; the three reused sources (quantangshi-523 V018, tongjian-events V015, xintangshu-wenyi V016) are never deleted. ZERO-COLLATION + three-layout ledger: no {{另|}} markers (asserted); stored lines = selection-json couplets = vol523 volume face byte-identical (asserted); the page <poem> face is the couplet-line form with ideographic-space separators (same net text — registered as a layout variant, not merged); {{VtextStart}} four-line unpunctuated face registered only. The 4 net-sentence needles are zero in Tongjian/histories yet exactly once in Quanshi (the volume face only) — a two-regime contrast with V094''s all-zero famous line. PERSON: NO own-biography anchor in the 14 snapshot history files (asserted — Du Mu has no biography in the New Tang Book, only side mentions) — two quoted side faces inside the reused xintangshu-wenyi domain: the genre catalogue ("the quirkly-eccentric: Li He, Du Mu, Li Shangyin") and the Wu Wuling offering-story citing the Epang Palace rhapsody (阿房宮 zero in Quanshi/Tongjian — cross-domain disambiguation asserted); the xts-119 verdict on Bai Juyi and the three Du-commentator faces are ledgered but NOT quoted (their volumes fall outside established source domains — no source, no quote). tj-243/244/248 person faces ledgered but NOT quoted (window assertion fails — honest bookkeeping). KNOWN zero honestly recorded (fifty-first instance); body use-ceiling forty-third instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 95);
COMMIT;
