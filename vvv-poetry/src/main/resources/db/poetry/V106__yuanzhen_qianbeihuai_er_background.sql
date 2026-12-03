-- V106：元稹《遣悲懷三首 二》(work-t300-045) 四层背景（阶段 D 第 87 首·页面自证断链·悼亡者零面）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V105 已执行
--       （work-t300-045 与其 text-work-t300-045-ws 八行（version_code=ws-raw——V018 立此诗走**页面路**：
--       页源 source-ws-t300-045 已 V018 立（edition 字段即记着底本 全唐詩/卷404）——**本迁移零枚新建**
--       （第九例）；页面 {{另|皆|都}} 重演取首读「皆」拆半逐字节全同存储八行=选本 json 四段两两相连断言
--       （生成时硬断言——V018 政策重演在政策本家）；claim-t300-045-text 之 KNOWN 句读式
--       「昔日戲言身後意，……貧賤夫妻百事哀。」在册零重开不碰；source-zizhi-tongjian-events（V015 立——
--       复用敷水驛面）；source-jiutangshu-wenyuan（V016 立——复用文苑傳序面）；source-xintangshu-wenyi
--       （V016 立——复用文藝傳序面）；person-tang-yuan-zhen（V018 已立，归属 PENDING——照登零重开）；
--       判例在册句（V018 045 两引与 028/036/037/189/048 句读式、V016 李商隱传诸面、V071 悼亡账与哥舒翰面、
--       V081 元稹语论杜甫面、V101–V105 诸面、V015 本紀馬嵬段、类目针 V065/V079/V059/V078——只对照不重开）。
--
-- 数据源（可复现）：emit_v106.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V016/V018 依赖面不断链）：
--   ws-poems/遣悲懷之二.txt（页头 from=/连环/Textquality 面+<poem> 八行 {{另|皆|都}} 标记原面+行尾空格面）
--   +通鑑 tj-238（元和初敷水驛面——window 元和断言）+旧唐書 jts-卷190上（文苑傳序对策略面）
--   +新唐書 xts-卷201（文藝傳序诗歌名录面）+选本 json（第 045 首）+V018 存储面重建（八行=页面取首读
--   拆半逐字全同=json 四段断言）+fetch.log（卷404 FAILED 恰一行在册——**断链如实**；from= 声明 11 页/
--   9 卷/FAILED 5 页闭域）+负证（韋叢四语料全零·遣悲懷 qts/tj/hist 全零 ws 恰 7 三页·貧賤夫妻 ws 恰一·
--   針線/婢僕词账·{{另|皆|都}} 恰一页·元稹词账 qts10/tj12/hist6/ws4+通鑑五卷面落点·传面帶韋氏零面复查）
--   +既有迁移引文域逐句查重——在册零重开、复用四源在册前提全部生成时断言。**系年第八十一次判决**：
--   韋氏之卒通鑑零字——诗的悼之年不铸——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（SCENE 页面标记原面；CITY 连环面+from= 面；
--   WORLD 敷水驛仕迹面；PERSON 两序面）+ 8 background_line（七律 **2/2/2/2**：scene→1,2 city→3,4
--   world→5,6 person→7,8，绑 text-work-t300-045-ws 的 8 行）+ **零枚新建 source**（页源已 V018 立）
--   + 不碰 poetry_text_line。
-- 不做：**不新建任何 source**（ws-045/tongjian/两唐书序四源复用——第九例零新建）；**不给诗铸 time.span、
--   不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「底本没抓到、悼的人没记载、年不在史账」）：
--   * **断链是 fetch 的账不是诗的账**：qts 零面=快照缺卷404——不判此诗不传，也不据选本外材料补卷面；
--   * **悼亡者零面照登**：韋叢零面是我们四语料的账——不引外书（传/墓志在快照外）补她的生平；
--   * **取首读是 V018 政策的机械重演**，不裁决皆/都优劣——标记原面照登入引；
--   * **序面不替代传面**：两序记的是对策与诗派——元稹本传诸面在册零重开，本迁移只补序面两枚；
--   * **敷水驛面不坐实诗事**：仕迹是公的坐标，针线婢仆是私的账——两面不连读；
--   * KNOWN 零如实记录（第六十二例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V105
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 105，不含 106
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-045-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-045','source-zizhi-tongjian-events',
--     'source-jiutangshu-wenyuan','source-xintangshu-wenyi');           -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-045-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-045-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-045';                                  -- 8（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-045-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-045-%';  -- 5
--   SELECT COUNT(*) FROM poetry_source WHERE id LIKE 'source-%' AND id NOT IN
--     (SELECT DISTINCT source_id FROM poetry_citation);                 -- 不因本迁移变化（零新建）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-045'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-045';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-045-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V106_rollback.sql（按 id 全枚举删除；**零 source 删除**——本迁移零枚新建（第九例），
--   ws-045/tongjian-events/jts 文苑/xts 文艺诸源系 V018/V015/V016 所立——绝不删；
--   work-t300-045 本体与其 text_line 8 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：零枚新建（第九例——页源 V018 已立，四源全复用） ----------

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-045-scene' AS id, 'BACKGROUND' AS entity_type, '045-scene' AS slug, '眼前：校记取首读，重演在立策的那首诗上' AS title, '四层处境背景（阶段 D 第 87 首·七律八行 **2/2/2/2**）；史实句均有逐字引证；**首读重演在立策之诗上**：045 是 V018 页面路立诗本家——页面 {{另|皆|都}}（ws 恰一页断言）重演取首读「皆」拆半逐字节全同存储八行=json 四段两两相连断言（V102 他处重演、此处重演在政策本家）；页面行 1/3 行尾空格而存储无断言+标记原面照登入引；**页面自证底本断链（判例第一枚）**：页 header 自书 from=全唐詩/卷404 而 fetch 卷404「FAILED both name forms」恰一在册断言——「遣悲懷」qts/tj/hist 全零而 ws 恰 7 三页闭域断言（缺卷账不判不传）；全 ws from= 声明恰 11 页/9 卷闭域/指向 FAILED 恰 5 页断言；组诗互链面首引+七言律詩类目 38 页闭域已引只登账；**悼亡者零面（判例第一枚）**：此诗所悼 韋叢 四语料快照全零断言（逐层机器复查）——诗哭的人在史部通鉴选本里都不存在，她的全部史料是那八行诗；**私物 vs 仕迹**：貧賤夫妻 qts0/tj0/hist0/ws恰一（名句在快照里也只有诗自己在说）+針線/婢僕各恰入账断言；通鑑元和初敷水驛面（恰一·window 元和·只立该段纪年）+元稹通鑑五卷面闭域；**悼亡之年史不载**：韋氏之卒通鑑零字——系年第八十一次判决·零铸造不变量；传主两面在序不在事（jts 对策略+xts 诗歌名录恰一各断言）；person V018 PENDING 照登零重开；正文第二引第五十四例零重开；**零枚新建源（第九例）**（页源 source-ws-t300-045 V018 已立复用——回滚零删源·四复用源零删除断言）；KNOWN 零如实记录第六十二例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-045-city' AS id, 'BACKGROUND' AS entity_type, '045-city' AS slug, '这座城：页面自己说底本是卷404，而那卷没抓到' AS title, '四层处境背景（阶段 D 第 87 首·七律八行 **2/2/2/2**）；史实句均有逐字引证；**首读重演在立策之诗上**：045 是 V018 页面路立诗本家——页面 {{另|皆|都}}（ws 恰一页断言）重演取首读「皆」拆半逐字节全同存储八行=json 四段两两相连断言（V102 他处重演、此处重演在政策本家）；页面行 1/3 行尾空格而存储无断言+标记原面照登入引；**页面自证底本断链（判例第一枚）**：页 header 自书 from=全唐詩/卷404 而 fetch 卷404「FAILED both name forms」恰一在册断言——「遣悲懷」qts/tj/hist 全零而 ws 恰 7 三页闭域断言（缺卷账不判不传）；全 ws from= 声明恰 11 页/9 卷闭域/指向 FAILED 恰 5 页断言；组诗互链面首引+七言律詩类目 38 页闭域已引只登账；**悼亡者零面（判例第一枚）**：此诗所悼 韋叢 四语料快照全零断言（逐层机器复查）——诗哭的人在史部通鉴选本里都不存在，她的全部史料是那八行诗；**私物 vs 仕迹**：貧賤夫妻 qts0/tj0/hist0/ws恰一（名句在快照里也只有诗自己在说）+針線/婢僕各恰入账断言；通鑑元和初敷水驛面（恰一·window 元和·只立该段纪年）+元稹通鑑五卷面闭域；**悼亡之年史不载**：韋氏之卒通鑑零字——系年第八十一次判决·零铸造不变量；传主两面在序不在事（jts 对策略+xts 诗歌名录恰一各断言）；person V018 PENDING 照登零重开；正文第二引第五十四例零重开；**零枚新建源（第九例）**（页源 source-ws-t300-045 V018 已立复用——回滚零删源·四复用源零删除断言）；KNOWN 零如实记录第六十二例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-045-world' AS id, 'BACKGROUND' AS entity_type, '045-world' AS slug, '这个天下：诗存针线婢仆，史记敷水一鞭' AS title, '四层处境背景（阶段 D 第 87 首·七律八行 **2/2/2/2**）；史实句均有逐字引证；**首读重演在立策之诗上**：045 是 V018 页面路立诗本家——页面 {{另|皆|都}}（ws 恰一页断言）重演取首读「皆」拆半逐字节全同存储八行=json 四段两两相连断言（V102 他处重演、此处重演在政策本家）；页面行 1/3 行尾空格而存储无断言+标记原面照登入引；**页面自证底本断链（判例第一枚）**：页 header 自书 from=全唐詩/卷404 而 fetch 卷404「FAILED both name forms」恰一在册断言——「遣悲懷」qts/tj/hist 全零而 ws 恰 7 三页闭域断言（缺卷账不判不传）；全 ws from= 声明恰 11 页/9 卷闭域/指向 FAILED 恰 5 页断言；组诗互链面首引+七言律詩类目 38 页闭域已引只登账；**悼亡者零面（判例第一枚）**：此诗所悼 韋叢 四语料快照全零断言（逐层机器复查）——诗哭的人在史部通鉴选本里都不存在，她的全部史料是那八行诗；**私物 vs 仕迹**：貧賤夫妻 qts0/tj0/hist0/ws恰一（名句在快照里也只有诗自己在说）+針線/婢僕各恰入账断言；通鑑元和初敷水驛面（恰一·window 元和·只立该段纪年）+元稹通鑑五卷面闭域；**悼亡之年史不载**：韋氏之卒通鑑零字——系年第八十一次判决·零铸造不变量；传主两面在序不在事（jts 对策略+xts 诗歌名录恰一各断言）；person V018 PENDING 照登零重开；正文第二引第五十四例零重开；**零枚新建源（第九例）**（页源 source-ws-t300-045 V018 已立复用——回滚零删源·四复用源零删除断言）；KNOWN 零如实记录第六十二例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-045-person' AS id, 'BACKGROUND' AS entity_type, '045-person' AS slug, '这个人：他哭的人，四库快照里全是零' AS title, '四层处境背景（阶段 D 第 87 首·七律八行 **2/2/2/2**）；史实句均有逐字引证；**首读重演在立策之诗上**：045 是 V018 页面路立诗本家——页面 {{另|皆|都}}（ws 恰一页断言）重演取首读「皆」拆半逐字节全同存储八行=json 四段两两相连断言（V102 他处重演、此处重演在政策本家）；页面行 1/3 行尾空格而存储无断言+标记原面照登入引；**页面自证底本断链（判例第一枚）**：页 header 自书 from=全唐詩/卷404 而 fetch 卷404「FAILED both name forms」恰一在册断言——「遣悲懷」qts/tj/hist 全零而 ws 恰 7 三页闭域断言（缺卷账不判不传）；全 ws from= 声明恰 11 页/9 卷闭域/指向 FAILED 恰 5 页断言；组诗互链面首引+七言律詩类目 38 页闭域已引只登账；**悼亡者零面（判例第一枚）**：此诗所悼 韋叢 四语料快照全零断言（逐层机器复查）——诗哭的人在史部通鉴选本里都不存在，她的全部史料是那八行诗；**私物 vs 仕迹**：貧賤夫妻 qts0/tj0/hist0/ws恰一（名句在快照里也只有诗自己在说）+針線/婢僕各恰入账断言；通鑑元和初敷水驛面（恰一·window 元和·只立该段纪年）+元稹通鑑五卷面闭域；**悼亡之年史不载**：韋氏之卒通鑑零字——系年第八十一次判决·零铸造不变量；传主两面在序不在事（jts 对策略+xts 诗歌名录恰一各断言）；person V018 PENDING 照登零重开；正文第二引第五十四例零重开；**零枚新建源（第九例）**（页源 source-ws-t300-045 V018 已立复用——回滚零删源·四复用源零删除断言）；KNOWN 零如实记录第六十二例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-045-scene' AS id, 'bg-045-scene' AS subject_id, 'context' AS property_key, '首读重演在立策之诗上：页面 {{另|皆|都}} ws 恰一页断言，重演取首读「皆」拆半逐字节全同存储八行=json 四段两两相连断言（V102 他处重演、本迁移重演在 V018 政策本家）；页面行 1/3 行尾空格而存储无断言+标记原面照登入引不清洗；正文第二引第五十四例零重开（V018 句读式不重开断言）；七律 2/2/2/2' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-045-city' AS id, 'bg-045-city' AS subject_id, 'context' AS property_key, '页面自证底本断链（判例第一枚）：页 header 自书 from=全唐詩/卷404 而 fetch 卷404 FAILED 恰一在册+ vol404 不在快照断言；遣悲懷 qts/tj/hist 全零而 ws 恰 7 三页闭域断言（缺卷账不判不传）；from= 声明恰 11 页/9 卷/指向 FAILED 恰 5 页断言；组诗互链面首引+七言律詩类目 38 页闭域已引只登账；零枚新建源（第九例——页源 V018 已立复用）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-045-world' AS id, 'bg-045-world' AS subject_id, 'context' AS property_key, '私物 vs 仕迹词账：貧賤夫妻 qts0/tj0/hist0/ws恰一（名句只此页）+針線 qts1/tj0/hist0/ws1+婢僕 qts1/tj0/hist0/ws1 断言；通鑑元和初敷水驛面（恰一域空首引·window 元和·只立该段纪年）+元稹通鑑五卷面闭域断言；悼亡之年史不载（韋氏之卒通鑑零字）——系年第八十一次判决·零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-045-person' AS id, 'bg-045-person' AS subject_id, 'context' AS property_key, '悼亡者零面（判例第一枚）：韋叢四语料全零断言（逐层机器复查）+传面带稹带韋氏零面复查断言——她的全部史料是那八行诗；传主两面在序：jts 文苑傳序对策略恰一+xts 文藝傳序诗歌名录恰一断言——史部记得对策与诗不是丧妻；person V018 PENDING 照登零重开；KNOWN 零如实记录第六十二例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-045-scene' AS subject_id, 'context' AS property_key, 'claim-bg-045-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-045-city' AS subject_id, 'context' AS property_key, 'claim-bg-045-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-045-world' AS subject_id, 'context' AS property_key, 'claim-bg-045-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-045-person' AS subject_id, 'context' AS property_key, 'claim-bg-045-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-045-scene' AS id, 'work-t300-045' AS work_id, 'SCENE' AS layer, '**首读重演在立策之诗上**：045 是 V018 **页面路**立诗的本家——页面 {{另|皆|都}}（ws 全快照**恰一页**断言）重演取标注首读「皆」拆半**逐字节全同**存储八行断言、==选本 json 四段两两相连断言——V102 是别处重演 V018 政策，本迁移重演在政策本家身上。页面账两面：行 1/3 带**行尾空格**而存储不带（拆半前 strip断言）；标记原面照登入引（引文带 {{另|皆|都}} 不清洗）。**正文第二引第五十四例**：V018 句读式「昔日戲言身後意，……貧賤夫妻百事哀。」一引在先零重开硬断言。七律八行形制 **2/2/2/2**' AS body_text, 'PRIMARY' AS audience, 'claim-bg-045-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-045-city' AS id, 'work-t300-045' AS work_id, 'CITY' AS layer, '**页面自证底本断链（判例第一枚）**：本页 header 自书 from=全唐詩/卷404，而 fetch.log 卷404 恰「FAILED both name forms」在册断言+vol404 不在快照断言——选本页自证的底本是缺卷。「遣悲懷」三字qts/tj/hist **全零**而 ws 恰 7（三页闭域——本诗题+两两互链）断言：qts 零面不是此诗不传，是我们没抓到那一卷。全 ws 带 from= 声明**恰 11 页/9 卷闭域**、其中指向 FAILED 卷**恰 5 页**断言——组诗连环面（previous/next 互链首引）+类目两行**有**类目断言（Category:七言律詩 恰 38 页闭域——类目针 V078/V081 等已引在先只登账零重开）。**零枚新建源（第九例）**：页源 V018 已立（页面路本家source-ws-t300-045——回滚零删源四复用零删除断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-045-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-045-world' AS id, 'work-t300-045' AS work_id, 'WORLD' AS layer, '**诗的私物与史的仕迹**：诗说「針線猶存」「婢僕」可憐——私物词账：貧賤夫妻 qts/tj/hist 全零而 ws恰一（只此页——名句在快照里也只有诗自己在说）断言+針線 qts1/tj0/hist0/ws1+婢僕 qts1/tj0/hist0/ws1断言。通鑑里这个人只有仕迹：元和初東台監察御史奏攝房式→敷水驛被內侍破門馬鞭擊傷面→貶江陵士曹（window 元和断言·只立该段纪年；全快照此面恰一域空首引断言）+元稹通鑑五卷面（tj-237/238/241/242/245 落点闭域断言）。**悼亡之年史不载**：韋氏之卒通鑑无一字——诗的悼的年不在史账里：系年第八十一次判决，**零铸造不变量**——注与诗都不给铸年' AS body_text, 'SENIOR' AS audience, 'claim-bg-045-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-045-person' AS id, 'work-t300-045' AS work_id, 'PERSON' AS layer, '**悼亡者零面（判例第一枚）**：此诗所悼的 韋叢 在四语料快照**全零断言**（qts/tj/hist/ws 逐层机器复查）——诗哭的人在史部通鉴选本里都不存在；两唐书元稹传也不为她说一字（传面带稹带韋氏零面复查断言）。她的全部史料是那八行诗本身。传主两面在序不在传主事（序面两枚首引）：旧唐書文苑傳序「元稹、劉蕡之對策，王維、杜甫之雕蟲」恰一断言+新唐書文藝傳序诗歌一脉名录「言詩則杜甫、李白、元稹…」恰一断言——史部记得的是他的对策与诗，不是他的丧妻。person-tang-yuan-zhen V018 已立 PENDING 照登零重开断言。KNOWN 零如实记录第六十二例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-045-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 标记原面；CITY 连环+自证底本；WORLD 仕迹面；PERSON 两序面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-045-scene' AS claim_id, 'source-ws-t300-045' AS source_id, '选本页 <poem> 八行面（{{另|皆|都}} 标记原面照登+行 1/3 行尾空格面——首读重演与 strip 断言在生成段；本源 V018 已立——复用零新建；V018 句读式在册零重开不碰）' AS locator, '<poem>
昔日戲言身後意，今朝{{另|皆|都}}到眼前來。 
衣裳已施行看盡，針線猶存未忍開。
尚想舊情憐婢僕，也曾因夢送錢財。 
誠知此恨人人有，貧賤夫妻百事哀。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-045-city' AS claim_id, 'source-ws-t300-045' AS source_id, '页头两面：组诗连环面（previous/next 互链——三首页面账）……页自证底本面（from=全唐詩/卷404+Textquality|75% 162 页闭域——断链判例的面见 fetch 断言在生成段；类目两行只登账不引入断言）' AS locator, '| previous = [[遣悲懷之一]]
| next     = [[遣悲懷之三]]……| from     =全唐詩/卷404
| notes    ={{Textquality|75%}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-045-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑元和初 元稹仕迹面（奏攝房式→敷水驛內侍破門馬鞭擊傷面→貶江陵士曹——恰一断言在生成段；window 元和断言·只立该段纪年；与诗之私物只作对照不坐实断言；本源 V015 已立——复用零新建）' AS locator, '東台監察御史元稹奏攝之，擅令停務。朝廷以為不可，罰一季俸，召還西京。至敷水驛，有內侍後至，破驛門呼罵而入，以馬鞭擊稹傷面。上復引稹前過，貶江陵士曹。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-045-person' AS claim_id, 'source-jiutangshu-wenyuan' AS source_id, '旧唐書文苑傳序面（「元稹、劉蕡之對策，王維、杜甫之雕蟲」恰一——序面：史部记得的是对策；本源 V016 已立——复用零新建）' AS locator, '元稹、劉蕡之對策，王維、杜甫之雕蟲' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-045-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, '新唐書文藝傳序面（「言詩則杜甫、李白、元稹、白居易、劉禹錫…皆卓然以所長為一世冠」恰一——序面诗歌一脉名录；本传他面在册零重开；本源 V016 已立——复用零新建）' AS locator, '言詩則杜甫、李白、元稹、白居易、劉禹錫，譎怪則李賀、杜牧、李商隱，皆卓然以所長為一世冠' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七律 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-045-scene' AS background_id, 'text-work-t300-045-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-045-scene' AS background_id, 'text-work-t300-045-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-045-city' AS background_id, 'text-work-t300-045-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-045-city' AS background_id, 'text-work-t300-045-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-045-world' AS background_id, 'text-work-t300-045-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-045-world' AS background_id, 'text-work-t300-045-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-045-person' AS background_id, 'text-work-t300-045-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-045-person' AS background_id, 'text-work-t300-045-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 106, 'Yuan Zhen''s "Quelling Grief (II)" (work-t300-045) background layers (stage-D poem 87; regulated verse, bgline 2/2/2/2). Dating verdict eighty-first: Wei''s death year is absent from Tongjian — the poem''s grief-year is not in history''s ledger — zero minting. FIRST-READING RE-ENACTMENT ON THE POLICY''S HOME POEM: 045 is V018''s own page-road poem — re-enacting {{另|皆|都}} to the marked first reading 皆, split line-by-line, equals the eight stored lines byte-for-byte and the json''s four couplets (V102 re-enacted the policy elsewhere; here on the policy''s home ground). Page ledger: lines 1/3 carry trailing spaces, storage does not (strip asserted); the mark is quoted as-is. THE PAGE SELF-DECLARES ITS BROKEN BASE (first precedent): the header itself says from=全唐詩/卷404 — and the fetch log carries exactly one "卷404: FAILED both name forms" line; vol404 is absent from the snapshot. "遣悲懷" has ZERO faces in collection/tongjian/history while ws shows exactly 7 across three interlinked pages: the zero is our fetch ledger, not the poem''s survival. from= declarations: exactly 11 pages / 9 volumes closed domain / exactly 5 pointing at FAILED volumes. THE MOURNER HAS NO FACE (first precedent): Wei Cong — the woman this poem mourns — has ZERO faces across all four corpora (per-layer machine recheck); biographies say nothing of her; her entire historical record is these eight lines. PERSON faces live in prefaces: old Book of Tang literary preface pairing 元稹''s policy answers with 王維/杜甫, and the new Book''s verse lineage list — history remembers his examinations and poems, not his bereavement; the person node stands PENDING since V018. WORLD: private-object ledgers (貧賤夫妻 exactly one ws face — even the famous line exists only in the poem itself; 針線/婢僕 qts1 each) versus the Tongjian career face (Tianbao-era Fushui station: struck by a eunuch''s whip, demoted to Jiangling — window, only that segment dated). ZERO NEW SOURCES (ninth instance; page source V018''s own — rollback deletes no source). Body use-ceiling fifty-fourth. KNOWN zero honestly recorded (sixty-second instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 106);
COMMIT;
