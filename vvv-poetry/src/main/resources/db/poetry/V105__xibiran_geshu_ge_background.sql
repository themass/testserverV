-- V105：西鄙人《哥舒歌》(work-t300-048) 四层背景（阶段 D 第 86 首·同面两注三差·署名即描述）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V104 已执行
--       （work-t300-048 与其 text-work-t300-048-ws 四行（version_code=ws-raw——V018 立此诗走**卷面路**：
--       底本 全唐詩/卷784 在册（fetch 恰一行断言——**不断链**）；存储四行=vol784 卷面拆半**逐字节全同**
--       =选本页 <poem> 拆半（两面诗行逐字节全同断言——同面两注判例地基）=选本 json 两段两两相连断言
--       （生成时硬断言）；claim-t300-048-text 之 KNOWN 句读式「北斗七星高，……不敢過臨洮。」在册零重开不碰；
--       claim-t300-048-author 之署名锚引「==西鄙人====」在册零重开不碰；source-quantangshi-784（V018 立——
--       复用）；source-zizhi-tongjian-events（V015 立——复用論功面）；source-dushi-xiangzhu-03（V089 立——
--       复用南部新書注引面）；**source-ws-t300-048：V018 走卷面路未立页源，本迁移恰补立承载页注面/装置账
--       （V101/V103/V104 补立页源同族）——回滚恰删此一枚**；person-tang-xibi-ren（V018 已立，归属 PENDING
--       ——照登零重开）；判例在册句（V018 048 两引与 189/036/037/028 句读式、V071 哥舒翰救忠嗣面、V089/V096
--       哥舒翰诸面、V086 應龍城只登账面、V101–V104 诸面、V015 本紀馬嵬段、V065/V079/V059 类目针——只对照
--       不重开）。
--
-- 数据源（可复现）：emit_v105.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/哥舒歌.txt（页头装置+「爲」体页注面+<poem> 四行标点面·页面零 {{另|}} 标记断言）
--   +全唐詩快照卷784（===哥舒歌<ref>「為」体卷注+四行面——与页面诗行逐字节全同断言/西鄙人作者节{{*}}面）
--   +通鑑 tj-217（天寶十三載「哥舒翰亦為其部將論功…臨洮太守成如璆…」——window 天寶断言）
--   +仇注 qss-卷03（南部新書引面：「…西鄙人歌曰北斗七星高哥舒夜帶刀吐蕃總殺盡更築兩重壕」——恰一断言）
--   +选本 json（第 048 首）+V018 存储面重建（四行=两面拆半逐字全同=json 两段断言）+fetch.log（卷784
--   在册恰一行断言）+负证（異句兩行 qts0/ws0/hist恰一·西鄙人 tj0 且 jts/xts 逐卷零面·歌曰动词面恰一·
--   哥舒翰/臨洮词账·装置闭域账 283/162/315/255/23）+既有迁移引文域逐句查重——在册零重开、复用源在册前提
--   全部生成时断言。**系年第八十次判决**：注自纪年（天寶中…故西鄙人歌此）照登注面不铸 time.span——
--   零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（SCENE 卷面带注面+页面 <poem> 面同面对；
--   CITY 页头+页注面；WORLD 通鑑論功面；PERSON 仇注南部新書全面含異句）+ 4 background_line（四句绝句
--   **1/1/1/1**：scene→1 city→2 world→3 person→4，绑 text-work-t300-048-ws 的 4 行）
--   + **恰一枚补立 source**（source-ws-t300-048）+ 不碰 poetry_text_line。
-- 不做：**不新建其余 source**（784/tongjian/仇注03 三源复用）；**不给诗铸 time.span、不写 event.name、
--   不挂 written_during、零 poetry_relation 行**——见下；**不把異句兩行补入存储**（存储面账归 V018）。
--
-- 诚实边界（这首的边界是「注有三面、异文在注里、署名不是姓名」）：
--   * **同面两注**：诗三面同文是账，注三面异文也是账——引注须声明取哪一面（本迁移卷面路引「為」体，
--     页源路引「爲」体，两存不裁决）；
--   * **異句照登不补入**：注引面多出的兩行是《南部新書》账下的此诗——不据此改存储四行，存储面归 V018；
--   * **署名即描述**：「西鄙人」照登 PENDING，不考证实指何人——史部无传正因无传主可立；
--   * **注的纪年是注家的账**：注自道「天寶中…故西鄙人歌此」，我们登注不铸年——诗的系年仍不立；
--   * **通鑑論功面不坐实歌辞**：临洮太守在册是行政坐标，不是「不敢過」的史证；
--   * KNOWN 零如实记录（第六十一例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V104
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 104，不含 105
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-048-%';             -- 空
--   SELECT id FROM poetry_source WHERE id='source-ws-t300-048';         -- 空（本迁移补立一枚）
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-784','source-zizhi-tongjian-events',
--     'source-dushi-xiangzhu-03');                                       -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-048-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-048-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-048';                                  -- 4（1/1/1/1 绑四行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-048-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-048-%';  -- 5
--   SELECT COUNT(*) FROM poetry_source WHERE id='source-ws-t300-048';   -- 恰 1（本迁移补立）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-048'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-048';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-048-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V105_rollback.sql（按 id 全枚举删除；**恰删 source-ws-t300-048 一枚**——本迁移补立唯一
--   新建；quantangshi-784/tongjian-events/dushi-xiangzhu-03 系 V018/V015/V089 所立——绝不删；
--   work-t300-048 本体与其 text_line 4 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：恰一枚补立（页注面/装置账承载——V101/V103/V104 同族） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-ws-t300-048' AS id, '唐詩三百首·哥舒歌（維基文库选本页——页注「爲」体+Textquality|75% 装置）' AS title, NULL AS author, '唐詩三百首（维基文库选本页）' AS edition, 'https://zh.wikisource.org/wiki/唐詩三百首/哥舒歌' AS url, '维基文库《唐詩三百首》选本页，公有领域。本行由 emit_v105.py 对 /tmp/src-dl 快照逐字定位。V018 立本诗走卷面路（底本 全唐詩/卷784），未立页源——本迁移补立承载**页注面**：页注作「哥舒翰爲安西節度使…甚著威令。故西鄙人歌此：」（爲体+句断+冒号），与 vol784 卷注 <ref>「…威令，故西鄙人歌此。」（為体+逗+句号）成同一条注的两面转写断言（诗面则两面逐字节全同）。另承载页面装置账（{{Textquality|75%}}/onlyinclude/类目两行）。存储正文不依赖本源（存储=两面拆半逐字节断言）。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-048-scene' AS id, 'BACKGROUND' AS entity_type, '048-scene' AS slug, '眼前：诗是同一首，注有三种写法' AS title, '四层处境背景（阶段 D 第 86 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**同面两注三差（判例第一枚·注面变体）**：页面四行与 vol784 卷面四行逐字节全同断言+页面零校记标记断言（校记谱系第三对：V102 有标取首读/V104 有标不入存储/V105 零标无可取），而承载此诗的同一条注三面转写各差（页注爲体「威令。**故…歌此：**」/卷注為体「威令，**故…歌此。**」）——注也是文本也有变体面，引注先选面；**異句在注不在页（判例）**：注引《南部新書》面多兩行「吐蕃總殺盡更築兩重壕」（qts 全零/ws 全零/hist 恰一断言）——异文不藏在页面校记里，藏在他书引诗里，照登不补入存储；**署名即描述（判例第一枚）**：「西鄙人」是集体署名非姓名——qts2/ws2/tj0/hist1 断言·通鑑零面·史部传面全零断言（jts/xts 逐卷复查）·唯一史部侧面孔是注引「西鄙人歌曰」恰一·person 面 V018 PENDING 照登零重开；页面装置账（Textquality|75% 恰162 页与 V102 同账+onlyinclude 315 页+有类目断言 255/23 页闭域——类目针已引只登账）；**诗的临洮有行政面**：通鑑天寶十三載論功面「臨洮太守成如璆」（恰一·window 天寶·只立该段纪年）+臨洮词账 qts18/tj10/hist2/ws4；**注自纪年不铸年**：注自道作年之说不铸 time.span——系年第八十次判决·零铸造不变量；哥舒翰词账 qts4/tj23/hist15/ws1（歌主通鑑二十三面 vs 歌者零面对照）；正文第二引第五十三例零重开；**恰一枚补立页源**（source-ws-t300-048——回滚恰删此一枚·784/tongjian/仇注03 三复用源零删除断言·fetch 卷784 在册恰一行不断链）；KNOWN 零如实记录第六十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-048-city' AS id, 'BACKGROUND' AS entity_type, '048-city' AS slug, '这座城：页上有质量标记，类目先人引过' AS title, '四层处境背景（阶段 D 第 86 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**同面两注三差（判例第一枚·注面变体）**：页面四行与 vol784 卷面四行逐字节全同断言+页面零校记标记断言（校记谱系第三对：V102 有标取首读/V104 有标不入存储/V105 零标无可取），而承载此诗的同一条注三面转写各差（页注爲体「威令。**故…歌此：**」/卷注為体「威令，**故…歌此。**」）——注也是文本也有变体面，引注先选面；**異句在注不在页（判例）**：注引《南部新書》面多兩行「吐蕃總殺盡更築兩重壕」（qts 全零/ws 全零/hist 恰一断言）——异文不藏在页面校记里，藏在他书引诗里，照登不补入存储；**署名即描述（判例第一枚）**：「西鄙人」是集体署名非姓名——qts2/ws2/tj0/hist1 断言·通鑑零面·史部传面全零断言（jts/xts 逐卷复查）·唯一史部侧面孔是注引「西鄙人歌曰」恰一·person 面 V018 PENDING 照登零重开；页面装置账（Textquality|75% 恰162 页与 V102 同账+onlyinclude 315 页+有类目断言 255/23 页闭域——类目针已引只登账）；**诗的临洮有行政面**：通鑑天寶十三載論功面「臨洮太守成如璆」（恰一·window 天寶·只立该段纪年）+臨洮词账 qts18/tj10/hist2/ws4；**注自纪年不铸年**：注自道作年之说不铸 time.span——系年第八十次判决·零铸造不变量；哥舒翰词账 qts4/tj23/hist15/ws1（歌主通鑑二十三面 vs 歌者零面对照）；正文第二引第五十三例零重开；**恰一枚补立页源**（source-ws-t300-048——回滚恰删此一枚·784/tongjian/仇注03 三复用源零删除断言·fetch 卷784 在册恰一行不断链）；KNOWN 零如实记录第六十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-048-world' AS id, 'BACKGROUND' AS entity_type, '048-world' AS slug, '这个天下：不敢过的临洮，通鉴里有太守' AS title, '四层处境背景（阶段 D 第 86 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**同面两注三差（判例第一枚·注面变体）**：页面四行与 vol784 卷面四行逐字节全同断言+页面零校记标记断言（校记谱系第三对：V102 有标取首读/V104 有标不入存储/V105 零标无可取），而承载此诗的同一条注三面转写各差（页注爲体「威令。**故…歌此：**」/卷注為体「威令，**故…歌此。**」）——注也是文本也有变体面，引注先选面；**異句在注不在页（判例）**：注引《南部新書》面多兩行「吐蕃總殺盡更築兩重壕」（qts 全零/ws 全零/hist 恰一断言）——异文不藏在页面校记里，藏在他书引诗里，照登不补入存储；**署名即描述（判例第一枚）**：「西鄙人」是集体署名非姓名——qts2/ws2/tj0/hist1 断言·通鑑零面·史部传面全零断言（jts/xts 逐卷复查）·唯一史部侧面孔是注引「西鄙人歌曰」恰一·person 面 V018 PENDING 照登零重开；页面装置账（Textquality|75% 恰162 页与 V102 同账+onlyinclude 315 页+有类目断言 255/23 页闭域——类目针已引只登账）；**诗的临洮有行政面**：通鑑天寶十三載論功面「臨洮太守成如璆」（恰一·window 天寶·只立该段纪年）+臨洮词账 qts18/tj10/hist2/ws4；**注自纪年不铸年**：注自道作年之说不铸 time.span——系年第八十次判决·零铸造不变量；哥舒翰词账 qts4/tj23/hist15/ws1（歌主通鑑二十三面 vs 歌者零面对照）；正文第二引第五十三例零重开；**恰一枚补立页源**（source-ws-t300-048——回滚恰删此一枚·784/tongjian/仇注03 三复用源零删除断言·fetch 卷784 在册恰一行不断链）；KNOWN 零如实记录第六十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-048-person' AS id, 'BACKGROUND' AS entity_type, '048-person' AS slug, '这个人：署名不是姓名，是「西边的人」' AS title, '四层处境背景（阶段 D 第 86 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**同面两注三差（判例第一枚·注面变体）**：页面四行与 vol784 卷面四行逐字节全同断言+页面零校记标记断言（校记谱系第三对：V102 有标取首读/V104 有标不入存储/V105 零标无可取），而承载此诗的同一条注三面转写各差（页注爲体「威令。**故…歌此：**」/卷注為体「威令，**故…歌此。**」）——注也是文本也有变体面，引注先选面；**異句在注不在页（判例）**：注引《南部新書》面多兩行「吐蕃總殺盡更築兩重壕」（qts 全零/ws 全零/hist 恰一断言）——异文不藏在页面校记里，藏在他书引诗里，照登不补入存储；**署名即描述（判例第一枚）**：「西鄙人」是集体署名非姓名——qts2/ws2/tj0/hist1 断言·通鑑零面·史部传面全零断言（jts/xts 逐卷复查）·唯一史部侧面孔是注引「西鄙人歌曰」恰一·person 面 V018 PENDING 照登零重开；页面装置账（Textquality|75% 恰162 页与 V102 同账+onlyinclude 315 页+有类目断言 255/23 页闭域——类目针已引只登账）；**诗的临洮有行政面**：通鑑天寶十三載論功面「臨洮太守成如璆」（恰一·window 天寶·只立该段纪年）+臨洮词账 qts18/tj10/hist2/ws4；**注自纪年不铸年**：注自道作年之说不铸 time.span——系年第八十次判决·零铸造不变量；哥舒翰词账 qts4/tj23/hist15/ws1（歌主通鑑二十三面 vs 歌者零面对照）；正文第二引第五十三例零重开；**恰一枚补立页源**（source-ws-t300-048——回滚恰删此一枚·784/tongjian/仇注03 三复用源零删除断言·fetch 卷784 在册恰一行不断链）；KNOWN 零如实记录第六十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-048-scene' AS id, 'bg-048-scene' AS subject_id, 'context' AS property_key, '同面两注三差（判例第一枚）：页面四行=vol784 卷面四行逐字节全同+页面零校记断言（校记谱系第三对）；同一条注三面转写断言（爲/。故/歌此： 对 為/，故/歌此。）——注也是文本也有变体面；存储=两面拆半逐字节全同=json 两段断言；正文第二引第五十三例零重开（V018 句读式不重开断言）；四句 1/1/1/1' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-048-city' AS id, 'bg-048-city' AS subject_id, 'context' AS property_key, '页面装置账：Textquality|75% 恰 162 页闭域断言（与 V102 同账）+onlyinclude 恰 315 页+类目两行有类目断言（唐詩 255/五言絕句 23 页闭域——类目针 V065/V079/V059 在先只登账零重开）；恰补立页源一枚断言；署名两面拆账断言（author 字段+页注各恰一）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-048-world' AS id, 'bg-048-world' AS subject_id, 'context' AS property_key, '诗的临洮行政面：通鑑天寶十三載論功面「臨洮太守成如璆」（恰一域空首引·window 天寶·只立该段纪年）；臨洮词账 qts18/tj10/hist2/ws4 断言；注自纪年照登不铸年——系年第八十次判决·零铸造不变量；哥舒翰词账 qts4/tj23/hist15/ws1 断言（歌主通鑑二十三面 vs 歌者零面）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-048-person' AS id, 'bg-048-person' AS subject_id, 'context' AS property_key, '署名即描述（判例第一枚）：西鄙人 qts2/ws2/tj0/hist1 断言·通鑑零面·史部传面全零断言（逐卷机器复查）·唯一史部侧面孔=注引「西鄙人歌曰」恰一；person 面 V018 PENDING 照登零重开断言；異句在注不在页：「吐蕃總殺盡更築兩重壕」qts0/ws0/hist恰一断言——照登不补入存储；KNOWN 零如实记录第六十一例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-048-scene' AS subject_id, 'context' AS property_key, 'claim-bg-048-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-048-city' AS subject_id, 'context' AS property_key, 'claim-bg-048-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-048-world' AS subject_id, 'context' AS property_key, 'claim-bg-048-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-048-person' AS subject_id, 'context' AS property_key, 'claim-bg-048-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-048-scene' AS id, 'work-t300-048' AS work_id, 'SCENE' AS layer, '**同面两注三差（判例第一枚·注面变体）**：本页四行诗与 vol784 卷面四行诗**逐字节全同**断言，且本页**零校记标记**断言——与 V102/V104 成校记谱系第三对：页面有标取首读、卷面有标不入存储、页面零标无可取。但承载此诗由来的**同一条注**在三面各有转写断言：页注作「哥舒翰爲安西節度使…甚著威令。**故西鄙人歌此：**」（爲体+句断+冒号），卷注 <ref> 作「哥舒翰為安西節度使…甚著威令，**故西鄙人歌此。**」（為体+逗+句号）——**注也是文本，也有变体面**，引注须先选面。存储四行=卷面拆半=页面拆半逐字节全同断言=选本 json 两段两两相连断言。**正文第二引第五十三例**：V018 句读式「北斗七星高，……不敢過臨洮。」一引在先零重开硬断言。四句绝句形制 **1/1/1/1**' AS body_text, 'PRIMARY' AS audience, 'claim-bg-048-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-048-city' AS id, 'work-t300-048' AS work_id, 'CITY' AS layer, '**页面装置账**：本页带 {{Textquality|75%}} 质量标记（75% 级**恰 162 页**闭域断言——与 V102 同账）+<onlyinclude> 包裹（恰 315 页闭域断言）+类目两行**有**类目断言（[[Category:唐詩]] 恰 255 页/五言絕句 恰 23 页闭域——类目针 V065/V079/V059 已引在先，本迁移只登账不引入正文零重开断言）。页源恰补立一枚：source-ws-t300-048（V018 走卷面路未立页源——本源承载页注面与装置账见 rights_note）。署名两面拆账：author 字段+页注各恰一断言' AS body_text, 'JUNIOR' AS audience, 'claim-bg-048-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-048-world' AS id, 'work-t300-048' AS work_id, 'WORLD' AS layer, '**诗的临洮有行政面**：诗说「不敢過臨洮」，通鑑天寶十三載哥舒翰為其部將論功面里「**臨洮太守**成如璆」在册（window 天寶断言·只立该段纪年；全快照論功面恰一域空首引断言）。词账：「臨洮」qts18/tj10/hist2/ws4 断言——诗里的地名在史部是有官有守的边州，不是意象。**注自纪年不铸年**：注自道此歌作于「天寶中，哥舒翰爲安西節度使」之后——**注的纪年是注家的账**，我们照登注面，不铸 time.span——系年第八十次判决，**零铸造不变量**。歌主词账：「哥舒翰」qts4/tj23/hist15/ws1——歌咏者在通鑑有二十三面，歌者在通鑑零面（对照在 PERSON）' AS body_text, 'SENIOR' AS audience, 'claim-bg-048-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-048-person' AS id, 'work-t300-048' AS work_id, 'PERSON' AS layer, '**署名即描述（判例第一枚）**：「西鄙人」不是姓名，是「西部边地之人」的**集体署名**——词账 qts2/ws2/tj0/hist1 断言：集部两面=作者节锚+卷注内，选本两面=author 字段+页注，**通鑑零面断言·史部传面全零断言**（jts/xts 逐卷机器复查）——史部不为他立传，因为无「他」可立；唯一的史部侧面孔是注引「西鄙人歌曰」恰一面断言。person-tang-xibi-ren V018 已立，归属 PENDING 照登零重开断言。**異句在注不在页（判例）**：注引《南部新書》面里此诗比集部/选本多出兩行「吐蕃總殺盡更築兩重壕」——此兩行 qts 全零/ws 全零/hist 恰一断言：**异文不藏在页面校记标记里，藏在他书引诗里**——照登不补入存储断言。KNOWN 零如实记录第六十一例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-048-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 同面对；CITY 页头+页注；WORLD 論功面；PERSON 注引含異句） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-048-scene' AS claim_id, 'source-quantangshi-784' AS source_id, 'vol784 哥舒歌带 <ref> 注面（「為」体卷注+四行标点面——存储即四行拆半逐字节断言在生成段；锚 vol784 内恰一；本源 V018 已立——复用零新建；V018 句读式在册零重开不碰）' AS locator, '===哥舒歌<ref>天寶中，哥舒翰為安西節度使，控地數千里，甚著威令，故西鄙人歌此。</ref>===
<poem>
北斗七星高，哥舒夜帶刀。
至今窺牧馬，不敢過臨洮。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-048-scene' AS claim_id, 'source-ws-t300-048' AS source_id, '选本页 <poem> 四行标点面（与卷面诗行逐字节全同断言在生成段——同面两注判例之诗面；页源本迁移补立承载页注面与装置账——见 rights_note）' AS locator, '<poem>
北斗七星高，哥舒夜帶刀。
至今窺牧馬，不敢過臨洮。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-048-city' AS claim_id, 'source-ws-t300-048' AS source_id, '页头装置+页注面（title/author 恰一+{{Textquality|75%}} 75% 级 162 页闭域+「爲」体页注「天寶中…西鄙人歌此：」——注面三差之页面路；类目两行只登账不引入断言见生成段）' AS locator, '{{header
| title    = 哥舒歌
| section  =
| author   = 西鄙人
| previous = 
| next     =
| notes    ={{Textquality|75%}} 天寶中，哥舒翰爲安西節度使，控地數千里，甚著威令。故西鄙人歌此：' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-048-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑天寶十三載 哥舒翰為其部將論功面（「臨洮太守成如璆」在册——诗的「不敢過臨洮」之行政坐标；全快照恰一断言在生成段；window 天寶断言·只立该段纪年；坐标对照不坐实歌辞断言；本源 V015 已立——复用零新建）' AS locator, '哥舒翰亦為其部將論功，敕以隴右十將、特進、火拔州都督、燕山郡王火拔歸仁為驃騎大將軍，河源軍使王思禮加特進，臨洮太守成如璆、討擊副使范陽魯炅、皋蘭府都督渾惟明並加' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-048-person' AS claim_id, 'source-dushi-xiangzhu-03' AS source_id, '仇注引《南部新書》全面（「西鄙人歌曰」+四行+**異句兩行**「吐蕃總殺盡更築兩重壕」——異句 qts0/ws0/hist恰一断言在生成段：异文藏在他书引诗里，不在页面校记里；照登不补入存储断言；署名唯一史部侧面孔恰一断言；本源 V089 已立——复用零新建）' AS locator, '南部新書哥舒翰為安西節度使控地數千里甚著威令西鄙人歌曰北斗七星高哥舒夜帶刀吐蕃總殺盡更築兩重壕' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（四句绝句 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-048-scene' AS background_id, 'text-work-t300-048-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-048-city' AS background_id, 'text-work-t300-048-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-048-world' AS background_id, 'text-work-t300-048-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-048-person' AS background_id, 'text-work-t300-048-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 105, 'Xi biren''s "Song of Geshu" (work-t300-048) background layers (stage-D poem 86; quatrain, bgline 1/1/1/1). Dating verdict eightieth: the note itself dates the song (after Geshu Han became Andes jiedushi in the Tianbao era) — we record the note''s dating as the note''s claim and mint no time.span — zero minting. THE SAME POEM, THREE NOTES (first precedent, note-face variant): the page''s four verse lines equal the juan-784 volume face byte-for-byte, and the page carries ZERO collation marks (the pair-completion of the collation lineage: V102 marked-page took first reading, V104 marked-volume never entered storage, V105 no mark to take) — yet the single note that transmits the poem''s occasion has three transcriptions: the page note uses 爲 + sentence break + colon ("...very famous commands. Therefore a western frontiersman sang this:"), the volume <ref> note uses 為 + comma + full stop, and the Du-commentary''s quotation from the Xianbian xinshu runs unpunctuated with the verb 歌曰 — **the note too is a text with variant faces**. STRAY LINES LIVE IN QUOTATION, NOT IN MARKS: the commentary''s quotation carries two extra lines ("the Tubo all slaughtered, again two trenches built") — ZERO faces in the collection, ZERO in the anthology, exactly one in the history/commentary layer — collation variants hide inside other books'' quoting of poems, not in the page''s apparatus; recorded, never folded into storage. THE SIGNATURE IS A DESCRIPTION (first precedent): "Xi biren" (western frontiersman) is not a name but a collective attribution — qts2/ws2/tongjian0/history1: the only history-side face is the commentary''s "a western frontiersman sang"; NO biography exists in either Tang history (per-volume machine check) because there is no "him" to write; the person node stands PENDING since V018, zero reopen. WORLD: the poem''s Lintao has an administrative face — Tongjian Tianbao 13: Geshu Han pleads merits for his sub-commanders, "the Grand Prefect of Lintao, Cheng Ruqiu" (exactly one such face, window, only that segment dated); 臨洮 ledger qts18/tj10/hist2/ws4. Page apparatus: Textquality|75% (exactly 162 pages — same ledger as V102), onlyinclude (315), two categories WITH categories (255/23 pages; needles already quoted V065/V079/V059 — register only). Exactly one page source re-established (source-ws-t300-048; rollback deletes exactly this one; three reused sources zero-deletion; juan-784 IS in the fetch log). Body use-ceiling fifty-third instance. KNOWN zero honestly recorded (sixty-first instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 105);
COMMIT;
