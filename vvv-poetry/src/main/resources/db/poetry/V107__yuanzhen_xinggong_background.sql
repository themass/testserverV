-- V107：《行宮》(work-t300-047·署名元稹) 四层背景（阶段 D 第 88 首·同文两立·无行断链态·一作面）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V106 已执行
--       （work-t300-047 与其 text-work-t300-047-ws 四行（version_code=ws-raw——V018 立此诗走**页面路**：
--       页源 source-ws-t300-047 已 V018 立（edition 字段记着底本 全唐詩/卷410|type=詩）——**本迁移零枚
--       新建**（第十例）；**同文两立**：work-t300-009《故行宮》王建走 vol301 卷面路（source-quantangshi-301
--       已立在册——复用），两套存储四行逐字节全同断言（生成时硬断言——选本 json 双收 [8]/[46]）；
--       claim-t300-047-text 之 KNOWN 句读式「寥落古行宮，……閑坐說玄宗。」在册零重开不碰（009 名下同款
--       句读式亦在册零重开不碰）；claim-t300-009 之锚引「卷301_23故行宮王建」在册零重开不碰（本迁移引
--       vol301 原块面「《故行宮》王建…」——归一化锚与原块面两本账）；source-zizhi-tongjian-events
--       （V015 立——复用上元元年两面）；person-tang-yuan-zhen（V018 立·V106 复用——PENDING 照登）；
--       person-tang-wang-jian（V018 立——PENDING 照登零重开）；判例在册句（V018 009/047 两引、045/028/036/
--       037/189/048 句读式、V077 梨花段与金昌緒诸面、V101–V106 诸面、V015 本紀馬嵬段、V016 传面、类目针
--       V065/V079/V059——只对照不重开）。
--
-- 数据源（可复现）：emit_v107.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/行宮.txt（老式 header |times=/|from=卷410/|type= 面+notes「一作王建詩」面+<poem> 四行零标记面）
--   +全唐詩快照卷301（王建《故行宮》原始块面——009 底本在册）+vol578（温集「一作王建詩」撞面只登账）
--   +通鑑 tj-221（上元元年「上皇愛興慶宮…」+「…舊宮人皆不能留左右」——window 上元断言）
--   +选本 json（第 009 与 045…46 首——双收断言）+V018 存储面重建（009/047 逐字节全同=json 两段断言）
--   +fetch.log（「410」零行——无行断链态断言；缺卷六两态各三闭域；卷301 在册恰一行）+负证（一作王建詩
--   qts恰一落点 vol578·白頭宮女 qts1/tj0/hist0/ws1·舊宮人 qts3/tj恰一/hist0/ws0·王建史部七面军阀语境+
--   parse 面复查·王建 tj 最早卷 254·词账 qts146/tj107/hist7/ws2·装置闭域 2/3/255/23）+既有迁移引文域
--   逐句查重——在册零重开、复用三源在册前提全部生成时断言。**系年第八十二次判决**：本诗零窗口立年——
--   通鑑面自有年（上元元年），诗不借——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（SCENE vol301 原块面+页面 <poem> 面两立对；
--   CITY 老式 header 参数行；WORLD 通鑑上元元年两面；PERSON 页注一作面）+ 4 background_line（四句绝句
--   **1/1/1/1**：scene→1 city→2 world→3 person→4，绑 text-work-t300-047-ws 的 4 行）
--   + **零枚新建 source**（第十例——三源复用）+ 不碰 poetry_text_line。
-- 不做：**不新建任何 source**（ws-047/quantangshi-301/tongjian 三源复用）；**不给诗铸 time.span、不写
--   event.name、不挂 written_during、零 poetry_relation 行**——见下；**不合并 009/047、不裁决署名**——见下。
--
-- 诚实边界（这首的边界是「选本收了它两遍、底本连尝试都没有、署名页上带一作」）：
--   * **两立不合并**：009/047 各是完整一尊——选本的账由两套在册面各自承载，合并才是造假；
--   * **归一化锚≠原块面**：V018 的锚串是归一化写法，本迁移引的是卷页原始块面——两本账并存；
--   * **无行态不判原因**：fetch 无 410 行=抓取史的一页空白——不猜为何无行，只登零行事实；
--   * **一作照登不裁决**：「一作王建詩」是页面存疑面——归属之争不由本迁移判决，两 PENDING 照登；
--   * **撞名不并账**：史部王建（军阀/parse）与诗人王建是两个账主——词账分登绝不混引；
--   * **通鑑两面不坐实宫女的闲坐**：被遣散的舊宮人是史面坐标，不是詩中宮女的注脚；
--   * KNOWN 零如实记录（第六十三例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V106
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 106，不含 107
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-047-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-047','source-quantangshi-301',
--     'source-zizhi-tongjian-events');                                   -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-047-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-047-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-047';                                  -- 4（1/1/1/1 绑四行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-047-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-047-%';  -- 5
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-047'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-047';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-047-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V107_rollback.sql（按 id 全枚举删除；**零 source 删除**——本迁移零枚新建（第十例），
--   ws-047/quantangshi-301/tongjian-events 诸源系 V018/V015 所立——绝不删；
--   work-t300-047 与 work-t300-009 本体及其 text_line 都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：零枚新建（第十例——三源全复用） ----------

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-047-scene' AS id, 'BACKGROUND' AS entity_type, '047-scene' AS slug, '眼前：同一首诗，选本收了两遍' AS title, '四层处境背景（阶段 D 第 88 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**同文两立（判例第一枚）**：选本自收两首同一诗——009《故行宮》王建与 047《行宮》元稹（json 双收断言）——两套存储四行逐字节全同机器断言，双重遗产照立两尊不合并不裁决；vol301 王建原块面「《故行宮》王建…」首引（V018 只立归一化锚与句读式——零重开）；**无行断链态（断链谱系第二态）**：页自书 from=全唐詩/卷410 而 fetch.log 全文「410」零行断言（不同于 V106 卷404 的FAILED 恰一态）；缺卷六闭域两态各三断言（FAILED 130/404/435+无行 162/410/670）；页老式 header |times=/|from=/|type= 恰 2 页闭域断言；**詩里閑坐的宮女，史里被遣散的舊宮人**：通鑑上元元年两面首引（舊宮人 tj 恰一断言·window 上元·只立该段纪年）——宮女說的玄宗在史里的身份是被安置被迁的上皇（興慶宮 19/玄宗 tj73/hist51 大词只登账）；白頭宮女 qts1/tj0/hist0/ws1——詩中人只在詩里在册断言；**一作面（署名存疑判例）**：页注直书「一作王建詩」（notes 一作X詩 恰 3 页闭域）+疑词不专属断言（qts 恰一落点 vol578 温集另一首——本诗名下qts 零此式）+撞名谱系断言（史部王建恰两卷七面全晚唐军阀语境+一面「先王建都」parse——诗人王建两唐书无传·200 字窗诗人标记零复查·通鑑王建最早卷 254 时代分离）；两署名 PENDING 照登零重开；正文第二引第五十五例零重开；**零枚新建源（第十例）**（三源复用——回滚零删源断言·卷301 在册恰一行不断链）；KNOWN 零如实记录第六十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-047-city' AS id, 'BACKGROUND' AS entity_type, '047-city' AS slug, '这座城：页上写的底本，连尝试记录都没有' AS title, '四层处境背景（阶段 D 第 88 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**同文两立（判例第一枚）**：选本自收两首同一诗——009《故行宮》王建与 047《行宮》元稹（json 双收断言）——两套存储四行逐字节全同机器断言，双重遗产照立两尊不合并不裁决；vol301 王建原块面「《故行宮》王建…」首引（V018 只立归一化锚与句读式——零重开）；**无行断链态（断链谱系第二态）**：页自书 from=全唐詩/卷410 而 fetch.log 全文「410」零行断言（不同于 V106 卷404 的FAILED 恰一态）；缺卷六闭域两态各三断言（FAILED 130/404/435+无行 162/410/670）；页老式 header |times=/|from=/|type= 恰 2 页闭域断言；**詩里閑坐的宮女，史里被遣散的舊宮人**：通鑑上元元年两面首引（舊宮人 tj 恰一断言·window 上元·只立该段纪年）——宮女說的玄宗在史里的身份是被安置被迁的上皇（興慶宮 19/玄宗 tj73/hist51 大词只登账）；白頭宮女 qts1/tj0/hist0/ws1——詩中人只在詩里在册断言；**一作面（署名存疑判例）**：页注直书「一作王建詩」（notes 一作X詩 恰 3 页闭域）+疑词不专属断言（qts 恰一落点 vol578 温集另一首——本诗名下qts 零此式）+撞名谱系断言（史部王建恰两卷七面全晚唐军阀语境+一面「先王建都」parse——诗人王建两唐书无传·200 字窗诗人标记零复查·通鑑王建最早卷 254 时代分离）；两署名 PENDING 照登零重开；正文第二引第五十五例零重开；**零枚新建源（第十例）**（三源复用——回滚零删源断言·卷301 在册恰一行不断链）；KNOWN 零如实记录第六十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-047-world' AS id, 'BACKGROUND' AS entity_type, '047-world' AS slug, '这个天下：宫女说的玄宗，史书里叫上皇' AS title, '四层处境背景（阶段 D 第 88 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**同文两立（判例第一枚）**：选本自收两首同一诗——009《故行宮》王建与 047《行宮》元稹（json 双收断言）——两套存储四行逐字节全同机器断言，双重遗产照立两尊不合并不裁决；vol301 王建原块面「《故行宮》王建…」首引（V018 只立归一化锚与句读式——零重开）；**无行断链态（断链谱系第二态）**：页自书 from=全唐詩/卷410 而 fetch.log 全文「410」零行断言（不同于 V106 卷404 的FAILED 恰一态）；缺卷六闭域两态各三断言（FAILED 130/404/435+无行 162/410/670）；页老式 header |times=/|from=/|type= 恰 2 页闭域断言；**詩里閑坐的宮女，史里被遣散的舊宮人**：通鑑上元元年两面首引（舊宮人 tj 恰一断言·window 上元·只立该段纪年）——宮女說的玄宗在史里的身份是被安置被迁的上皇（興慶宮 19/玄宗 tj73/hist51 大词只登账）；白頭宮女 qts1/tj0/hist0/ws1——詩中人只在詩里在册断言；**一作面（署名存疑判例）**：页注直书「一作王建詩」（notes 一作X詩 恰 3 页闭域）+疑词不专属断言（qts 恰一落点 vol578 温集另一首——本诗名下qts 零此式）+撞名谱系断言（史部王建恰两卷七面全晚唐军阀语境+一面「先王建都」parse——诗人王建两唐书无传·200 字窗诗人标记零复查·通鑑王建最早卷 254 时代分离）；两署名 PENDING 照登零重开；正文第二引第五十五例零重开；**零枚新建源（第十例）**（三源复用——回滚零删源断言·卷301 在册恰一行不断链）；KNOWN 零如实记录第六十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-047-person' AS id, 'BACKGROUND' AS entity_type, '047-person' AS slug, '这个人：一作王建——史书里的王建不是他' AS title, '四层处境背景（阶段 D 第 88 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**同文两立（判例第一枚）**：选本自收两首同一诗——009《故行宮》王建与 047《行宮》元稹（json 双收断言）——两套存储四行逐字节全同机器断言，双重遗产照立两尊不合并不裁决；vol301 王建原块面「《故行宮》王建…」首引（V018 只立归一化锚与句读式——零重开）；**无行断链态（断链谱系第二态）**：页自书 from=全唐詩/卷410 而 fetch.log 全文「410」零行断言（不同于 V106 卷404 的FAILED 恰一态）；缺卷六闭域两态各三断言（FAILED 130/404/435+无行 162/410/670）；页老式 header |times=/|from=/|type= 恰 2 页闭域断言；**詩里閑坐的宮女，史里被遣散的舊宮人**：通鑑上元元年两面首引（舊宮人 tj 恰一断言·window 上元·只立该段纪年）——宮女說的玄宗在史里的身份是被安置被迁的上皇（興慶宮 19/玄宗 tj73/hist51 大词只登账）；白頭宮女 qts1/tj0/hist0/ws1——詩中人只在詩里在册断言；**一作面（署名存疑判例）**：页注直书「一作王建詩」（notes 一作X詩 恰 3 页闭域）+疑词不专属断言（qts 恰一落点 vol578 温集另一首——本诗名下qts 零此式）+撞名谱系断言（史部王建恰两卷七面全晚唐军阀语境+一面「先王建都」parse——诗人王建两唐书无传·200 字窗诗人标记零复查·通鑑王建最早卷 254 时代分离）；两署名 PENDING 照登零重开；正文第二引第五十五例零重开；**零枚新建源（第十例）**（三源复用——回滚零删源断言·卷301 在册恰一行不断链）；KNOWN 零如实记录第六十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-047-scene' AS id, 'bg-047-scene' AS subject_id, 'context' AS property_key, '同文两立（判例第一枚）：json 双收断言（[8] 故行宮王建/[46] 行宮元稹）+两套存储四行逐字节全同机器断言——双重遗产照立两尊不合并不裁决；页面零校记标记断言+拆半==存储断言；vol301 王建原块面首引（V018 归一化锚/句读式在册零重开）；正文第二引第五十五例；四句 1/1/1/1' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-047-city' AS id, 'bg-047-city' AS subject_id, 'context' AS property_key, '无行断链态（断链谱系第二态）：页自书 from=卷410 而 fetch 全文「410」零行断言+vol410 不在快照断言；缺卷六闭域两态各三断言（FAILED 130/404/435+无行 162/410/670）；老式 header |times=/|type= 恰 2 页闭域断言；类目 255/23 页闭域已引只登账；零枚新建源（第十例——三源复用回滚零删源断言）；卷301 在册恰一行不断链断言' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-047-world' AS id, 'bg-047-world' AS subject_id, 'context' AS property_key, '通鑑上元元年两面首引（上皇愛興慶宮/舊宮人不能留左右——舊宮人 tj 恰一断言·window 上元·只立该段纪年）；白頭宮女词账 qts1/tj0/hist0/ws1（詩中人只在詩里在册）；大词只登账（興慶宮 19/玄宗 tj73 hist51）；坐标对照不坐实断言；系年第八十二次判决·零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-047-person' AS id, 'bg-047-person' AS subject_id, 'context' AS property_key, '一作面（署名存疑判例）：页注「一作王建詩」恰一断言+notes 一作X詩 恰 3 页闭域断言；疑词不专属：qts恰一落点 vol578 温集另一首断言（本诗名下 qts 零此式）；撞名谱系：史部王建恰两卷七面全军阀语境+「先王建都」parse 断言·诗人标记零复查·通鑑王建最早卷 254 时代分离断言；两署名 PENDING 照登零重开；KNOWN 零如实记录第六十三例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-047-scene' AS subject_id, 'context' AS property_key, 'claim-bg-047-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-047-city' AS subject_id, 'context' AS property_key, 'claim-bg-047-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-047-world' AS subject_id, 'context' AS property_key, 'claim-bg-047-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-047-person' AS subject_id, 'context' AS property_key, 'claim-bg-047-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-047-scene' AS id, 'work-t300-047' AS work_id, 'SCENE' AS layer, '**同文两立（判例第一枚）**：选本自己收了两首同一诗——009《故行宮》署名王建、047《行宮》署名元稹，json 双收断言（[8]/[46] 两段两两相连各对存储断言）；两套 work/text/claims 的存储四行**逐字节全同**机器断言——**选本的双重遗产照立两尊，不合并、不裁决**。本页 <poem> 面零校记标记断言+拆半==存储断言；vol301 王建块面首引断言（V018 只在 009 名下立过归一化锚「卷301_23故行宮王建」与句读式——原块面「《故行宮》王建」今首引，句读式零重开硬断言）。**正文第二引第五十五例**：V018 句读式「寥落古行宮，……閑坐說玄宗。」在册零重开不碰。四句绝句形制 **1/1/1/1**' AS body_text, 'PRIMARY' AS audience, 'claim-bg-047-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-047-city' AS id, 'work-t300-047' AS work_id, 'CITY' AS layer, '**无行断链态（断链谱系第二态）**：本页自书 from=全唐詩/卷410，而 fetch.log 全文「410」**零行**断言+ vol410 不在快照断言——不同于卷404 的「FAILED 恰一」（V106 自证断链第一态），410 是**连尝试记录都没有**的无行态；缺卷六闭域：FAILED 态恰三（130/404/435）+无行态恰三（162/410/670）断言——断链也有账，账有两种记法。页老式 header 参数行（|times=唐/|from=/|type= 一行三件）**恰 2 页闭域**断言；类目两行**有**类目断言（Category:唐詩 恰 255 页/五言絕句 恰 23 页闭域——类目针 V065/V079/V059 已引在先只登账零重开）。**零枚新建源（第十例）**：ws-047/quantangshi-301/tongjian 三源复用（回滚零删源断言）；009 底本卷301 在册恰一行断言（不断链）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-047-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-047-world' AS id, 'work-t300-047' AS work_id, 'WORLD' AS layer, '**詩里閑坐的宮女，史里被遣散的舊宮人**：通鑑上元元年两面首引——「上皇愛興慶宮，自蜀歸，即居之」+李輔國遷上皇後「陳玄禮、高力士及舊宮人皆不能留左右」（舊宮人 tj 全快照**恰一**断言·window 上元断言·只立该段纪年）。詩的白頭宮女所說之「玄宗」，通鑑里的正式身份是**上皇**——被安置、被遷居、侍衛被撤的上皇（興慶宮 tj 恰 19 页/玄宗 tj73/hist51 大词只登账断言）。词账对照：白頭宮女 qts1/tj0/hist0/ws1——詩中人只在詩里在册断言。坐标对照不坐实：宮女的閑坐不是通鑑那一行的注脚。系年第八十二次判决：本诗零窗口立年——**零铸造不变量**（通鑑面自有年，诗不借）' AS body_text, 'SENIOR' AS audience, 'claim-bg-047-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-047-person' AS id, 'work-t300-047' AS work_id, 'PERSON' AS layer, '**一作面（署名存疑判例）**：页注直书「一作王建詩」断言——署名存疑写在页面上；notes 内「一作X詩」式**恰 3 页闭域**断言（春思/行宮/過香積寺）。疑词不专属此诗：「一作王建詩」qts 恰一落点是**温庭筠集另一首**（vol578 經李徵君故居注面）断言——词账不得并计（本诗名下 qts 零此式）。**撞名谱系**：史部「王建」恰两卷七面断言全是晚唐军阀语境（xts190 六面節度使/將/軍）+一面「先王建都」parse 断言——**诗人王建在两唐书无传**（七面 ±200 字窗诗人标记零复查断言）；通鑑王建面时代最早卷 254（晚唐）——与诗人时代分离断言。两署名 person-tang-yuan-zhen / person-tang-wang-jian 俱 V018 已立 PENDING 照登零重开断言——归属之争不由本迁移判决。KNOWN 零如实记录第六十三例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-047-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 两立对；CITY 老式参数行；WORLD 上元元年两面；PERSON 一作面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-047-scene' AS claim_id, 'source-quantangshi-301' AS source_id, 'vol301 王建《故行宮》原始块面（题名+缩进四行——009 名下 V018 只立归一化锚与句读式，原块面首引断言在生成段；同文两立逐字节全同断言在生成段；本源 V018 已立——复用零新建）' AS locator, '《故行宮》王建 

