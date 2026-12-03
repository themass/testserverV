-- V101：韋莊《臺城》(work-t300-037) 四层背景（阶段 D 第 82 首·页注自证异题判例·恰新建一枚 source）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V100 已执行
--       （work-t300-037 与其 text-work-t300-037-ws 四行（version_code=vol-raw——V018 立此诗走**卷面路**：
--       source-quantangshi-697（V018 立·锚点「===臺城===」）与四行同立；存储四行与 vol697 卷面**去行逐字
--       全同**断言=选本 json 两联断言（生成时硬断言）；claim-t300-037-text 之 KNOWN 句读式「江雨霏霏江草
--       齊，……依舊煙籠十里堤。」在册零重开不碰；source-dushi-xiangzhu-05（V025 立——复用臺城陷注面）、
--       source-zizhi-tongjian-events（V015 立——复用韋莊两面）既有；
--       **source-ws-t300-037 未立——本迁移恰新建一枚**（页面路补立——V100 的镜像）；
--       person-tang-wei-zhuang（V018 挂名 LIKELY）；判例在册句（V018 诸首句读式含本诗与 036《金陵圖》、
--       V015 本紀馬嵬段、V024 西川不救面、V029 宋之問诸面、V031/V038 名位圈两面、V033 辨面、V041 两面、
--       V047 三面、V065 綠珠怨面、V076 王之渙编者附记面、V087、V089 輪臺城頭面、V090–V100 诸面——只对照
--       不重开）。
--
-- 数据源（可复现）：emit_v101.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/金陵圖.txt（**二首并页**面：{{*|二首}} ws 恰一断言·notes 案面自证异题「惟題作《臺城》」恰一
--   断言·from/from2/from3 三集源账·诗二末句「十里隄」裸面变体·{{另|}} 零枚·类目三行块含懷古詩）+
--   全唐詩快照卷697（===臺城=== 卷面标点面恰一与存储去行全同断言·卷头四庫薈要册账·==韋莊（三）== 编次锚；
--   **vol696 不在快照**断链如实断言）+卷695（==韋莊（一）== 只登）+V018 存储面重建（四行=卷面去行全同=
--   json 两联断言；036 存储誰謂面拆账）+fetch.log（695/697 在册行只断言不入引）+通鑑 75 卷（**天復韋莊
--   判官入貢面** window 天復断言；**天祐掌書記為建謀面** window 天祐断言；六朝恰一悰面只登）+史部 14 文件
--   （xts-卷190「欲治臺城為府」域空无源即不引只登；qss-卷05 臺城陷注面复用 xiangzhu-05；「韋莊」hist 全零
--   断言）+全唐詩负证（十里隄 qts 零·十里堤 qts 恰一/ws 零·{{*|二首}} qts 零）+既有迁移引文域逐句查重——
--   在册零重开、复用源在册前提全部生成时断言。**系年第七十六次判决**：本诗零窗口立年——身历两案可系天復/
--   天祐而本诗无可系——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 6 组逐字引用（SCENE 两源：页面第二读面+卷面存储面；CITY 两源：
--   页面形制+卷头册账；WORLD 一源：仇注臺城陷注面；PERSON 一源：通鑑韋莊两面）+ 4 background_line
--   （七绝四行 **1/1/1/1**：scene→1 city→2 world→3 person→4，绑 text-work-t300-037-ws 的 4 行）
--   + **恰一枚新建 source**（source-ws-t300-037）+ 不碰 poetry_text_line。
-- 不做：**不新建其余 source**（audit 断言恰一枚、回滚恰删此枚；quantangshi-697/xiangzhu-05/tongjian-events
--   绝不删）；**不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「页面自证异题、两读并立不裁决、史以职不以传、缺卷如实断链」）：
--   * **异题由页注自证**：「惟題作《臺城》」是页面编者注原话——我们不考《才調集》，只登页注；
--   * **两读不裁决**：存储从卷面（堤），页面另成一读（隄）——各恰一断言在先，取舍得罪其一，故只照登；
--   * **三面对照不主张诗旨**：臺城的史书实物面/注家用事面/「六朝」语面都只立自身——说这首诗「咏」哪一件
--     都是铸造；
--   * **xts-190 域空而无源即不引**：不在 wenyi 201–203 覆盖内——只拆账不引文（引文跟着源走）；
--   * **vol696 断链如实**：快照缺卷，「（二）」面缺则缺——不假补不他引；
--   * **「韋莊 hist 全零/两传无传」严格限于本地快照**——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第五十七例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V100
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 100，不含 101
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-037-%';             -- 空
--   SELECT id FROM poetry_source WHERE id='source-ws-t300-037';         -- 空（一枚新建）
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-697','source-dushi-xiangzhu-05',
--          'source-zizhi-tongjian-events');                             -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-037-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-037-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-037';                                  -- 4（1/1/1/1 绑四行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-037-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id='source-ws-t300-037';   -- 恰 1（本迁移新建）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-037'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-037';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-037-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V101_rollback.sql（按 id 全枚举删除；**恰删 source-ws-t300-037 一枚**——本迁移唯一
--   新建；quantangshi-697 系 V018 所立、xiangzhu-05 系 V025 所立、tongjian-events 系 V015 所立——绝不删；
--   work-t300-037 本体与其 text_line 4 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：恰新建一枚（卷面路之页面源补立——V100 的镜像） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-ws-t300-037' AS id, '维基文库《唐詩三百首》页面：金陵圖' AS title, NULL AS author, '全唐詩' AS edition, 'https://zh.wikisource.org/wiki/金陵圖.txt' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v101.py 对 /tmp/src-dl 快照逐字定位。此诗 V018 立正文走的是《全唐詩》卷697 **卷面路**（source-quantangshi-697 与四行同立，version_code vol-raw，锚点「===臺城===」）——本源承载的是**页面账**不是正文：本页是《金陵圖》二首并页面（{{*|二首}} ws 恰一断言），其诗二即本诗，末句作「依舊煙籠十里**隄**」——与卷面/存储「堤」成裸面异读（页面 {{另|}} 零枚——两读照登不裁决·V099 判例第二例）；页注自证异题「案…見于《才調集》，惟題作《臺城》」恰一断言（判例第一枚）。页头 from/from2/from3 三集源账+{{Textquality|50%}} 标注照登。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-037-scene' AS id, 'BACKGROUND' AS entity_type, '037-scene' AS slug, '眼前：四句与页面另一读的「隄」' AS title, '四层处境背景（阶段 D 第 82 首·七绝四行 **1/1/1/1**——V088/V095/V098/V099/V100 同形制谱系）；史实句均有逐字引证；**三面账+页面第二读照登（V099 判例第二例）**：存储四行=vol697 卷面标点面去行逐字全同断言=json 两联断言（V018 卷面路 source-quantangshi-697 复用·锚「===臺城===」恰一断言）；页面《金陵圖》**二首并页**（{{*|二首}} ws 恰一·qts 零断言）其诗二末句「依舊煙籠十里**隄**」裸面变体（隄 ws 恰一/qts 零·堤 qts 恰一/ws 零断言·页面 {{另|}} 零枚断言）——两读照登不裁决；036 誰謂/页面誰為 pair 只拆账不引断言；**恰新建一枚 source**（source-ws-t300-037——V018 走卷面路页面路无源——补立承载 title 并页标+三集源账 from/from2/from3 域空首引+notes **自证异题面**「案…見于《才調集》惟題作《臺城》」恰一断言（判例第一枚：异题账由页注自证）+vol697 卷头四庫薈要册账；50% 页 92/from2 页 31/times 页 111/懷古詩类目 10 页闭域断言——整理者动作不升格 V048）；**臺城三面对照**（xts-190 实物面域空无源即不引只登断言·仇注臺城陷面复用 xiangzhu-05 注家隶事非本诗用事断言·六朝 tj 恰一悰面无关只登拆账——各面只立自身不主张诗旨）；**系年第七十六次判决**（本诗零窗口立年——身历两案系天復/天祐而本诗无可系——零铸造不变量）；**史面在而传面零（谱系第五制）**（hist 韋莊全零断言·通鑑恰两面入引 window 天復/天祐各断言——入史以职不以传·与 V100 張旭有名无史恰成对偶；vol695「（一）」/vol697「（三）」编次锚各一·vol696 缺卷断链如实只登断言；韋莊 tj2/hist0/qts6/ws3 拆账）；正文第二引第四十九例零重开；KNOWN 零如实记录第五十七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-037-city' AS id, 'BACKGROUND' AS entity_type, '037-city' AS slug, '这座城：二首并页与页注自证异题' AS title, '四层处境背景（阶段 D 第 82 首·七绝四行 **1/1/1/1**——V088/V095/V098/V099/V100 同形制谱系）；史实句均有逐字引证；**三面账+页面第二读照登（V099 判例第二例）**：存储四行=vol697 卷面标点面去行逐字全同断言=json 两联断言（V018 卷面路 source-quantangshi-697 复用·锚「===臺城===」恰一断言）；页面《金陵圖》**二首并页**（{{*|二首}} ws 恰一·qts 零断言）其诗二末句「依舊煙籠十里**隄**」裸面变体（隄 ws 恰一/qts 零·堤 qts 恰一/ws 零断言·页面 {{另|}} 零枚断言）——两读照登不裁决；036 誰謂/页面誰為 pair 只拆账不引断言；**恰新建一枚 source**（source-ws-t300-037——V018 走卷面路页面路无源——补立承载 title 并页标+三集源账 from/from2/from3 域空首引+notes **自证异题面**「案…見于《才調集》惟題作《臺城》」恰一断言（判例第一枚：异题账由页注自证）+vol697 卷头四庫薈要册账；50% 页 92/from2 页 31/times 页 111/懷古詩类目 10 页闭域断言——整理者动作不升格 V048）；**臺城三面对照**（xts-190 实物面域空无源即不引只登断言·仇注臺城陷面复用 xiangzhu-05 注家隶事非本诗用事断言·六朝 tj 恰一悰面无关只登拆账——各面只立自身不主张诗旨）；**系年第七十六次判决**（本诗零窗口立年——身历两案系天復/天祐而本诗无可系——零铸造不变量）；**史面在而传面零（谱系第五制）**（hist 韋莊全零断言·通鑑恰两面入引 window 天復/天祐各断言——入史以职不以传·与 V100 張旭有名无史恰成对偶；vol695「（一）」/vol697「（三）」编次锚各一·vol696 缺卷断链如实只登断言；韋莊 tj2/hist0/qts6/ws3 拆账）；正文第二引第四十九例零重开；KNOWN 零如实记录第五十七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-037-world' AS id, 'BACKGROUND' AS entity_type, '037-world' AS slug, '这个天下：臺城的三张脸' AS title, '四层处境背景（阶段 D 第 82 首·七绝四行 **1/1/1/1**——V088/V095/V098/V099/V100 同形制谱系）；史实句均有逐字引证；**三面账+页面第二读照登（V099 判例第二例）**：存储四行=vol697 卷面标点面去行逐字全同断言=json 两联断言（V018 卷面路 source-quantangshi-697 复用·锚「===臺城===」恰一断言）；页面《金陵圖》**二首并页**（{{*|二首}} ws 恰一·qts 零断言）其诗二末句「依舊煙籠十里**隄**」裸面变体（隄 ws 恰一/qts 零·堤 qts 恰一/ws 零断言·页面 {{另|}} 零枚断言）——两读照登不裁决；036 誰謂/页面誰為 pair 只拆账不引断言；**恰新建一枚 source**（source-ws-t300-037——V018 走卷面路页面路无源——补立承载 title 并页标+三集源账 from/from2/from3 域空首引+notes **自证异题面**「案…見于《才調集》惟題作《臺城》」恰一断言（判例第一枚：异题账由页注自证）+vol697 卷头四庫薈要册账；50% 页 92/from2 页 31/times 页 111/懷古詩类目 10 页闭域断言——整理者动作不升格 V048）；**臺城三面对照**（xts-190 实物面域空无源即不引只登断言·仇注臺城陷面复用 xiangzhu-05 注家隶事非本诗用事断言·六朝 tj 恰一悰面无关只登拆账——各面只立自身不主张诗旨）；**系年第七十六次判决**（本诗零窗口立年——身历两案系天復/天祐而本诗无可系——零铸造不变量）；**史面在而传面零（谱系第五制）**（hist 韋莊全零断言·通鑑恰两面入引 window 天復/天祐各断言——入史以职不以传·与 V100 張旭有名无史恰成对偶；vol695「（一）」/vol697「（三）」编次锚各一·vol696 缺卷断链如实只登断言；韋莊 tj2/hist0/qts6/ws3 拆账）；正文第二引第四十九例零重开；KNOWN 零如实记录第五十七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-037-person' AS id, 'BACKGROUND' AS entity_type, '037-person' AS slug, '这个人：入通鑑而不入两唐书' AS title, '四层处境背景（阶段 D 第 82 首·七绝四行 **1/1/1/1**——V088/V095/V098/V099/V100 同形制谱系）；史实句均有逐字引证；**三面账+页面第二读照登（V099 判例第二例）**：存储四行=vol697 卷面标点面去行逐字全同断言=json 两联断言（V018 卷面路 source-quantangshi-697 复用·锚「===臺城===」恰一断言）；页面《金陵圖》**二首并页**（{{*|二首}} ws 恰一·qts 零断言）其诗二末句「依舊煙籠十里**隄**」裸面变体（隄 ws 恰一/qts 零·堤 qts 恰一/ws 零断言·页面 {{另|}} 零枚断言）——两读照登不裁决；036 誰謂/页面誰為 pair 只拆账不引断言；**恰新建一枚 source**（source-ws-t300-037——V018 走卷面路页面路无源——补立承载 title 并页标+三集源账 from/from2/from3 域空首引+notes **自证异题面**「案…見于《才調集》惟題作《臺城》」恰一断言（判例第一枚：异题账由页注自证）+vol697 卷头四庫薈要册账；50% 页 92/from2 页 31/times 页 111/懷古詩类目 10 页闭域断言——整理者动作不升格 V048）；**臺城三面对照**（xts-190 实物面域空无源即不引只登断言·仇注臺城陷面复用 xiangzhu-05 注家隶事非本诗用事断言·六朝 tj 恰一悰面无关只登拆账——各面只立自身不主张诗旨）；**系年第七十六次判决**（本诗零窗口立年——身历两案系天復/天祐而本诗无可系——零铸造不变量）；**史面在而传面零（谱系第五制）**（hist 韋莊全零断言·通鑑恰两面入引 window 天復/天祐各断言——入史以职不以传·与 V100 張旭有名无史恰成对偶；vol695「（一）」/vol697「（三）」编次锚各一·vol696 缺卷断链如实只登断言；韋莊 tj2/hist0/qts6/ws3 拆账）；正文第二引第四十九例零重开；KNOWN 零如实记录第五十七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-037-scene' AS id, 'bg-037-scene' AS subject_id, 'context' AS property_key, '三面账+页面第二读照登（V099 判例第二例）：存储四行=vol697 卷面去行逐字全同断言=json 两联断言（V018 卷面路 697 源复用·锚恰一断言）；页面诗二「十里隄」裸面变体（隄 ws 恰一/qts 零·堤 qts 恰一/ws 零断言）·{{另|}} 零枚断言·两读照登不裁决；正文第二引第四十九例零重开；036 誰謂/页面誰為 pair 只拆账不引断言' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-037-city' AS id, 'bg-037-city' AS subject_id, 'context' AS property_key, '恰新建一枚 source（页面路补立）：source-ws-t300-037——承载 title {{*|二首}} 并页标（ws 恰一/qts 零断言）+三集源账 from/from2/from3（域空首引断言）+notes 自证异题面「惟題作《臺城》」恰一断言（判例第一枚）；vol697 卷头四庫薈要册账入引断言；50% 页 92/from2 页 31/times 页 111/懷古詩类目 10 页闭域断言（不升格 V048）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-037-world' AS id, 'bg-037-world' AS subject_id, 'context' AS property_key, '臺城三面对照：xts-190 实物面域空无源即不引只登断言（190 不在 wenyi 覆盖内）；仇注臺城陷面复用 xiangzhu-05 断言（注家隶事非本诗用事断言）；六朝 tj 恰一悰面无关只登拆账断言；各面只立自身不主张诗旨；系年第七十六次判决（零窗口立年——零铸造不变量）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-037-person' AS id, 'bg-037-person' AS subject_id, 'context' AS property_key, '史面在而传面零（谱系第五制）：hist 韋莊全零断言（两传无传）；通鑑恰两面入引（天復判官入貢 window 天復+天祐掌書記為建謀 window 天祐断言）——与 V100 張旭恰成对偶断言；vol695/697 编次锚各一+vol696 缺卷断链如实只登断言；韋莊 tj2/hist0/qts6/ws3 拆账；V018 署名 LIKELY 零重开；KNOWN 零如实记录第五十七例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-037-scene' AS subject_id, 'context' AS property_key, 'claim-bg-037-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-037-city' AS subject_id, 'context' AS property_key, 'claim-bg-037-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-037-world' AS subject_id, 'context' AS property_key, 'claim-bg-037-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-037-person' AS subject_id, 'context' AS property_key, 'claim-bg-037-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-037-scene' AS id, 'work-t300-037' AS work_id, 'SCENE' AS layer, '**三面账+页面第二读照登（V099 判例第二例）**：存储四行=vol697 卷面标点面**去行逐字全同**断言=选本 json 两联断言——存储面即卷面（V018 卷面路：source-quantangshi-697 与四行同立·锚点「===臺城===」恰一断言）；选本页面是《金陵圖》**二首并页**面，其诗二「依舊煙籠十里**隄**」出裸面变体（隄 ws 恰一/qts 零、堤 qts 恰一/ws 零断言；页面去行连读=存储去标点连读改隄断言）——页面 {{另|}} **零枚**断言，两读**照登不裁决**（存储从卷面，页面自成一读——079 判例第二例）。**正文第二引第四十九例**：V018 句读式「江雨霏霏江草齊，……依舊煙籠十里堤。」一引在先零重开硬断言；036《金陵圖》存储「誰謂」与本页面诗一「誰為」pair 异读只拆账断言——036 本迁移不引（其 BG 未立）。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-037-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-037-city' AS id, 'work-t300-037' AS work_id, 'CITY' AS layer, '**恰新建一枚 source（页面路补立——V100 镜像）**：source-ws-t300-037——V018 立 037 走**卷面路**（697 卷源在册断言），页面路无源——本迁移补立页源承载：页头 title「金陵圖{{*|二首}}」（并页标 ws 恰一·qts 零断言）+times 唐（111 页闭域）+author 韋莊+**from·from2·from3 三集源账**（唐人萬首絶句選/才調集/浣花集——域空首引断言）+notes **自证异题面**「案…見于《才調集》，惟題作《臺城》…則同錄兩首」恰一断言（判例第一枚：异题账由页面编者注自证，不由我们推断）；vol697 卷头四庫薈要册账+noauthor=韋莊+edition=yes 入引（卷面路底本账）。**形制闭域账**：50% 页 92/from2 页 31/懷古詩类目 10 页闭域断言（类目即类目·整理者动作不升格 V048）；本页 {{另|}} 零面断言。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-037-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-037-world' AS id, 'work-t300-037' AS work_id, 'WORLD' AS layer, '**臺城三面对照（咏史诗的 WORLD）**：①史书实物面——xts-卷190「欲治臺城為府…僭王者」（唐末臺城犹存而僭拟——**域空但无源即不引**断言：xts-190 不在 source-xintangshu-wenyi 201–203 覆盖内，只登）；②注家用事面——仇注 qss-卷05「{{YL|太清三年}}臺城陷…所謂還家尚黑頭也」（梁臺城陷事注江總——复用 source-dushi-xiangzhu-05 断言·注家隶事非本诗用事断言）；③「六朝」语面——通鑑「六朝」恰一（「悰受恩六朝」无关面只登拆账断言；六朝 qts4 皆集部咏史面拆账）。三面对本诗**只立各面自身**：不主张詩旨即咏某事。系年第七十六次判决：本诗零通鑑窗口立年——韋莊身历两案可系天復/天祐而本诗无可系——**零铸造不变量**。' AS body_text, 'SENIOR' AS audience, 'claim-bg-037-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-037-person' AS id, 'work-t300-037' AS work_id, 'PERSON' AS layer, '**史面在而传面零（人物面谱系第五制）**：鄭畋有名无传（V098）/杜牧传在有源新立（V099）/張旭有名无史（V100）/韋莊**两传零面断言**（新旧唐書 hist「韋莊」全零——无传）而**通鑑恰两面入引**：天復「王建出兵攻秦、隴…遣判官韋莊入貢，亦修好於朱全忠」（window 天復断言）……天祐「西川掌書記韋莊為建謀…凡上二十表，皆不報」（window 天祐断言）——韦庄之在史，以判官/书记之职入通鑑，不以传入两唐書——与 V100 張旭（通鑑零面而有附传）恰成对偶断言。编次旁账：vol695「==韋莊（一）==」/vol697「==韋莊（三）==」编次锚各一断言——**vol696 不在快照断链如实只登**断言（「（二）」缺面不假补）。「韋莊」tj2/hist0/qts6/ws3 拆账断言。V018 署名 claim 挂 LIKELY 零重开断言。KNOWN 零如实记录第五十七例（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-037-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 两源；CITY 两源；WORLD 仇注面；PERSON 通鑑两面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-037-scene' AS claim_id, 'source-ws-t300-037' AS source_id, '选本页诗二面（金陵圖二首之第二首·裸面无标点·末句「十里隄」——**页面第二读面恰一断言**；本源本迁移恰新建）' AS locator, '<poem>江雨霏霏江草齊
六朝如夢鳥空啼
無情最是臺城柳
依舊煙籠十里隄 
</poem></onlyinclude>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-037-scene' AS claim_id, 'source-quantangshi-697' AS source_id, 'vol697 卷面四句标点面（与存储四行去行逐字全同断言在生成段——存储即卷面；V018 立此诗走卷面路——复用零新建；句读式在册零重开不碰）' AS locator, '===臺城===
<poem>
江雨霏霏江草齊，六朝如夢鳥空啼。
無情最是臺城柳，依舊煙籠十里堤。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-037-city' AS claim_id, 'source-ws-t300-037' AS source_id, '页头（title 金陵圖{{*|二首}} 并页标/times 唐/author 韋莊/from·from2·from3 三集源账域空首引/notes 自证异题「惟題作《臺城》」判例面）+页尾（{{唐朝作品}}+懷古詩类目 10 页闭域——**不升格** V048）' AS locator, '{{header
| title    = 金陵圖{{*|二首}}
| section  =
| times   = 唐
| author   = 韋莊
| from     = 唐人萬首絶句選 (四庫全書本)/卷7
| from2    = 才調集 (四庫全書本)/卷03
| from3    = Page:Sibu Congkan0789-韋莊-浣花集-1-1.djvu/65{{!}}浣花集 (四部叢刊本)/卷4
| notes    = 案「誰為傷心畫不成」一首見于《浣花集》，「江雨霏霏江草齊」一首見于《才調集》，惟題作《臺城》，《唐人萬首絶句選》則同錄兩首{{Textquality|50%}} 
}}{{唐詩三百首}}……{{唐朝作品}}
[[Category:唐詩]]
[[Category:七言絕句]]
[[Category:懷古詩]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-037-city' AS claim_id, 'source-quantangshi-697' AS source_id, 'vol697 卷头（四庫薈要册账+noauthor=韋莊+edition=yes——卷面路底本账；韋莊三分卷编次锚「==韋莊（三）==」恰一断言在生成段——「（二）」vol696 不在快照断链如实只登）' AS locator, '{{header|title=[[../]]|section=卷六百九十七|noauthor =韋莊|previous=[[../卷696|卷六百九十六]]|next=[[../卷698|卷六百九十八]]|notes=欽定四庫全書薈要卷一萬八千一百二{{*|集部}}|edition=yes}}……==韋莊（三）==
===上元縣' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-037-world' AS claim_id, 'source-dushi-xiangzhu-05' AS source_id, '仇注 qss-卷05 臺城陷注面（{{YL|太清三年}}臺城陷——梁亡实物账之注家侧；**注家隶事非本诗用事断言**；xts-190「欲治臺城為府」面域空**无源即不引**只登断言在生成段；本源 V025 已立——复用零新建）' AS locator, '{{YL|太清三年}}臺城陷總年三十一自此流離於外十四五年至陳{{YL|天嘉四年}}還朝總年四十五所謂還家尚黑頭也' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-037-person' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑韋莊两面：天復判官入貢面（window 天復断言）……天祐掌書記為建謀面（window 天祐断言）——两案只立该段纪年断言；**韦庄入史以职不以传**（hist 两传零面断言在生成段——与 V100 張旭对偶）；本源 V015 已立——复用零新建' AS locator, '王建出兵攻秦、隴，乘李茂貞之弱也，遣判官韋莊入貢，亦修好於朱全忠。……西川掌書記韋莊為建謀，使武定節度使王宗綰諭卿曰：「蜀之將士，世受唐恩，去歲聞乘輿東遷，凡上二十表，皆不報。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七绝四行 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-037-scene' AS background_id, 'text-work-t300-037-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-037-city' AS background_id, 'text-work-t300-037-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-037-world' AS background_id, 'text-work-t300-037-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-037-person' AS background_id, 'text-work-t300-037-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 101, 'Wei Zhuang''s "Terrace City" (work-t300-037) background layers (stage-D poem 82; seven-character quatrain, four lines, bgline mapping 1/1/1/1 — lineage with V088/V095/V098/V099/V100). Dating verdict seventy-sixth: zero windows — the poet''s two Tongjian episodes are datable (Tianfu/Tianyou) but this poem itself is not — zero minting. THE PAGE NOTE SELF-ATTESTES THE TITLE VARIANT (first precedent): V018 took the volume route (source-quantangshi-697, anchor 臺城, byte-identical to stored lines — re-asserted); the anthology page is a two-poem page titled 金陵圖 (marker unique in ws, zero in quantangshi) whose editor note itself records that the second poem appears in the Caiji collection under the title Terrace-City — the variant is attested by the page, not inferred by us. Page poem-two ends with an unmarked variant of the dike character (堤 volume/stored vs 隄 page — each exactly once, zero collation markers — registered without ruling; second instance of V099''s precedent). Exactly one new source: source-ws-t300-037 (the page-route complement — V100''s mirror), carrying the title line, three anthology-source lines (Wanshou jueju xuan / Caiji / Huanhua ji — first-time domain-empty quotes), the self-attesting note, and vol697''s Siku header ledger. Closed-domain ledgers: 50%-quality 92 pages, from2 31, times 111, Huaigu category 10 (curator actions not promoted, V048). WORLD = three faces of the terrace: a New-Tang-Book physical face (juan 190 outside the wenyi source scope — domain empty but not quotable without a source, registered only), the Chou commentary''s 552 fall-of-the-terrace note (reused xiangzhu-05 — commentator register, not this poem''s allusion), and the single unrelated Tongjian Six-Dynasties phrase. PERSON = history-faces-without-biography (lineage''s fifth regime): zero biography in both Tang histories (asserted) yet exactly two Tongjian faces quoted with year-window assertions (as Wang Jian''s tribute judge, Tianfu; as his secretary pleading with his superior, Tianyou) — Wei Zhuang enters history by office, not by biography, the exact complement of Zhang Xu in V100 (Tongjian-zero but biographies exist); the anthology''s (1)/(3) volume-division anchors with vol696 absent from the snapshot recorded as a broken chain. KNOWN zero honestly recorded (fifty-seventh instance); body use-ceiling forty-ninth instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 101);
COMMIT;
