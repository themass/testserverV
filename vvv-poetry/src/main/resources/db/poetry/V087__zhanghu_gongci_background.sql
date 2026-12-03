-- V087：张祜《宮詞二首 一》(work-t300-193) 四层背景（阶段 D 第 68 首·异文面页名与诗注全引）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014、V015、V016、V017、V018、V020–V027、V032、V033、V035、V039、
--       V042、V047、V048、V049、V052、V053、V055–V086 已执行
--       （work-t300-193 与其 text-work-t300-193-ws 四行（version_code=vol-raw——V018 立此诗正文
--       走卷页路：底本 全唐詩/卷511，锚点「===宮詞二首===」恰一；存储四行=选本 json 两联=卷面
--       河面四行逐字全同（生成断言）；选本页何面四行逐行无标点制（12 页闭域）；
--       claim-t300-193-text 之 KNOWN 句读式「故國三千里，……雙淚落君前。」在册零重开不碰；
--       source-quantangshi-511（V018 立）、source-quantangshi-523（V018 立——本迁移再复用零新建）、
--       source-zizhi-tongjian-events（V014/V015 立）是既有行；
--       **本迁移恰新建一枚 source：source-ws-t300-193**（《唐詩三百首》选本页源——
--       audit 断言本文件恰一枚 poetry_source INSERT、回滚恰删此一枚）；
--       person-tang-zhang-hu 挂 PENDING 署名（V018）；判例在册句（V018 句读式与锚点语、V073
--       他页 50% notes 串——只对照不重开）。
--
-- 数据源（可复现）：emit_v087.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/何滿子__張祜_.txt（恰名页存在——**页名即异文面**；<poem> 四行逐行无标点何面制
--   （12 页闭域含本页）；title=[[ 链接面（11 页闭域）；notes 反序行（10 页闭域）；小写
--   category（4 页闭域）；{{唐朝作品}} 只登不升格）；全唐詩快照卷511（===宮詞二首=== 锚恰一
--   [V018] 只对照；其一四行河面=选本 json 逐字断言；其二「自倚能歌日」同块只登；**曲调源出段
--   三净句**——同卷 vol511）+卷523（韦庄酬张祜诗行恰一+行末注全引本诗四句恰一——**诗注全引
--   第一枚**；酬诗锚「處士」域空首引）、选本 json（第 193 首——题面「宮詞二首 一」全快照零面
--   断言）、V018 存储面重建三面账断言、fetch.log（卷511 14635/卷523 6824 chars 在册凭证只断言
--   不入引）+通鑑 75 卷/史部 14 文件负证（净句七针+「張祜」全零——**两史零面**核心断言）+
--   全唐詩负证（何面全快照只两文件；河面「一聲河滿子」恰三；两面各恰一）+既有迁移引文域逐句
--   查重——在册零重开、新源未立/复用源在册前提全部生成时断言。**本迁移零通鑑窗口**（无年标题
--   断言——系年第六十二次判决仍零铸造）。
--
-- 做：4 BACKGROUND content/claim/background + 6 组逐字引用（(claim,source) 主键每对恰一行）+
--   4 background_line（五绝四句 **1/1/1/1 每层一句**：scene→1 city→2 world→3 person→4，
--   绑 text-work-t300-193-ws 的 4 行）+ 恰新建 source 一枚（source-ws-t300-193）+
--   不碰 poetry_text_line。
-- 不做：**不新建除 ws-t300-193 外的任何 source**（audit 断言恰一枚、回滚恰删此一枚）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「页名承载异文，曲名源出在卷内，史部对诗人是零面」）：
--   * **异文面页名只登记不裁决**：何/河两式并列于快照两文件（ws 页+vol523 注 vs 存储/卷面），
--     页名「何滿子__張祜_」是维基文库整理者取何面为页名——整理者动作只登记，不裁正异；
--   * **曲调源出段只登不挪**：宫妓死事讲曲名由来，不讲本诗所写宫人之事——曲面与诗面两制；
--   * **诗注全引只登不挪**：韦庄注全引本诗四句是注家行为，注用何面——与存储河面不互证；
--   * V018 此首锚点语「===宮詞二首===」与句读式引文在册 [V018] 零重开——本迁移引其诗行
--     不引锚本身；
--   * **两史零面诚实记账**：快照无张祜传记面即无面——不铸诗人史实背景行、不从他书补面；
--     「处士」面只登不升（韦庄酬诗锚——同代酬答面史部不裁先后）；
--   * 本诗不考系年：**零通鑑窗口**——不主张本诗作于任何年（零铸造不变量）；
--   * notes-50% 串他页在册（V073 判例）——本页 notes 是反序面，只登记；页名消歧/title 链接/
--     小写 category/导航模板系整理者动作：非史料声明、不升格，V048 判例；
--   * 「通鉴无名/净句全零」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第四十三例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014–V018/V020–V027/V032/V033/V035/V039/V042/V047–V049/V052/V053/V055–V086
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 86，不含 87
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-193-%';             -- 空
--   SELECT id FROM poetry_source WHERE id = 'source-ws-t300-193';       -- 空（本迁移新建）
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-511',
--     'source-quantangshi-523');                                       -- 恰两行（全既有）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-193-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-193-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-193';                                  -- 4（1/1/1/1）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-193-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id = 'source-ws-t300-193'; -- 1
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-193'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-193';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-193-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V087_rollback.sql（按 id 全枚举删除；source 恰删 source-ws-t300-193 一枚——
--   本迁移新建（恰一枚，审计断言）；quantangshi-511/quantangshi-523 各系 V018 所立——绝不删；
--   work-t300-193 本体与其 text_line 4 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. 新建选本页源一枚（source-ws-t300-193——此诗选本页第一次立源） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-ws-t300-193' AS id, '维基文库《唐詩三百首》页面：何滿子（页名即异文面——首句消歧取何读法）' AS title, NULL AS author, '维基文库《唐詩三百首》录入本' AS edition, 'https://zh.wikisource.org/wiki/何滿子__張祜_.txt' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v087.py 对 /tmp/src-dl 快照逐字定位。此诗 V018 立正文用的是《御定全唐詩》卷511（source-quantangshi-511，version_code vol-raw，锚点「===宮詞二首===」恰一）——三面账：存储面（=选本 json）与卷面逐字全同（河面「一聲河滿子」），选本页四行逐行无标点制作何面「一聲何滿子」且页名本身取何读法（异文面页名第一枚——只登记不裁决）。header title=[[何滿子]] 链接面、section 空值、notes 反序 {{唐詩三百首}}{{Textquality|50%}}、小写 category——整理者动作只登记。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-193-scene' AS id, 'BACKGROUND' AS entity_type, '193-scene' AS slug, '眼前：一个字把页名也变了' AS title, '四层处境背景（阶段 D 第 68 首·五绝四句 **1/1/1/1 每层一句**——V086 七绝同形制）；史实句均有逐字引证；系年第六十二次判决（不考本诗系年——**零通鑑窗口**·无年标题断言；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-193——V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；V082/V084/V085/V086 同型第五枚·与 V083 零新建成两制）；**异文面页名第一枚**（选本页何面「一聲何滿子」+页名何滿子__張祜_——何面全快照只两文件有面断言·河面「一聲河滿子」qts 恰三·三面逐字断言·只登记不裁决）；四行逐行无标点制 12 页闭域含本页；ws 形制多面（title=[[ 恰 11/notes 反序恰 10/**小写类目面第一枚** 恰 4/section 空值/author plain——V048 不升格）；**曲调源出面第一枚**（同卷 vol511 宫妓死事三净句·只登不挪）+**诗注全引第一枚**（vol523 韦庄注全引本诗四句·注用何面·{{*|}} 477 处只档扫）；**两史零面**（诚实记账新制——快照零面断言·不铸诗人史实背景行·只登处士面域空首引）；净句七针通鑑/史部恰零；正文第二引第三十五例零重开；KNOWN 零如实记录第四十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-193-city' AS id, 'BACKGROUND' AS entity_type, '193-city' AS slug, '这座城：形制攒了四面' AS title, '四层处境背景（阶段 D 第 68 首·五绝四句 **1/1/1/1 每层一句**——V086 七绝同形制）；史实句均有逐字引证；系年第六十二次判决（不考本诗系年——**零通鑑窗口**·无年标题断言；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-193——V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；V082/V084/V085/V086 同型第五枚·与 V083 零新建成两制）；**异文面页名第一枚**（选本页何面「一聲何滿子」+页名何滿子__張祜_——何面全快照只两文件有面断言·河面「一聲河滿子」qts 恰三·三面逐字断言·只登记不裁决）；四行逐行无标点制 12 页闭域含本页；ws 形制多面（title=[[ 恰 11/notes 反序恰 10/**小写类目面第一枚** 恰 4/section 空值/author plain——V048 不升格）；**曲调源出面第一枚**（同卷 vol511 宫妓死事三净句·只登不挪）+**诗注全引第一枚**（vol523 韦庄注全引本诗四句·注用何面·{{*|}} 477 处只档扫）；**两史零面**（诚实记账新制——快照零面断言·不铸诗人史实背景行·只登处士面域空首引）；净句七针通鑑/史部恰零；正文第二引第三十五例零重开；KNOWN 零如实记录第四十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-193-world' AS id, 'BACKGROUND' AS entity_type, '193-world' AS slug, '这个天下：曲调源出与同代全引' AS title, '四层处境背景（阶段 D 第 68 首·五绝四句 **1/1/1/1 每层一句**——V086 七绝同形制）；史实句均有逐字引证；系年第六十二次判决（不考本诗系年——**零通鑑窗口**·无年标题断言；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-193——V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；V082/V084/V085/V086 同型第五枚·与 V083 零新建成两制）；**异文面页名第一枚**（选本页何面「一聲何滿子」+页名何滿子__張祜_——何面全快照只两文件有面断言·河面「一聲河滿子」qts 恰三·三面逐字断言·只登记不裁决）；四行逐行无标点制 12 页闭域含本页；ws 形制多面（title=[[ 恰 11/notes 反序恰 10/**小写类目面第一枚** 恰 4/section 空值/author plain——V048 不升格）；**曲调源出面第一枚**（同卷 vol511 宫妓死事三净句·只登不挪）+**诗注全引第一枚**（vol523 韦庄注全引本诗四句·注用何面·{{*|}} 477 处只档扫）；**两史零面**（诚实记账新制——快照零面断言·不铸诗人史实背景行·只登处士面域空首引）；净句七针通鑑/史部恰零；正文第二引第三十五例零重开；KNOWN 零如实记录第四十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-193-person' AS id, 'BACKGROUND' AS entity_type, '193-person' AS slug, '这个人：两史零面与一个字处士' AS title, '四层处境背景（阶段 D 第 68 首·五绝四句 **1/1/1/1 每层一句**——V086 七绝同形制）；史实句均有逐字引证；系年第六十二次判决（不考本诗系年——**零通鑑窗口**·无年标题断言；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-193——V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；V082/V084/V085/V086 同型第五枚·与 V083 零新建成两制）；**异文面页名第一枚**（选本页何面「一聲何滿子」+页名何滿子__張祜_——何面全快照只两文件有面断言·河面「一聲河滿子」qts 恰三·三面逐字断言·只登记不裁决）；四行逐行无标点制 12 页闭域含本页；ws 形制多面（title=[[ 恰 11/notes 反序恰 10/**小写类目面第一枚** 恰 4/section 空值/author plain——V048 不升格）；**曲调源出面第一枚**（同卷 vol511 宫妓死事三净句·只登不挪）+**诗注全引第一枚**（vol523 韦庄注全引本诗四句·注用何面·{{*|}} 477 处只档扫）；**两史零面**（诚实记账新制——快照零面断言·不铸诗人史实背景行·只登处士面域空首引）；净句七针通鑑/史部恰零；正文第二引第三十五例零重开；KNOWN 零如实记录第四十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-193-scene' AS id, 'bg-193-scene' AS subject_id, 'context' AS property_key, '三面存原样入引：选本页 <poem> 四行逐行无标点**何面**（12 页无标点制闭域含本页）、卷511 ===宮詞二首=== 块其一四行**河面**（与存储/json 逐字全同断言·V018 KNOWN 零重开）、存储面（=选本 json 两联）在册对照；**异文面页名第一枚**（何滿子__張祜_——页名承载异文读法）；何面全快照只两文件有面断言；河面「一聲河滿子」qts 恰三断言；净句七针通鑑/史部恰零；正文第二引第三十五例零重开' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-193-city' AS id, 'bg-193-city' AS subject_id, 'context' AS property_key, 'ws 页面形制多面入引：title=[[ 链接面恰 11 闭域含本页+section 空值+author plain 两式；notes **反序**恰 10 页闭域含本页（正序 47 页只档扫·50% 串他页在册 V073 判例只对照）；**小写类目面第一枚**（[[category: 恰 4 页闭域含本页）；{{唐朝作品}} 313 页只档扫不升格 V048；**恰新建 source 一枚 source-ws-t300-193**（V018 走 vol-raw 选本页无源——audit 恰一枚/回滚恰删一枚——V082/V084/V085/V086 同型第五枚·与 V083 两制）；组诗第二首 ws 零页面只登账' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-193-world' AS id, 'bg-193-world' AS subject_id, 'context' AS property_key, '曲调源出面第一枚（同卷 vol511）：源出段三净句入引各恰一（請對上歌一曲以泄其憤/乃歌《一聲河滿子》亟立殞/脈尚溫而腸已絕）——本事讲曲名由来只登不挪；**诗注全引第一枚**：vol523 韦庄酬诗行+行末注全引本诗四句（注用何面——何面两文件账之一）；{{*|}} 477 处只档扫；不连不断（同代酬答面史部不裁先后）；净句通鑑/史部恰零；**零通鑑窗口**（无年标题断言·零铸造不变量）；对照判决非史实因果' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-193-person' AS id, 'bg-193-person' AS subject_id, 'context' AS property_key, '**两史零面**（诚实记账新制）：快照「張祜」「何滿子」「河滿子」全史部+通鑑零面断言——不铸诗人史实背景行；只登**处士面**：vol523 酬诗锚「處士」域空首引（张祜社会身份面只此一针）；V018 署名 claim 挂 PENDING 零重开（锚不含作者名——归属依卷编排体例更弱一档只对照）；KNOWN 零如实记录第四十三例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-193-scene' AS subject_id, 'context' AS property_key, 'claim-bg-193-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-193-city' AS subject_id, 'context' AS property_key, 'claim-bg-193-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-193-world' AS subject_id, 'context' AS property_key, 'claim-bg-193-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-193-person' AS subject_id, 'context' AS property_key, 'claim-bg-193-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-193-scene' AS id, 'work-t300-193' AS work_id, 'SCENE' AS layer, '**一个字把页名也变了（异文面页名第一枚）**：三面账——存储面（V018 四行，version_code=vol-raw）作「一聲**河**滿子」；御定卷页面（vol511「===宮詞二首===」块其一四行）与存储**逐字全同**（生成断言——V018「正文与卷页逐字一致」之 KNOWN 在册零重开）；选本页四行逐行无标点（12 页闭域含本页——本册页制两制之一）作「一聲**何**滿子」——**页名本身即异文面**（何滿子__張祜_——此前异文账诸面都在文内，首次有页名承载异文读法第一枚）。何面全快照只**两文件**有面（本选本页三处+vol523 韦庄注一处——断言）；河面「一聲河滿子」qts 恰三（本诗行/同卷曲调源出段/同卷另一首《偶因》诗面）。**只登记不裁决**——何/河谁正谁异，史部不裁。正文第二引第三十五例：V018 句读式「故國三千里，……雙淚落君前。」一引在先零重开硬断言。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-193-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-193-city' AS id, 'work-t300-193' AS work_id, 'CITY' AS layer, '**页面形制在此页攒了四面**：title 字段是 wikilink（「| title    = [[何滿子]]」——title=[[ 恰 11 页闭域含本页——链接面与本页 author 字段 plain「張祜」同页成两式）；section 字段空值（页名接过题的功能）；notes **反序**「{{唐詩三百首}}{{Textquality|50%}}」（反序恰 10 页闭域含本页——正序 50%+三百首恰 47 页只档扫——50% 串他页在册 V073 判例只对照）；类目**小写**（[[category:何滿子]] 等三行——小写 category 恰 4 页闭域含本页——**小写类目面第一枚**）。{{唐朝作品}} 导航模板只登不升格（V048）。**恰新建 source 一枚**：source-ws-t300-193——此诗 V018 立正文走卷页路（vol-raw 底本卷511），选本页此前从无源行，本迁移第一次立之（audit 断言恰一枚 poetry_source INSERT、回滚恰删此一枚；V082/V084/V085/V086 同型第五枚——与 V083 零新建成两制）。组诗第二首「自倚能歌日」只在卷面（ws 零页面——同锚块两首只登一账）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-193-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-193-world' AS id, 'work-t300-193' AS work_id, 'WORLD' AS layer, '**曲调名的源出本事就在底本同一卷（曲调源出面第一枚）**：「何滿子/河滿子」曲调名源出段就在 vol511（与诗同卷）——宫妓将缢，「**妾嘗藝歌，請對上歌一曲以泄其憤。**」，「**乃歌《一聲河滿子》，亟立殞。**」「**脈尚溫而腸已絕。**」——曲名与宫中死事的源出面只登不挪：本事讲曲名由来，不讲本诗所写宫人之事（曲面与诗面两制）。**诗注全引第一枚**：vol523 韦庄酬张祜「**可憐故國三千里，虛唱歌詞滿六宮。**」诗行+行末注「**處士詩曰：「故國三千里，深宮二十年。一聲何滿子，雙淚落君前。」**」——注家把本诗四句全引入注（本册首见注内全引本诗；且注用何面——何面两文件账之一）。{{*|}} 注记体制全 qts 477 处只档扫。**不连不断**：韦庄酬诗与本诗为同代酬答面，史部不裁先后；净句七针通鑑/史部恰零；本迁移**零通鑑窗口**——无年标题断言（零铸造不变量）；对照判决非史实因果。' AS body_text, 'SENIOR' AS audience, 'claim-bg-193-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-193-person' AS id, 'work-t300-193' AS work_id, 'PERSON' AS layer, '**两史零面（诚实记账新制）**：张祜于旧史/新史文苑传皆无传——快照「張祜」「何滿子」「河滿子」全史部+通鑑**零面**断言；仇注系杜集注亦零——本迁移**不铸诗人史实背景行**（快照无面即无面，不从他书补面）。只登**处士面**：vol523 韦庄酬诗锚「===酬[[Author:張祜|張祜]]**處士**見寄長句四韻===」（域空首引——张祜社会身份面只此一针）。V018 署名 claim挂 PENDING 零重开不碰（锚「===宮詞二首===」不含作者名——归属依卷编排体例更弱一档，V018 判定只对照）。KNOWN 零如实记录第四十三例（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-193-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文 ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-193-scene' AS claim_id, 'source-ws-t300-193' AS source_id, '选本页 <poem> 四行逐行无标点制存原样（**何面**——页名即异文面第一枚；12 页无标点制闭域含本页；何面全快照只两文件有面断言；只登记不裁决；此页 V087 第一次立源——恰新建一枚）' AS locator, '故國三千里
深宮二十年
一聲何滿子
雙淚落君前' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-193-scene' AS claim_id, 'source-quantangshi-511' AS source_id, '卷511 ===宮詞二首=== 块其一四行存原样（**河面**——与存储/json 逐字全同断言·V018 KNOWN 零重开；锚「===宮詞二首===」域[V018]只对照不引；其二「自倚能歌日」同块只登不入引）' AS locator, '故國三千里，深宮二十年。
一聲河滿子，雙淚落君前。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-193-city' AS claim_id, 'source-ws-t300-193' AS source_id, 'header title(链接面)+section(空值)+author(plain) 三行（title=[[ 恰 11 闭域含本页）；notes 反序行（恰 10 闭域含本页——50% 串他页在册只对照）；小写 category 三行（恰 4 闭域含本页——小写类目面第一枚；整理者动作不升格 V048）' AS locator, '| title    = [[何滿子]]
| section  =
| author   = 張祜……| notes    = {{唐詩三百首}}{{Textquality|50%}}……[[category:何滿子]]
[[category:唐詩]]
[[category:五言絕句]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-193-world' AS claim_id, 'source-quantangshi-511' AS source_id, '曲调源出段三净句各恰一（同卷 vol511——**曲调源出面第一枚**；本事讲曲名由来只登不挪；与诗同卷断言在生成段）' AS locator, '乃歌《一聲河滿子》，亟立殞。……脈尚溫而腸已絕。……妾嘗藝歌，請對上歌一曲以泄其憤。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-193-world' AS claim_id, 'source-quantangshi-523' AS source_id, '韦庄酬张祜诗行「故國三千里」面+行末注**全引本诗四句**（**诗注全引第一枚**——注用何面；同卷酬答面不连不断；对照判决非史实因果）' AS locator, '可憐故國三千里，虛唱歌詞滿六宮。……{{*|處士詩曰：「故國三千里，深宮二十年。一聲何滿子，雙淚落君前。」}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-193-person' AS claim_id, 'source-quantangshi-523' AS source_id, '韦庄酬诗锚「**處士**」面（域空首引——张祜社会身份面只此一针；两史零面断言在生成段——不铸诗人史实背景行；注源复用零新建）' AS locator, '===酬[[Author:張祜|張祜]]處士見寄長句四韻===' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（五绝四句 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-193-scene' AS background_id, 'text-work-t300-193-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-193-city' AS background_id, 'text-work-t300-193-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-193-world' AS background_id, 'text-work-t300-193-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-193-person' AS background_id, 'text-work-t300-193-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 87, 'Zhang Hu''s "Palace Words (I)" (work-t300-193) background layers (stage-D poem 68; five-character quatrain, four lines, 1/1/1/1 one line per layer — same shape as V086''s quatrain). Dating verdict sixty-second: this migration has ZERO Tongjian windows — no year-head assertion at all (zero minting). NEW SOURCE, exactly one: source-ws-t300-193 (V018 established the text through volume vol511, vol-raw; the anthology page never had a source row) — fifth of its kind with V082/V084/V085/V086, paired against V083''s zero into two regimes. VARIANT-READING-IN-THE-PAGE-NAME, first of its kind: the stored face (= selection-json) and volume vol511 read 河滿子, while the anthology page (何滿子__張祜_.txt) reads 何滿子 — and the PAGE NAME itself carries the variant reading (first time a page name bears a variant). The He-reading has face on exactly two files in the whole snapshot (this ws page, 3 occurrences + the vol523 Wei Zhuang note, 1 occurrence — asserted); the He-river reading 一聲河滿子 appears exactly three times in the qts (this poem''s line + the tune-origin passage + another poem in the same volume). FOUR-LINE-UNPUNCTUATED page format (12-page closed set including this page). WS PAGE-LEVEL FORMAT FACES: title field is a wikilink (| title    = [[何滿子]], 11-page closed set), section field empty, notes line REVERSED ({{唐詩三百首}}{{Textquality|50%}}, 10-page closed set vs 47 normal-order), lowercase categories ([[category:何滿子]] etc., 4-page closed set — lowercase-category face first instance). TUNE-ORIGIN IN THE SAME VOLUME, first of its kind: the story behind the tune name (the palace woman asked to sing one song before execution — 乃歌《一聲河滿子》，亟立殞) sits in vol511 itself, the same volume as the poem; ledgered, never relocated (the story explains the tune''s name, not this poem''s palace woman). COMMENTARY QUOTING THE WHOLE POEM, first of its kind: Wei Zhuang''s reply poem in vol523 ends its line with a note quoting all four lines of this very poem (and the note uses the He-reading — one of the two He-face files). PERSON: ZERO FACE IN THE TWO HISTORIES (honest-ledger new regime) — Zhang Hu has no biography in either dynastic history''s literary section in the snapshot (asserted zero); no Qiu-note face either (it is a Du Fu commentary) — this migration therefore mints NO poet-history background rows and only ledger the "处士" (unofficial scholar) face from Wei Zhuang''s reply-poem anchor (domain-empty first citation). KNOWN zero honestly recorded (forty-third instance); body use-ceiling thirty-fifth instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 87);
COMMIT;