　　寥落古行宮，宮花寂寞紅。白頭宮女在，閑坐說玄宗。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-047-scene' AS claim_id, 'source-ws-t300-047' AS source_id, '选本页 <poem> 四行标点面（零 {{另|}} 标记断言见生成段——与 vol301 块拆半互证逐字节全同；页源 V018 已立——复用零新建；V018 句读式在册零重开不碰）' AS locator, '<poem>
寥落古行宮，宮花寂寞紅。
白頭宮女在，閑坐說玄宗。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-047-city' AS claim_id, 'source-ws-t300-047' AS source_id, '页老式 header 参数行（|times=唐|from=全唐詩/卷410|type=詩——恰 2 页闭域断言+无行断链态 fetch 凭证在生成段；类目两行只登账不引入断言见生成段）' AS locator, '|times=唐|from=全唐詩/卷410|type=詩' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-047-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑上元元年两面：「上皇愛興慶宮，自蜀歸，即居之」……李輔國遷上皇后「陳玄禮、高力士及舊宮人皆不能留左右」（舊宮人 tj 恰一断言在生成段；window 上元断言·只立该段纪年；与詩的白頭宮女只作坐标对照不坐实断言；本源 V015 已立——复用零新建）' AS locator, '上皇愛興慶宮，自蜀歸，即居之。……陳玄禮、高力士及舊宮人皆不能留左右。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-047-person' AS claim_id, 'source-ws-t300-047' AS source_id, '页注面（75% 评级紧接「一作王建詩」——一作面判例恰一断言；疑词撞面 qts 落点 vol578 只登账不引入断言见生成段；两署名 PENDING 照登断言见生成段）' AS locator, '| notes    ={{Textquality|75%}}一作王建詩' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（四句绝句 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-047-scene' AS background_id, 'text-work-t300-047-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-047-city' AS background_id, 'text-work-t300-047-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-047-world' AS background_id, 'text-work-t300-047-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-047-person' AS background_id, 'text-work-t300-047-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 107, 'The "Traveling Palace" (work-t300-047; attributed 元稹 here) background layers (stage-D poem 88; quatrain, bgline 1/1/1/1). Dating verdict eighty-second: zero windows for the poem — the Tongjian faces carry their own year (上元 1), the poem borrows none — zero minting. THE SAME POEM ENTHRONED TWICE (first precedent): the anthology itself carries this poem twice — 009 "Former Traveling Palace" under Wang Jian and 047 "Traveling Palace" under Yuan Zhen; the two stored quatrains are byte-for-byte identical (machine-asserted) — we enthrone both copies of the double inheritance without merging or adjudicating. THE ABSENT-TRY BROKEN LINK (second state): the page self-declares from=juan-410, and the fetch log contains ZERO occurrences of "410" — not even a FAILED attempt (contrast juan-404 in V106, which has exactly one FAILED line); the six missing volumes split into exactly three FAILED-state + exactly three no-line-state — broken links also have a ledger, kept in two hands. WORLD: the palace woman idling in the poem versus the dismissed old palace people of Tongjian (上元 1: the Retired Emperor loves Xingqing Palace and dwells there after returning from Shu; after Li Fuguo''s coup Chen Xuanli, Gao Lishi and the old palace people can no longer stay by his side — 舊宮人 exactly one face in the whole tongjian, window, only that segment dated); the 玄宗 the woman talks about is, in history, the shanghuang — big words registered without quoting (興慶宮 19, 玄宗 tj73/hist51); 白頭宮女 exists in the snapshot only inside the poems. THE "SOME SAY WANG JIAN" FACE (signature-doubt precedent): the page note openly says 一作王建詩; the phrase 一作王建詩 appears exactly once in the collection — under Wen Tingyun''s different poem (vol578), so the doubt-phrase is not exclusive and ledgers must not merge; and the name collision: the history departments'' Wang Jian (7 faces, xts190 warlord context + one 先王建都 parse) is never the poet (zero poet-tags within 200-char windows; earliest tongjian volume 254 — era-separated). Both person nodes stand PENDING since V018; the attribution fight is not this migration''s verdict. ZERO NEW SOURCES (tenth instance; rollback deletes no source). Body use-ceiling fifty-fifth. KNOWN zero honestly recorded (sixty-third instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 107);
COMMIT;
