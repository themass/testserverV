-- V078：皇甫冉《春思》(work-t300-358) 四层背景（阶段 D 第 59 首·归属四见证与没入账的底本）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014、V015、V016、V018、V026、V033、V035、V039、V042、V048、V049、V053、
--       V055、V056、V057、V058、V059、V060、V061、V062、V063、V064、V065、V066、V067、
--       V068、V069、V070、V071、V072、V073、V074、V075、V076、V077 已执行
--       （work-t300-358 与其 text-work-t300-358-ws（version_code=ws-raw——V018 立此诗正文
--       用的就是《唐詩三百首》选本页，八行净文全无尾随空格——是本页 poem 块的**折叠面**：
--       本页零异文标记，折叠即两两纯拼接——**存储面即定読面第三枚**（V076/V077 之后）：
--       页面存原样、库存储净读）与其源 source-ws-t300-358（V018 已立的选本页源，本迁移
--       第二次复用零新建）；source-quantangshi-18（V018 已立的卷018 卷页源——**本迁移复用
--       承载竇威《出塞》：卷页源复用首枚**）；source-xintangshu-wenyi（V016 立）与
--       source-zizhi-tongjian-events（V014/V015 立）是既有行；跨题对 work-t300-312（李白
--       《春思》V042——题同面异只登记，V042 诸在册句零重开）；
--       **本迁移恰新建一枚 source：source-quantangshi-151**——卷151 卷页源，承载 header
--       notes 编者粗体卷署名「'''劉長卿'''」（归属异议第三见证；「==[[賦得]]==」锚+
--       {{:賦得}} 壳只计数）；audit 断言本文件恰一枚 poetry_source INSERT、回滚恰删此一枚；
--       判例在册句（V018 句读式「鶯啼燕語報新年，……何時反斾勒燕然。」、'header author='
--       署名直证、V042 李白春思句读式+幽州節度使句+{{:春思 (李白)}}壳、V056 淚痕句、
--       V075 fetch 卷256 句、V077 fetch 卷251 句——只对照不重开）。
--
-- 数据源（可复现）：emit_v078.py 对 /tmp/src-dl 维基文库 wikitext 快照做唯一锚点切片，逐字节一致：
--   ws-poems/春思__皇甫冉_.txt（poem 块四物理行存原样+行尾零随行空格+全页零异文标记；notes
--   整值 75%+↑回指卷250+裸文「一作劉長卿詩」同行（notes一作13页闭域含本页）；{{唐詩三百首}}
--   body 独立行挂法 59 页闭域；类目两行七律 32 页闭域）、
--   V018 存储面重建比对（t300-358 八行 vs ws poem 块两两纯拼接四组双向断言+题面断言）、
--   全唐詩快照卷151（header notes「'''劉長卿'''」——新源逐字承载；賦得锚壳只计数）+卷018
--   （竇威《出塞》全诗——复用源逐字承载；「車騎」「勒燕然」各恰一全在该页机器断言）+卷017
--   （岑参「洗兵魚海雲迎陣，秣馬龍堆月照營。」只计数）+皇甫冉五卷七处分布机器断言，
--   fetch.log（245→251 窗口入引——「250」零命中连 FAILED 都没有——**在册外零第三枚·从未入账
--   亚型**；corpus tang300-volumes.txt 134 条无 250/246 机器断言）、
--   新唐書卷202（附传「===附 皇甫冉===」全段逐字入引——史有附传反转；史部皇甫冉唯 202 四
--   +203 一）、
--   通鑑卷217（擊馬邑段+天寶十四年窗口）、卷223（王縉代光弼段+廣德二年窗口）+通鑑 75 卷
--   负证计数扫描（皇甫冉恰零/王縉恰19在223-225/馬邑恰4在192-193-217-261/龍堆·漢苑·勒燕然·
--   胡天·機中·錦字·反斾·元戎·春思·鶯啼·燕語·竇車騎·河南元帥全零——掌書記 26 处系通用
--   职名不入闭域档扫）+全唐詩快照负证
--   （八句净文全零/車騎恰一/勒燕然恰一/龍堆恰一在017/馬邑两卷各一/151 皇甫冉春思零）+
--   ws 全库 295 页闭域档扫（独立行挂法59含本页/notes一作13含本页/七律类目32含本页/
--   author=皇甫冉唯本页，快照变动即中止）+既有迁移引文域逐句查重——在册零重开、四见证/
--   从未入账/复用源前提全部生成时断言。
--
-- 做：4 BACKGROUND content/claim/background + 6 组逐字引用（(claim,source) 主键每对恰一行）+
--   4 background_line（八句七律 **2/2/2/2 顺次**：scene→1,2 city→3,4 world→5,6 person→7,8，
--   绑 text-work-t300-358-ws 的 8 行）+ 恰新建 source 一枚（source-quantangshi-151）+
--   不碰 poetry_text_line。
-- 不做：**不新建除 151 外的任何 source**（audit 断言恰一枚、回滚恰删此一枚）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「四张署名，一张不裁」）：
--   * 皇甫冉/刘长卿之争：**四处见证并列只登记不裁决**（选本署名/选本一作刘/御定151署名刘/
--     御定json不在快照）——不裁决任何一张；「四」严格限于本地可见三处+声明的第四处；
--   * 本诗不考系年（编年诸说一律不采信不铸造）；附传生平不等于系年——传记只入 PERSON；
--   * 「名跨两界」附传王縉与通鉴王縉系同名同人的登记（两账各立），不作因果推断；
--   * 竇威《出塞》与本诗的用典关系是语料内词频迹踪（車騎/勒燕然各恰一）——**不主张本诗
--     读过竇威**，只登记御定语料里最近的一处处；
--   * 卷151 賦得壳/岑参龍堆对句/皇甫冉邻卷七处只计数不入引（署名行≠本诗证据）；
--   * 页尾类目系整理者动作：非史料声明、不升格，V048 判例；
--   * 「通鉴无名」严格限于本地 75 卷快照——不排除全鉴另有名字（无快照即不能说）；
--   * KNOWN 零如实记录（第卅四例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向
--     断言本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014/V015/V016/V018/V020/V026/V033/V035/V039/V042/V048/V049/V053/V055/V056/V057/
--     V058/V059–V077 已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 77，不含 78
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-358-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-358',
--     'source-quantangshi-18','source-quantangshi-151');                -- 恰两行（151 本迁移新建前不存在）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-358-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-358-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-358';                                  -- 8（2/2/2/2）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-358-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id='source-quantangshi-151';  -- 恰 1（本迁移所立）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-358'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-358';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-358-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V078_rollback.sql（按 id 全枚举删除；**source 只删一行**——
--   source-quantangshi-151 是本迁移新建的卷页源（恰一枚，审计断言）按 id 删除；
--   source-ws-t300-358 与 source-quantangshi-18 都是 V018 所立（本迁移复用），绝不删；
--   work-t300-358 本体与其 text_line 8 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. 新建卷页源一枚（source-quantangshi-151——归属第三见证载体） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-quantangshi-151' AS id, '御定全唐詩 (四庫全書本) 卷一百五十一（劉長卿 詩）' AS title, NULL AS author, '御定全唐詩 (四庫全書本)' AS edition, 'https://zh.wikisource.org/wiki/全唐詩/卷151' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v078.py 对 /tmp/src-dl 快照逐字定位。本诗（t300-358 皇甫冉）V018 立正文用的是《唐詩三百首》选本页（source-ws-t300-358，version_code ws-raw），选本页 notes ↑回指的底本是《全唐詩》卷250——该卷从未进入抓取计划（fetch.log 250 零命中，在册外零第三枚·从未入账亚型），本《御定全唐詩》卷151 是**归属异议第三见证**所在：全卷 header notes 编者粗体署名「''''''劉長卿''''''」——御定把选本 notes「一作劉長卿詩」所指的那一系文本整卷署给刘长卿；151 卷内「皇甫冉」「春思」各零（机器断言），「==[[賦得]]==」锚+{{:賦得}} 转录壳只计数不入引。选本页与卷页是两个独立见证面（四见证只登记不裁决），本迁移引卷页非新源不能承载（audit 断言恰一枚 source INSERT、回滚恰删此一枚）。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'POETRY_COLLECTION' AS source_kind, 'HIGH' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-358-scene' AS id, 'BACKGROUND' AS entity_type, '358-scene' AS slug, '眼前：两个新年与一条几千里路' AS title, '四层处境背景（阶段 D 第 59 首·八句七律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十三次判决（归属四见证与没入账的底本——一诗四署名，无一裁决）；在册外零第三枚·从未入账亚型首见（notes 回指卷250 连 FAILED 都没有——与 V075 256/V077 251 的 FAILED 条成三态）；归属异议四见证只登记不裁决（选本署名+选本一作刘+御定151署名刘+御定json不在快照）；同字两界第二十三形态·名跨两界首见：附传的王縉正是通鉴的王縉，两本账互不引用；通鉴有马邑无龙堆（217 击马邑入引+窗口断言）；用典最近踪迹在隔壁卷（复用卷018 源载竇威「會勒燕然石，方傳車騎名」——車騎/勒燕然各恰一机器断言）；存储面即定読面第三枚（本页零标记，八行净文=两两纯拼接折叠面，生成时四组断言）；零传记之人系列反转第一枚（史有附传、鉴无名字——通鉴皇甫冉恰零机器断言）；跨题对V042 李白同题只登记；恰新建 source-quantangshi-151 一枚+复用 source-quantangshi-18（卷页源复用首枚）；正文第二引第二十六例零重开；KNOWN 零如实记录第卅四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-358-city' AS id, 'BACKGROUND' AS entity_type, '358-city' AS slug, '这座城：四个署名见证与没入账的卷' AS title, '四层处境背景（阶段 D 第 59 首·八句七律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十三次判决（归属四见证与没入账的底本——一诗四署名，无一裁决）；在册外零第三枚·从未入账亚型首见（notes 回指卷250 连 FAILED 都没有——与 V075 256/V077 251 的 FAILED 条成三态）；归属异议四见证只登记不裁决（选本署名+选本一作刘+御定151署名刘+御定json不在快照）；同字两界第二十三形态·名跨两界首见：附传的王縉正是通鉴的王縉，两本账互不引用；通鉴有马邑无龙堆（217 击马邑入引+窗口断言）；用典最近踪迹在隔壁卷（复用卷018 源载竇威「會勒燕然石，方傳車騎名」——車騎/勒燕然各恰一机器断言）；存储面即定読面第三枚（本页零标记，八行净文=两两纯拼接折叠面，生成时四组断言）；零传记之人系列反转第一枚（史有附传、鉴无名字——通鉴皇甫冉恰零机器断言）；跨题对V042 李白同题只登记；恰新建 source-quantangshi-151 一枚+复用 source-quantangshi-18（卷页源复用首枚）；正文第二引第二十六例零重开；KNOWN 零如实记录第卅四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-358-world' AS id, 'BACKGROUND' AS entity_type, '358-world' AS slug, '这个天下：有马邑无龙堆，王縉有两本账' AS title, '四层处境背景（阶段 D 第 59 首·八句七律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十三次判决（归属四见证与没入账的底本——一诗四署名，无一裁决）；在册外零第三枚·从未入账亚型首见（notes 回指卷250 连 FAILED 都没有——与 V075 256/V077 251 的 FAILED 条成三态）；归属异议四见证只登记不裁决（选本署名+选本一作刘+御定151署名刘+御定json不在快照）；同字两界第二十三形态·名跨两界首见：附传的王縉正是通鉴的王縉，两本账互不引用；通鉴有马邑无龙堆（217 击马邑入引+窗口断言）；用典最近踪迹在隔壁卷（复用卷018 源载竇威「會勒燕然石，方傳車騎名」——車騎/勒燕然各恰一机器断言）；存储面即定読面第三枚（本页零标记，八行净文=两两纯拼接折叠面，生成时四组断言）；零传记之人系列反转第一枚（史有附传、鉴无名字——通鉴皇甫冉恰零机器断言）；跨题对V042 李白同题只登记；恰新建 source-quantangshi-151 一枚+复用 source-quantangshi-18（卷页源复用首枚）；正文第二引第二十六例零重开；KNOWN 零如实记录第卅四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-358-person' AS id, 'BACKGROUND' AS entity_type, '358-person' AS slug, '这个人：史有附传，鉴无名字' AS title, '四层处境背景（阶段 D 第 59 首·八句七律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十三次判决（归属四见证与没入账的底本——一诗四署名，无一裁决）；在册外零第三枚·从未入账亚型首见（notes 回指卷250 连 FAILED 都没有——与 V075 256/V077 251 的 FAILED 条成三态）；归属异议四见证只登记不裁决（选本署名+选本一作刘+御定151署名刘+御定json不在快照）；同字两界第二十三形态·名跨两界首见：附传的王縉正是通鉴的王縉，两本账互不引用；通鉴有马邑无龙堆（217 击马邑入引+窗口断言）；用典最近踪迹在隔壁卷（复用卷018 源载竇威「會勒燕然石，方傳車騎名」——車騎/勒燕然各恰一机器断言）；存储面即定読面第三枚（本页零标记，八行净文=两两纯拼接折叠面，生成时四组断言）；零传记之人系列反转第一枚（史有附传、鉴无名字——通鉴皇甫冉恰零机器断言）；跨题对V042 李白同题只登记；恰新建 source-quantangshi-151 一枚+复用 source-quantangshi-18（卷页源复用首枚）；正文第二引第二十六例零重开；KNOWN 零如实记录第卅四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-358-scene' AS id, 'bg-358-scene' AS subject_id, 'context' AS property_key, '八句取 ws 选本页 poem 块存原样面入引（四物理行各两七言句+行尾零随行空格+全页零异文标记——无标记即不造标记；header author 署名直证同入引——归属异议第一见证即选本自署）；**存储面即定読面第三枚**（V018 ws-raw 八行净文=本页 poem 块两两纯拼接折叠面——生成时拼合断言四组双向）；正文第二引第二十六例（V018 句读式「鶯啼燕語報新年，……何時反斾勒燕然。」一引在先零重开硬断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-358-city' AS id, 'bg-358-city' AS subject_id, 'context' AS property_key, '**归属异议四见证只登记不裁决**：选本页 header 署名+notes 裸文「一作劉長卿詩」（notes一作13页闭域含本页）+御定卷151 header notes 粗体卷署名「''''''劉長卿''''''」（新源逐字承载——151 卷内皇甫冉/春思零机器断言）三见证入引；第四见证御定 json 不在快照只作边界声明；**在册外零第三枚·从未入账亚型**（notes ↑回指卷250——fetch.log 250 零命中连FAILED都没有+corpus卷单134条无250——245→251窗口入引机器断言；V075 256/V077 251 均有FAILED对照）；卷151「==[[賦得]]==」锚+{{:賦得}}壳只计数不入引（在册壳第三态）；{{唐詩三百首}} body 独立行挂法59页闭域与V077随尾145页闭域成挂法两式；类目两行七律32页闭域不升格（V048）；**恰新建 source-quantangshi-151 一枚**+**复用source-quantangshi-18 承载邻卷竇威（卷页源复用首枚）**audit 正反断言；跨题对 V042李白同题只登记' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-358-world' AS id, 'bg-358-world' AS subject_id, 'context' AS property_key, '用典最近踪迹：竇威《出塞》「會勒燕然石，方傳車騎名。」复用卷018 源逐字入引（快照「車騎」「勒燕然」各恰一全在该页机器断言；馬邑两卷/龍堆恰一017岑参只计数）；**通鉴有马邑无龙堆**：馬邑四卷各一（217 天寶十四年「進圍雲中…擊馬邑，拔之，開東陘關。」入引+年标题窗口断言）/龍堆全零；**同字两界第二十三形态·名跨两界**：附传「王縉為河南元帥，表掌書記」vs 通鉴223 廣德二年「以王縉代光弼都統河南…諸行營」（王縉通鉴恰19处223/224/225机器断言+窗口断言）——同一名字两界各账互不引用；皇甫冉/漢苑/胡天/機中/錦字/反斾/元戎/鶯啼/春思通鉴全零' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-358-person' AS id, 'bg-358-person' AS subject_id, 'context' AS property_key, '**零传记之人系列反转第一枚**：皇甫冉有新唐書卷202 附传全段逐字入引（字茂政/張九齡歎異/與弟曾/天寶登進士/無錫尉/王縉举/右補闕——史部皇甫冉唯202四处+203一处机器断言）；**通鉴 75 卷皇甫冉恰零**（机器断言）——史有附传、鉴无名字；总集侧名字五卷七处（017/018/020/242/273 机器断言）本诗底本250 反而在册外；V018 作者判定在册零重开；KNOWN 零如实记录第卅四例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-358-scene' AS subject_id, 'context' AS property_key, 'claim-bg-358-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-358-city' AS subject_id, 'context' AS property_key, 'claim-bg-358-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-358-world' AS subject_id, 'context' AS property_key, 'claim-bg-358-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-358-person' AS subject_id, 'context' AS property_key, 'claim-bg-358-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-358-scene' AS id, 'work-t300-358' AS work_id, 'SCENE' AS layer, '**诗的第一笔是两个新年**：「鶯啼燕語報新年，馬邑龍堆路幾千」——莺和燕报的信是新年，千里之外候着的是马邑和龙堆，一间屋子两头同时存在。**ws 页的 poem 块存原样**：四个物理行、每行两个七言句、行尾零随行空格、全页零异文标记（无标记即不造标记）。**存储面即定読面第三枚**（V076/V077 之后）：V018 以 ws-raw 存的八行净文正是本页折叠面——本页无标记，折叠即两两纯拼接（生成时拼合断言：页物理行 = 存储行 1+2、3+4、5+6、7+8）。署名 header 「author = 皇甫冉」逐字入引——归属异议的第一见证就是选本页自己的署名。**正文第二引上限用满第二十六例**（V018 句读式「鶯啼燕語報新年，……何時反斾勒燕然。」一引在先，零重开硬断言），此后此诗正文关闭。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-358-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-358-city' AS id, 'work-t300-358' AS work_id, 'CITY' AS layer, '**一首诗、四个归属见证、只登记不裁决**：选本页署名皇甫冉（header author 入引）、选本页 notes 裸文「一作劉長卿詩」与 ↑底本回指「全唐詩·卷250」同行入引（notes 含「一作」恰 13 页闭域，机器断言）、御定本卷151 header notes 粗体卷署名「''''''劉長卿''''''」逐字入引（新源承载——御定把这首诗所在的整卷署给刘长卿；151 卷内「皇甫冉」零、「春思」零——第四见证御定 json 不在快照，只作边界声明不引）。**在册外零第三枚·从未入账亚型**：notes 回指的卷250 连 FAILED 都没有——抓取日志「250」零命中（V075 卷256/V077 卷251 各记 FAILED 条，250 从未进入抓取计划），corpus 卷单 134 条亦无 250（窗口 244/245/251 入引机器断言）——四句净文 118 卷全零系底本从未入账非书零。卷151 另有「==[[賦得]]==」锚+{{:賦得}} 转录壳（在册壳第三态——151 壳在册/253 壳在册/768 inline 在录，只计数不入引）。{{唐詩三百首}} 走 body 独立行挂法（59 页闭域——与 V077「}}」随尾挂法 145 页闭域成挂法两式）；页尾类目两行（唐詩/七言律詩——七律类目32 页闭域；整理者动作：非史料声明、不升格，V048）。**恰新建 source 一枚 source-quantangshi-151**；复用 source-quantangshi-18（V018 已立——**卷页源复用首枚**）承载邻卷竇威《出塞》——本诗「馬邑龍堆」「竇車騎」「勒燕然」的用典在御定语料里的最近踪迹就在隔壁卷。跨题对：与 V042 李白《春思》同题——两首各有全套在册（题同面异，只登记）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-358-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-358-world' AS id, 'work-t300-358' AS work_id, 'WORLD' AS layer, '**诗的典故，御定恰一处，在那隔壁卷**：「爲問元戎竇車騎，何時反斾勒燕然」——问的是窦宪车骑、勒石燕然；御定快照「車騎」恰一、「勒燕然」恰一，两处全在卷018 竇威《出塞》结句「會勒燕然石，方傳車騎名。」（复用 source-quantangshi-18 逐字入引——总集自己把本诗的用典语只有的一处收在与皇甫冉邻卷的横吹曲辭里）。「馬邑」御定两卷各一、「龍堆」恰一在卷017 岑参「洗兵魚海雲迎陣，秣馬龍堆月照營。」（只计数不入引）。**通鉴有马邑无龙堆**：「馬邑」四卷各一（卷217 天寶十四年段「進圍雲中，使別將公孫瓊巖將二千騎擊馬邑，拔之，開東陘關。」逐字入引+年标题窗口断言——马邑是安史之乱初年的一枚棋子），「龍堆」全零——诗的边塞是两个半真半假的地名。**同字两界第二十三形态·名跨两界**：传与鉴各有「王縉」——新唐书附传记皇甫冉「王縉為河南元帥，表掌書記」（私人幕职面），通鉴卷223 廣德二年记「八月，丙寅，以王縉代光弼都統河南、淮西、山南東道諸行營」（朝廷任使面，年标题窗口断言；「王縉」通鉴恰 19 处分布 223/224/225 三卷，机器断言）——同一个名字两界各一本账，附传里那个举主正是通鉴里的统帅，两账互不引用。皇甫冉/漢苑/胡天/機中/錦字/反斾/元戎/鶯啼/春思通鉴全零（闭域档扫，机器断言）。' AS body_text, 'SENIOR' AS audience, 'claim-bg-358-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-358-person' AS id, 'work-t300-358' AS work_id, 'PERSON' AS layer, '**零传记之人系列翻转到另一面：史有附传、鉴无名字**（系列反转第一枚——V076 王之渙/V077 劉方平+金昌緒连立「七史无传」，本首皇甫冉恰有新唐書附传）：xts 卷202 蕭穎士传后「===附 皇甫冉===」全段逐字入引——「皇甫冉，字茂政，十歲便能屬文，張九齡歎異之。與弟曾皆善詩。天寶中，踵登進士，授無錫尉。王縉為河南元帥，表掌書記。遷累右補闕，卒。」（史部「皇甫冉」唯 202 卷四处+203 卷一处，机器断言——附传唯一）。附传十一句给齐了字、才名、兄弟、科第、初职、举主、终官——**通鉴 75 卷却连名字都没有**（恰零机器断言）：补闕不够大，名字进不了编年。**总集侧名字倒在邻卷**——皇甫冉在全唐诗快照五卷七处（017/018/020 邻卷他诗署名+242/273 他人诗题内），本诗底本卷 250 反而从未入账——人名字在册、诗底本在册外。V018 作者判定（署名直证）在册零重开；本迁移自铸 claims 零 KNOWN（如实记录第卅四例，V018 的 KNOWN text claim 在册零重开不碰，audit 反向断言）。有传的人在通鉴里无名、他的诗在总集里有名字没底本——系读法声明。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-358-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文 ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-358-scene' AS claim_id, 'source-ws-t300-358' AS source_id, '页面 春思 (皇甫冉)（《唐詩三百首》第 358 首選本页；header author+poem 块四物理行存原样以「……」相连——行尾零随行空格、全页零异文标记（无标记即不造标记）；**存储面即定読面第三枚**：V018 ws-raw 八行净文=本页两两纯拼接折叠面（生成时四组拼合双向断言）；正文第二引第二十六例零重开' AS locator, '| author   = 皇甫冉……鶯啼燕語報新年，馬邑龍堆路幾千。
家住秦城鄰漢苑，心隨明月到胡天。
機中錦字論長恨，樓上花枝笑獨眠。
爲問元戎竇車騎，何時反斾勒燕然。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-358-city' AS claim_id, 'source-ws-t300-358' AS source_id, '页面 春思 (皇甫冉)（notes 整值（75% 评级+↑底本回指「全唐詩·卷250」+裸文「一作劉長卿詩」同行——归属异议第二见证；notes一作13页闭域含本页）+{{唐詩三百首}} body 独立行挂法（59 页闭域——本页无类目行，与 V077 随尾挂法 145 页闭域成挂法两式）+页尾类目两行（唐詩/七言律詩——七律类目 32 页闭域；整理者动作：非史料声明、不升格，V048）+ 抓取日志邻行入引（**在册外零第三枚·从未入账亚型**：回指目标卷250 连 FAILED 都没有——V075 卷256/V077 卷251 均有 FAILED 条对照，机器断言）' AS locator, '| notes    = {{Textquality|75%}}↑ [[全唐詩/卷250#春思|全唐詩·卷250]] 一作劉長卿詩……{{唐詩三百首}}
{{唐朝作品}}……[[Category:唐詩]]
[[Category:七言律詩]]……全唐詩/卷245 -> vol245.txt 2233 chars' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-358-city' AS claim_id, 'source-quantangshi-151' AS source_id, '卷一百五十一·header notes 编者粗体卷署名「''''''劉長卿''''''」逐字入引（**归属异议第三见证**：御定本以刘长卿署名整卷——151 卷内「皇甫冉」「春思」各零（机器断言）；「==[[賦得]]==」锚+{{:賦得}} 转录壳只计数不入引——在册壳第三态；**本迁移恰新建此卷页源一枚**）' AS locator, '| notes    =  ''''''劉長卿''''''' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-358-world' AS claim_id, 'source-quantangshi-18' AS source_id, '卷十八·竇威《出塞》全诗「匈奴屢不平……方傳車騎名。」逐字入引（**复用 V018 已立卷页源——卷页源复用首枚**：本诗「竇車騎」「勒燕然」用典在御定语料里「車騎」「勒燕然」各恰一全在该页（机器断言）；「馬邑」两卷各一/「龍堆」恰一在 017 岑参对句只计数不入引）' AS locator, '竇威

匈奴屢不平，漢將欲縱橫。看雲方結陣，卻月始連營。
潛軍渡馬邑，揚旆掩龍城。會勒燕然石，方傳車騎名。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-358-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '卷二百一十七·天寶十四年（乙未，七五五）段「進圍雲中，使別將公孫瓊巖將二千騎擊馬邑，拔之，開東陘關。」+卷二百二十三·廣德二年（甲辰，七六四）段「八月，丙寅，以王縉代光弼都統河南、淮西、山南東道諸行營」（**通鉴有马邑无龙堆**+**名跨两界**：馬邑四卷各一/龍堆全零；王縉恰 19 处 223/224/225——附传举主即鉴中统帅，两账互不引用；两段各年标题窗口断言；皇甫冉全零——鉴无此人之名）' AS locator, '進圍雲中，使別將公孫瓊巖將二千騎擊馬邑，拔之，開東陘關。……八月，丙寅，以王縉代光弼都統河南、淮西、山南東道諸行營' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-358-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, '卷二百零二·文藝中·蕭穎士传后附传「===附 皇甫冉===」全段逐字入引（**零传记之人系列反转第一枚**：字茂政/十歲屬文/張九齡歎異/與弟曾皆善詩/天寶登進士/授無錫尉/王縉為河南元帥表掌書記/遷累右補闕——史部皇甫冉唯 202 四处+203 一处机器断言；通鉴 75 卷恰零——史有附传、鉴无名字）' AS locator, '===附 皇甫冉===

　　皇甫冉，字茂政，十歲便能屬文，張九齡歎異之。與弟曾皆善詩。天寶中，踵登進士，授無錫尉。王縉為河南元帥，表掌書記。遷累右補闕，卒。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（八句七律 2/2/2/2 顺次） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-358-scene' AS background_id, 'text-work-t300-358-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-358-scene' AS background_id, 'text-work-t300-358-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-358-city' AS background_id, 'text-work-t300-358-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-358-city' AS background_id, 'text-work-t300-358-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-358-world' AS background_id, 'text-work-t300-358-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-358-world' AS background_id, 'text-work-t300-358-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-358-person' AS background_id, 'text-work-t300-358-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-358-person' AS background_id, 'text-work-t300-358-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 78, 'Huangfu Ran''s Spring Thought (work-t300-358) background layers (stage-D poem 59, the anthology''s second 春思 -- Li Bai''s is V042; eight-line seven-character regulated verse on the regular 2/2/2/2 mapping): dating verdict fifty-three, forty-first shape of the title-evidence series -- four signature witnesses on one poem and none of them adjudicated. ATTRIBUTION DISPUTE, FOUR WITNESSES, REGISTERED NOT ADJUDICATED: the anthology page signs the poem 皇甫冉 in its header (quoted verbatim); the same page''s notes field carries the bare prose "一作劉長卿詩" on the same line as its base-book pointer (a closed set of exactly 13 pages whose notes say 一作); the Imperial Whole-Tang-shi volume 151 carries the editors'' bold volume-byline ''''''劉長卿'''''' in its header notes -- quoted verbatim on a NEW source (the volume contains zero 皇甫冉 and zero 春思, machine-asserted); and the fourth witness, the Imperial edition''s JSON note, is outside the snapshot (declared as a boundary, never quoted). OUT-OF-CATALOG ZERO, third instance, a new subtype: the notes pointer aims at volume 250 -- which never even entered the fetch plan: the fetch log scores zero hits for "250" (no FAILED line at all), and the 134-entry corpus volume list lacks both 250 and 246; V075''s 256 and V077''s 251 at least logged FAILED -- three out-of-catalog fates. The 賦得 anchor and {{:賦得}} transclusion shell in volume 151 are counted only, never quoted (third shelled-volume state). NEW SOURCES: exactly one -- source-quantangshi-151 (audit: exactly one source insert, one source delete in rollback) -- while volume 018''s source, created by V018, is REUSED for the first time in the series of volume-page sources: 竇威''s "Going Beyond the Frontier" in the next volume carries the snapshot''s only 車騎 and only 勒燕然 ("會勒燕然石，方傳車騎名"), the nearest Imperial trace of this poem''s allusion to Dou Xian''s carriage and the Yanran stone. 馬邑 sits in two snapshot volumes; 龍堆 exactly once (Cen Shen''s couplet in volume 017: counted, not quoted). THE TONGJIAN HAS MAYI, NO LONGDUI: 馬邑 four volumes one each -- volume 217, tianbao 14 (yiwei, 755): "besieged Yunzhong, and sent the separate general Gongsun Qiongyan with two thousand horse to strike Mayi, took it, and opened the eastern pass" quoted verbatim with year-heading window assertion; 龍堆 zero -- the poem''s frontier is two place-names half true. SAME-CHARACTER-TWO-REALMS, twenty-third shape -- the name astride both realms, first seen: the New Tangshu appendix biography says 王縉為河南元帥，表掌書記 (a private staff appointment), the Tongjian volume 223, guangde 2 (jiachen, 764), says 八月，丙寅，以王縉代光弼都統河南、淮西、山南東道諸行營 (a court command; window asserted; 王縉 exactly 19 times across 223/224/225, machine-asserted) -- one name, two ledgers that never cite each other, and the patron in the biography is the commander in the annals. PERSON LAYER REVERSAL, first of the series: Huangfu Ran DOES have an appendix biography (New Tangshu 202, after Xiao Yingshi: courtesy name Maozheng, composing at ten, Zhang Jiuling marveled, poetry with his brother Zeng, jinshi in tianbao, made magistrate of Wuxi, recommended by Wang Jin, died a Reminder of the Right -- quoted whole; history-snapshot counts: 202 four times, 203 once, machine-asserted) -- yet the 75 Tongjian volumes score ZERO for his name: biographies admit him, annals do not. In the Total Collection his name lives in five neighbor volumes (017/018/020 bylines, 242/273 inside other poems'' titles; seven hits, machine-asserted) while his own base volume 250 was never fetched at all. PAGE FORM: {{唐詩三百首}} hangs as its own body line (59-page closed set, no anthology category line here) -- paired with V077''s 145-page inline hang as the two-hang-style ledger; the footer pair 唐詩/七言律詩 sits in a 32-page closed set (curator action, not upgraded, V048). THE STORED FACE IS THE READING FACE, third of its series: V018 stored this poem as the folded face of the anthology page -- with zero variant markers on the page, the fold is pure pairwise concatenation (four assertions both directions at generation). THE CROSS-TITLE PAIR: Li Bai''s 春思 is V042, its own full stack on text-work-t300-312-ws (its punctuated excerpt, its 幽州節度使 sentence, its {{:春思 (李白)}} shell and bg-cs-* rows all stay closed -- same title, different faces, registered only). Body use-ceiling, twenty-sixth instance: V018''s punctuated excerpt on this poem stands first and is never re-opened (hard assertion). KNOWN zero honestly recorded (thirty-fourth instance -- V018''s KNOWN text claim stays untouched; audit reverse-asserts no KNOWN literal in this migration); closed precedent keywords (V018''s punctuated quote and header-author line, V042''s sentences, V056''s tear-trace sentence, V075/V076/V077 fetch/appendix lines) stay out of all citations of this migration.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 78);
COMMIT;
