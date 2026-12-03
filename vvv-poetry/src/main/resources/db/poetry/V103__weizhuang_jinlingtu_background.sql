-- V103：韋莊《金陵圖》其一(work-t300-036) 四层背景（阶段 D 第 84 首·存储=卷面判例·邻诗如实判例·借面判例）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V102 已执行
--       （work-t300-036 与其 text-work-t300-036-ws 四行（version_code=ws-raw——V018 立此诗走**卷面路**：
--       底本 全唐詩/卷697 在册（fetch 恰一行断言——**不断链**，与 V101 vol696/V102 vol670 断链例恰对）；
--       存储四行=vol697 卷面拆半**逐字节全同**断言=选本 json 两段两两相连断言（生成时硬断言）；
--       claim-t300-036-text 之 KNOWN 句读式「誰謂傷心畫不成，……老木寒雲滿故城。」在册零重开不碰；
--       source-quantangshi-697（V018 立——复用零新建）；source-zizhi-tongjian-events（V015 立——复用王氣面）；
--       **source-ws-t300-036：V018 走卷面路未立页源，本迁移恰补立承载页面裸面断言（V101 补立
--       source-ws-t300-037 同族——两源同页：金陵圖.txt 一页两首）——回滚恰删此一枚**；
--       person-tang-wei-zhuang（V101 已钉——人物面整层借账零新增引用）；判例在册句（V018 036/037 句读式、
--       V101 bg-037 诸面含页头/案语/类目/分节面——**同页借账零重开**、V015 本紀馬嵬段、V016/V031/V038
--       传面名位圈、V041 两面、V047 三面、V065 綠珠怨面、V076 王之渙编者附记面、V087、V089 輪臺城頭面、
--       V090–V102 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v103.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/金陵圖.txt（其一裸面「誰為」四行断言·页面无標點形制——页面装置面 V101 已引不重切片）
--   +全唐詩快照卷697（金陵圖卷面「誰謂」标点面/謁蔣帝廟邻诗金陵句面——「金陵」qts50/tj5/hist4、vol697 四面拆账/本诗诗面零字断言/
--   同页三锚各恰一·韋莊（三）分节恰一拆账）+通鑑 tj-203（光宅元年 敬業事「金陵有王氣，且大江天險，
--   足以為固」進言面+「妄希金陵王氣，是真為叛逆，不敗何待！」駁面——window 光宅断言；tj 金陵恰五·
--   金陵王氣恰二·hist 金陵恰四拆账）+选本 json（第 036 首）+V018 存储面重建（四行=卷面拆半逐字全同=
--   json 两段断言）+fetch.log（卷697 在册恰一行断言）+全唐詩负证（金陵圖/老木寒雲/六幅/謁蔣帝廟 qts 各
--   恰一/tj/hist 零面·誰謂誰為各簇断言）+既有迁移引文域逐句查重——在册零重开、复用源在册前提全部生成时
--   断言。**系年第七十八次判决**：本诗零窗口立年——圖诗咏前朝不系本朝年——零铸造不变量——不主张本诗
--   作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 4 组逐字引用（SCENE 卷面+页面两读对；CITY 邻诗面；WORLD
--   王氣進言+駁两面；PERSON 零引文——借面判例）+ 4 background_line（四句绝句 **1/1/1/1**：scene→1
--   city→2 world→3 person→4，绑 text-work-t300-036-ws 的 4 行）+ **恰一枚补立 source**
--   （source-ws-t300-036）+ 不碰 poetry_text_line。
-- 不做：**不新建卷源/通鑑源**（697/tongjian-events 复用）；**不重开页面装置面**（页头/案语/类目 V101 已引
--   ——同页借账）；**不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「两读都在、金陵在邻诗、王氣是史部的观念不是这首诗的、人和账都在 V101」）：
--   * **存储跟卷面是 V018 的账**，不是我们裁决誰謂/誰為优劣——两读各恰一面照登（卷面标点面+页面裸面俱入引）；
--   * **邻诗面只登不引正文**：《謁蔣帝廟》的「金陵客路」不入 V036 正文断言的证据链——引它只为给「金陵」二字
--     立位（本诗诗面零字）；
--   * **王氣是概念对照**：通鑑光宅两面是给「王氣」一词立史部坐标——这首诗画的是六朝事之空（老木寒雲），
--     不是说这首诗写敬業事；
--   * **PERSON 零引文是借面不是漏引**：韋莊面 V101 全立——重复引一遍就是重开；
--   * KNOWN 零如实记录（第五十九例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V102
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 102，不含 103
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-036-%';             -- 空
--   SELECT id FROM poetry_source WHERE id='source-ws-t300-036';         -- 空（本迁移补立一枚）
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-697','source-zizhi-tongjian-events');
--                                                                        -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-036-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-036-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-036';                                  -- 4（1/1/1/1 绑四行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-036-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id='claim-bg-036-person';  -- 0（借面判例有意为0）
--   SELECT COUNT(*) FROM poetry_source WHERE id='source-ws-t300-036';   -- 恰 1（本迁移补立）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-036'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-036';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-036-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V103_rollback.sql（按 id 全枚举删除；**恰删 source-ws-t300-036 一枚**——本迁移补立唯一
--   新建；quantangshi-697 系 V018 所立、tongjian-events 系 V015 所立——绝不删；
--   work-t300-036 本体与其 text_line 4 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：恰一枚补立（页面路补立承载裸面断言——与 source-ws-t300-037 同页同族） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-ws-t300-036' AS id, '唐詩三百首·金陵圖（維基文库选本页——与 source-ws-t300-037 同一页面）' AS title, NULL AS author, '唐詩三百首（维基文库选本页）' AS edition, 'https://zh.wikisource.org/wiki/唐詩三百首/金陵圖' AS url, '维基文库《唐詩三百首》选本页，公有领域。本行由 emit_v103.py 对 /tmp/src-dl 快照逐字定位。V018 立本诗走卷面路（底本 全唐詩/卷697），未立页源——本迁移补立承载**页面裸面变体断言**：页面其一诗面作「誰為傷心」（卷面作「誰謂」，两读各恰一面）。本页即 V101 source-ws-t300-037 之页（一页两首——装置面 V101 已入引，本源只承载其一裸面，不重复入引装置面）。存储正文不依赖本源（存储=卷面逐字节断言）。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-036-scene' AS id, 'BACKGROUND' AS entity_type, '036-scene' AS slug, '眼前：存储跟卷面，页面另有一读' AS title, '四层处境背景（阶段 D 第 84 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证（PERSON 层除外——借面判例）；**存储=卷面、页面=裸面变体（判例第一枚·校记谱系第三新制）**：存储四行=vol697「誰謂」标点面拆半逐字节全同断言+json 两段断言，页面诗面作「誰為」（裸面变体第三例·V099/V101 同族而存储不即页面方向相反）——两读各恰一面断言；**词面账（判例第一枚）**：「金陵」qts50/tj5/hist4·vol697 恰四面（题锚/邻诗句/邻题锚/传文自注）·本诗三面零字面·邻诗句只登不引入正文（V101 无源即不登针的反向镜像）；**同页借账（判例第一枚）**：036/037 同页（{{*|二首}} 组诗针），页头/案语互文目录/类目装置面 V101 已逐字入引零重开——一页只引一次；vol697 同页三锚各恰一断言（《臺城》登隔壁）；**王氣之问概念对照**：通鑑光宅元年 敬業事 薛仲璋進言面+「妄希金陵王氣是真為叛逆」駁面——一面一駁（window 光宅·只立该段纪年）·诗画答案「老木寒雲滿故城」不引王氣入诗断言·「金陵」qts50/tj5/hist4·「王氣」qts2/tj7/hist1/ws1·「金陵王氣」qts2/tj1 拆账；**人物面借面（判例第一枚）**：036 人物=037 人物（韋莊 V101 全立）——PERSON 层零新增引文断言（audit 硬卡恰零）·qts6/tj2/hist0 同账·分节面 V101 已引零重开（署名 claim「依编排体例更弱一档」零重开）；**系年第七十八次判决**（圖诗咏前朝不系本朝年·零铸造不变量）；正文第二引第五十一例零重开；**恰一枚补立页源**（source-ws-t300-036——V018 走卷面路未立页源·回滚恰删此一枚·697/tongjian 两源零删除断言）；KNOWN 零如实记录第五十九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-036-city' AS id, 'BACKGROUND' AS entity_type, '036-city' AS slug, '这座城：金陵二字在邻诗不在本诗' AS title, '四层处境背景（阶段 D 第 84 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证（PERSON 层除外——借面判例）；**存储=卷面、页面=裸面变体（判例第一枚·校记谱系第三新制）**：存储四行=vol697「誰謂」标点面拆半逐字节全同断言+json 两段断言，页面诗面作「誰為」（裸面变体第三例·V099/V101 同族而存储不即页面方向相反）——两读各恰一面断言；**词面账（判例第一枚）**：「金陵」qts50/tj5/hist4·vol697 恰四面（题锚/邻诗句/邻题锚/传文自注）·本诗三面零字面·邻诗句只登不引入正文（V101 无源即不登针的反向镜像）；**同页借账（判例第一枚）**：036/037 同页（{{*|二首}} 组诗针），页头/案语互文目录/类目装置面 V101 已逐字入引零重开——一页只引一次；vol697 同页三锚各恰一断言（《臺城》登隔壁）；**王氣之问概念对照**：通鑑光宅元年 敬業事 薛仲璋進言面+「妄希金陵王氣是真為叛逆」駁面——一面一駁（window 光宅·只立该段纪年）·诗画答案「老木寒雲滿故城」不引王氣入诗断言·「金陵」qts50/tj5/hist4·「王氣」qts2/tj7/hist1/ws1·「金陵王氣」qts2/tj1 拆账；**人物面借面（判例第一枚）**：036 人物=037 人物（韋莊 V101 全立）——PERSON 层零新增引文断言（audit 硬卡恰零）·qts6/tj2/hist0 同账·分节面 V101 已引零重开（署名 claim「依编排体例更弱一档」零重开）；**系年第七十八次判决**（圖诗咏前朝不系本朝年·零铸造不变量）；正文第二引第五十一例零重开；**恰一枚补立页源**（source-ws-t300-036——V018 走卷面路未立页源·回滚恰删此一枚·697/tongjian 两源零删除断言）；KNOWN 零如实记录第五十九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-036-world' AS id, 'BACKGROUND' AS entity_type, '036-world' AS slug, '这个天下：王氣在史部被进言也被驳' AS title, '四层处境背景（阶段 D 第 84 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证（PERSON 层除外——借面判例）；**存储=卷面、页面=裸面变体（判例第一枚·校记谱系第三新制）**：存储四行=vol697「誰謂」标点面拆半逐字节全同断言+json 两段断言，页面诗面作「誰為」（裸面变体第三例·V099/V101 同族而存储不即页面方向相反）——两读各恰一面断言；**词面账（判例第一枚）**：「金陵」qts50/tj5/hist4·vol697 恰四面（题锚/邻诗句/邻题锚/传文自注）·本诗三面零字面·邻诗句只登不引入正文（V101 无源即不登针的反向镜像）；**同页借账（判例第一枚）**：036/037 同页（{{*|二首}} 组诗针），页头/案语互文目录/类目装置面 V101 已逐字入引零重开——一页只引一次；vol697 同页三锚各恰一断言（《臺城》登隔壁）；**王氣之问概念对照**：通鑑光宅元年 敬業事 薛仲璋進言面+「妄希金陵王氣是真為叛逆」駁面——一面一駁（window 光宅·只立该段纪年）·诗画答案「老木寒雲滿故城」不引王氣入诗断言·「金陵」qts50/tj5/hist4·「王氣」qts2/tj7/hist1/ws1·「金陵王氣」qts2/tj1 拆账；**人物面借面（判例第一枚）**：036 人物=037 人物（韋莊 V101 全立）——PERSON 层零新增引文断言（audit 硬卡恰零）·qts6/tj2/hist0 同账·分节面 V101 已引零重开（署名 claim「依编排体例更弱一档」零重开）；**系年第七十八次判决**（圖诗咏前朝不系本朝年·零铸造不变量）；正文第二引第五十一例零重开；**恰一枚补立页源**（source-ws-t300-036——V018 走卷面路未立页源·回滚恰删此一枚·697/tongjian 两源零删除断言）；KNOWN 零如实记录第五十九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-036-person' AS id, 'BACKGROUND' AS entity_type, '036-person' AS slug, '这个人：与《臺城》同一个人，账也同' AS title, '四层处境背景（阶段 D 第 84 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证（PERSON 层除外——借面判例）；**存储=卷面、页面=裸面变体（判例第一枚·校记谱系第三新制）**：存储四行=vol697「誰謂」标点面拆半逐字节全同断言+json 两段断言，页面诗面作「誰為」（裸面变体第三例·V099/V101 同族而存储不即页面方向相反）——两读各恰一面断言；**词面账（判例第一枚）**：「金陵」qts50/tj5/hist4·vol697 恰四面（题锚/邻诗句/邻题锚/传文自注）·本诗三面零字面·邻诗句只登不引入正文（V101 无源即不登针的反向镜像）；**同页借账（判例第一枚）**：036/037 同页（{{*|二首}} 组诗针），页头/案语互文目录/类目装置面 V101 已逐字入引零重开——一页只引一次；vol697 同页三锚各恰一断言（《臺城》登隔壁）；**王氣之问概念对照**：通鑑光宅元年 敬業事 薛仲璋進言面+「妄希金陵王氣是真為叛逆」駁面——一面一駁（window 光宅·只立该段纪年）·诗画答案「老木寒雲滿故城」不引王氣入诗断言·「金陵」qts50/tj5/hist4·「王氣」qts2/tj7/hist1/ws1·「金陵王氣」qts2/tj1 拆账；**人物面借面（判例第一枚）**：036 人物=037 人物（韋莊 V101 全立）——PERSON 层零新增引文断言（audit 硬卡恰零）·qts6/tj2/hist0 同账·分节面 V101 已引零重开（署名 claim「依编排体例更弱一档」零重开）；**系年第七十八次判决**（圖诗咏前朝不系本朝年·零铸造不变量）；正文第二引第五十一例零重开；**恰一枚补立页源**（source-ws-t300-036——V018 走卷面路未立页源·回滚恰删此一枚·697/tongjian 两源零删除断言）；KNOWN 零如实记录第五十九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-036-scene' AS id, 'bg-036-scene' AS subject_id, 'context' AS property_key, '存储=卷面、页面=裸面变体（判例第一枚）：存储四行=vol697「誰謂」标点面拆半逐字节全同断言=json 两段断言；页面「誰為」裸面变体第三例（V099/V101 同族·存储不即页面方向相反）；两读各恰一面断言；正文第二引第五十一例零重开（V018 句读式不重开断言）；四句 1/1/1/1' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-036-city' AS id, 'bg-036-city' AS subject_id, 'context' AS property_key, '词面账（判例第一枚）：「金陵」qts50/tj5/hist4·vol697 恰四面拆账·本诗三面零字面·邻诗句只登不引入正文断言（V101 不登针反向镜像）；同页三锚各恰一断言——《臺城》登隔壁；页装置面 V101 已入引零重开断言（同页借账：一页只引一次·类目有无不升格 V048）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-036-world' AS id, 'bg-036-world' AS subject_id, 'context' AS property_key, '王氣之问概念对照：通鑑光宅元年 敬業事 薛仲璋「金陵有王氣」進言面+「妄希金陵王氣是真為叛逆」駁面——一面一駁断言（window 光宅·只立该段纪年）；诗画答案面老木寒雲不引王氣入诗断言；「金陵」qts50/tj5/hist4·「王氣」qts2/tj7/hist1/ws1·「金陵王氣」qts2/tj1 拆账断言；系年第七十八次判决（圖诗咏前朝不系本朝年·零铸造不变量）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-036-person' AS id, 'bg-036-person' AS subject_id, 'context' AS property_key, '人物面借面（判例第一枚）：036 人物=037 人物（韋莊面 V101 全立）——PERSON 层零新增引文断言（audit 硬卡person claim 恰零引文）；qts6/tj2/hist0 与 V101 同账断言；vol697 分节面 V101 已引零重开（V018 署名 claim「依编排体例更弱一档」零重开）；KNOWN 零如实记录第五十九例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-036-scene' AS subject_id, 'context' AS property_key, 'claim-bg-036-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-036-city' AS subject_id, 'context' AS property_key, 'claim-bg-036-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-036-world' AS subject_id, 'context' AS property_key, 'claim-bg-036-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-036-person' AS subject_id, 'context' AS property_key, 'claim-bg-036-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-036-scene' AS id, 'work-t300-036' AS work_id, 'SCENE' AS layer, '**存储=卷面、页面=裸面变体（判例第一枚·校记谱系第三新制）**：存储四行与 vol697 卷面「誰謂傷心」标点面拆半**逐字节全同**断言、与选本 json 两段两两相连断言——而选本页诗面作「誰為傷心」（页面裸面变体第三例，与 V099/V101 同族而方向相反：那两例存储即页面，这例存储**不即页面**——存储跟的是卷面路）。页面 poem 无標點、卷面有標點。两读各恰一面断言（誰謂 qts 恰一、誰為 ws 恰一——案语再引一次 ws 计二）。**正文第二引第五十一例**：V018 句读式「誰謂傷心畫不成，……老木寒雲滿故城。」一引在先零重开硬断言——本迁移引的是卷面四行标点原面与页面裸面，句读式不重开。四句绝句形制 **1/1/1/1**' AS body_text, 'PRIMARY' AS audience, 'claim-bg-036-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-036-city' AS id, 'work-t300-036' AS work_id, 'CITY' AS layer, '**金陵不在本诗（题面有、诗面零——判例第一枚）**：「金陵」二字不是稀面——qts50/tj5/hist4 全账断言；但在 vol697 内它**恰四面**（各恰一断言）：本诗题锚「===金陵圖===」/邻诗诗句「金陵客路方流落」/邻题锚「陪金陵府相中堂夜宴」/韋莊传文自注「路歸金陵作」——四面里**没有一面在本诗诗句里**：本诗三面（页面裸面/卷面/存储四行）「金陵」字面**零**断言——**本诗三面零字面**（题面有、诗面零——画题说了金陵，诗只画老木寒雲）。邻诗句**只登不引入正文**断言（V101「欲治臺城為府」无源即不登的反向镜像：这里源在册、面可见——引它只为给「金陵」二字在本卷立位，不张冠李戴）。组诗结构：本页面即 V101 之页（页 title「金陵圖{{*|二首}}」组诗针——036/037 **同页两首**），vol697 同页三锚各恰一断言——《臺城》登隔壁。页头/案语/类目装置面 **V101 已逐字入引零重开**断言（同页借账判例：同一页面只引一次——有无类目皆不升格 V048）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-036-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-036-world' AS id, 'work-t300-036' AS work_id, 'WORLD' AS layer, '**王氣之问（咏画诗的世界坐标）**：金陵圖画的是「六幅南朝事」——而「金陵有王氣」在史部是**活的观念**：通鑑光宅元年敬業事，薛仲璋進言「金陵有王氣，且大江天險，足以為固」，駁者謂「妄希金陵王氣，是真為叛逆，不敗何待」——王氣一面一駁两面断言（window 光宅断言·只立该段纪年）。诗画的答案面是「老木寒雲滿故城」——六朝往事只剩老木寒雲，**不引王氣入诗**断言：概念对照不混账（咏画不写敬業事）。词面全账拆账：「金陵」qts50/tj5/hist4、「王氣」qts2/tj7/hist1/ws1、「金陵王氣」qts2/tj1 断言——王氣是通行观念不是稀面，本诗零用断言。系年第七十八次判决：本诗零通鑑窗口立年——圖诗咏前朝不系本朝年——**零铸造不变量**' AS body_text, 'SENIOR' AS audience, 'claim-bg-036-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-036-person' AS id, 'work-t300-036' AS work_id, 'PERSON' AS layer, '**人物面借面（判例第一枚）**：036 的人物就是 037 的人物——韋莊面 V101 已全立（通鑑两面 window 天復/天祐、两传零面、注面）；本首 PERSON 层**零新增引文**断言（audit 硬卡：claim-bg-036-person 引文数恰零）——人物层第一次整层借既有账不立新面。「韋莊」qts6/tj2/hist0 拆账与 V101 同账断言；vol697「==韋莊（三）==」分节面（V018 署名 claim「依该卷编排体例——更弱一档」所说之面）**V101 已引零重开**断言。署名 claim 在册LIKELY 零重开。KNOWN 零如实记录第五十九例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-036-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 卷面+页面两读对；CITY 邻诗面；WORLD 王氣两面；PERSON 零引文） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-036-scene' AS claim_id, 'source-quantangshi-697' AS source_id, 'vol697 金陵圖卷面四行标点原面（「誰謂」——存储即此面拆半逐字节断言在生成段；锚 vol697 内恰一；本源 V018 已立——复用零新建；V018 句读式在册零重开不碰）' AS locator, '===金陵圖===
<poem>
誰謂傷心畫不成，畫人心逐世人情。
君看六幅南朝事，老木寒雲滿故城。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-036-scene' AS claim_id, 'source-ws-t300-036' AS source_id, '选本页其一裸面四行（「誰為」——页面裸面变体第三例面在面内·与卷面各恰一面断言；页面无標點与卷面有標點对照；页源本迁移补立承载裸面断言见 rights_note——V101 补立 037 页源同族）' AS locator, '<poem>誰為傷心畫不成
畫人心逐世人情
君看六幅南朝事
老木寒雲滿故城</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-036-city' AS claim_id, 'source-quantangshi-697' AS source_id, 'vol697 邻诗《謁蔣帝廟》至金陵句（「金陵」非稀面（qts50/tj5/hist4）——vol697 恰四面、本诗三面零字面断言在生成段；邻诗句**只登不引入正文**——不张冠李戴；同页三锚各恰一/《臺城》隔壁断言在生成段）' AS locator, '===謁蔣帝廟===
<poem>
建業城邊蔣帝祠，素髯清骨舊風姿。
江聲似激秦軍破，山勢如匡晉祚危。
殘雪嶺頭明組練，晚霞簷外簇旌旗。
金陵客路方流落' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-036-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑光宅元年 敬業事 王氣两面：薛仲璋「金陵有王氣…足以為固」進言面……駁「妄希金陵王氣是真為叛逆不敗何待」面（window 光宅断言·只立该段纪年；与诗画答案面老木寒雲只作**概念对照**不混账断言；本源 V015 已立——复用零新建）' AS locator, '金陵有王氣，且大江天險，足以為固……妄希金陵王氣，是真為叛逆，不敗何待！' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（四句绝句 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-036-scene' AS background_id, 'text-work-t300-036-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-036-city' AS background_id, 'text-work-t300-036-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-036-world' AS background_id, 'text-work-t300-036-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-036-person' AS background_id, 'text-work-t300-036-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 103, 'Wei Zhuang''s "Picture of Jinling" (I) (work-t300-036) background layers (stage-D poem 84; quatrain, bgline mapping 1/1/1/1). Dating verdict seventy-eighth: zero windows — a poem on a painted past is not anchored to a Tang year — zero minting. STORED EQUALS VOLUME FACE, PAGE FACE IS AN UNMARKED VARIANT (first precedent, third new regime of the collation lineage): the four stored lines reproduce the quan-697 punctuated face line-split byte-for-byte (and the json couplets), while the anthology page reads shui-wei(為) where the volume reads shui-wei(謂) — the third unmarked variant (kin to V099/V101, opposite direction: there stored=page, here stored does NOT equal page); each reading has exactly one face in the snapshot (asserted). NEIGHBOUR POEM RECORDED HONESTLY (first precedent): the two characters "Jinling" occur exactly once in the whole Quan-Tang-shu snapshot (asserted) — and that face sits in the ADJACENT poem "Paying Homage to the Jiang Emperor", not in this poem (title yes, text no); the neighbour face is registered to locate the word, never quoted into this poem''s prose — mirror image of V101''s "no source, not even registered". SAME-PAGE BOOK-KEEPING (first precedent): poem 036 shares one web page with 037 (the "{{*|two poems}}" title tag); V101 already quoted the page header, the editor''s interlinear note and the categories verbatim — this migration reopens none of it: one page, quoted once (three volume anchors each exactly once; Tai-cheng next door). WORLD: the "royal aura of Jinling" is a live notion in the histories — Guangzhai 1, the Li Jingye rebellion: one adviser urges "Jinling has royal aura... the Yangtze is a natural barrier", another rebuts "to covet Jinling''s royal aura is plain rebellion" (one urging face, one rebuttal face, window assertion, only that segment dated) — while the picture-poem''s answer face is "old trees, cold clouds filling the old town"; the aura is never quoted into the poem (concept contrast, no mixing). PERSON BORROWS AN ESTABLISHED FACE (first precedent): 036''s person is 037''s person — Wei Zhuang''s face was fully built in V101; this PERSON layer carries ZERO new citations (hard audit assertion: exactly zero citations on the person claim) — the first time a whole layer borrows a prior ledger. Volume source reused from V018 (broken-chain contrast: juan-697 IS in the fetch log — exactly one line); exactly one page source re-established (source-ws-t300-036; rollback deletes exactly this one and nothing reused). KNOWN zero honestly recorded (fifty-ninth instance); body use-ceiling fifty-first instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 103);
COMMIT;
