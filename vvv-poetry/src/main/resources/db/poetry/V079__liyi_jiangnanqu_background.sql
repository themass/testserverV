-- V079：李益《江南曲》(work-t300-335) 四层背景（阶段 D 第 60 首·题即曲名与在册的底本）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014、V015、V016、V018、V020、V026、V027、V033、V035、V039、V042、V048、
--       V049、V053、V055、V056、V057、V058、V059、V060、V061、V062、V063、V064、V065、
--       V066、V067、V068、V069、V070、V071、V072、V073、V074、V075、V076、V077、V078 已执行
--       （work-t300-335 与其 text-work-t300-335-ws（version_code=ws-raw——V018 立此诗正文
--       用的就是《唐詩三百首》选本页，四行净文全无尾随空格——是本页 poem 块的**折叠面**：
--       折叠=两两拼接+行1裁一个行尾随行空格——**存储面即定読面第四枚**（V076/V077/V078 之后：
--       页面存原样、库存储净读）与其源 source-ws-t300-335（V018 已立的选本页源，本迁移
--       第二次复用零新建）；source-quantangshi-28（V018 已立的卷028 卷页源——本迁移复用
--       承载白居易《浪淘沙》）；source-quantangshi-283（V033 已立的卷283 卷页源——本迁移
--       第四次复用零新建）；source-xintangshu-wenyi（V016 立）与 source-zizhi-tongjian-events
--       （V014/V015 立）是既有行；person-tang-li-yi（V018 挂 PENDING 署名）；
--       **本迁移恰新建一枚 source：source-quantangshi-19**——卷019 卷页源，承载
--       「==相和歌辭·江南曲==」李益块 inline 全文（在册底本首枚；audit 断言本文件恰一枚
--       poetry_source INSERT、回滚恰删此一枚）；判例在册句（V018 句读式「嫁得瞿塘賈，……
--       嫁與弄潮兒。」、header author=李益、V033 六段链+「{{:喜見外弟又言別}}」壳、
--       V016/V027 杜甫「出瞿唐」句、V075 眘虛诸句、V056 淚痕句——只对照不重开）。
--
-- 数据源（可复现）：emit_v079.py 对 /tmp/src-dl 维基文库 wikitext 快照做唯一锚点切片，逐字节一致：
--   ws-poems/江南曲__嫁得瞿塘賈_.txt（poem 块两物理行存原样+行1行尾随行空格照登+全页零异文
--   标记；notes 头段 75%+↑回指卷19+{{唐詩三百首}}内嵌（挂法第三式 97 页闭域含本页）；notes
--   解题整值（五个解题语全库各恰一页=本页）；页尾类目单行（28 页闭域含本页））、
--   V018 存储面重建比对（t300-335 四行 vs ws poem 块两两拼接+行1裁空格双向断言+题名两态断言
--   +V018 歌辭前缀题恰两闭域断言+019 inline 与折叠面全等断言）、
--   全唐詩快照卷019（李益块全块——新源逐字承载；锚恰十三+十三署名闭域机器断言；眘虛块同调
--   异诗只计数）+卷283（锚壳错配块——复用源逐字承载）+卷028（白居易一绝——复用源逐字承载）+
--   江南曲六卷分布（019×14/026/052×3/245×3/283×3/540 机器断言）+瞿塘16/瞿唐11 两式计数、
--   fetch.log（卷019 行入引——在册底本凭证；corpus tang300-volumes.txt 134 条含 019 机器断言）、
--   新唐書卷203（传尾段逐字入引——同传分任首枚；史部李益唯 203 七处+眘全零+瞿唐唯 201）、
--   通鑑卷200（清商段+显庆三年窗口）、卷264（瞿唐段+天復三年窗口）+通鑑 75 卷负证计数扫描
--   （江南曲·瞿塘·弄潮·弄潮兒·潮有信·妾期·相和·平調·清調·瑟調·房中·李益·眘虛·商婦·嫁得·
--   誤妾全零/瞿唐恰一在264/清商恰一在200）+全唐詩快照负证+ws 全库 295 页闭域档扫
--   （挂法三式 59/145/97 含本页不入前两式/单类目28含本页/解题五语唯本页/author=李益恰三页
--   闭域含本页/title=江南曲唯本页，快照变动即中止）+既有迁移引文域逐句查重——在册零重开、
--   在册底本/V075 专办/复用源前提全部生成时断言。
--
-- 做：4 BACKGROUND content/claim/background + 8 组逐字引用（(claim,source) 主键每对恰一行）+
--   4 background_line（四句五绝 **1/1/1/1 顺次**：scene→1 city→2 world→3 person→4，
--   绑 text-work-t300-335-ws 的 4 行）+ 恰新建 source 一枚（source-quantangshi-19）+
--   不碰 poetry_text_line。
-- 不做：**不新建除 19 外的任何 source**（audit 断言恰一枚、回滚恰删此一枚）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「题是曲名，人是两人」）：
--   * 江南曲十三家同调：**只登记曲牌共用事实**，不裁定任何两家高下先后；
--   * V075 并列的两见证（019 眘虛/选本李益）分属两诗是本迁移的登记（019 眘虛块词为
--     「美人何蕄漾…」）——**不据此裁决 V075 那首的归属**；
--   * 283 锚壳错配只登记不修复：不断言 283 应挂哪页，也不主张 283 的编者知道错配；
--   * 本诗不考系年（解题里的乐制年代一律不采信不铸造——解题入 WORLD 不作本诗年代）；
--   * 「异写跨界」严格限于本地快照字形账：瞿塘两界全零/瞿唐两界各一——不排除别本另有写法；
--   * 杜甫传瞿唐句是 V016/V027 的账（让渡）——本迁移只对照不重开，不重主张杜甫行迹；
--   * 白居易「潮有信」与本诗是同语在录的对照——**不主张两人互读**；
--   * 传尾段「同传分任」是引文分工，不主张本迁移比 V033 更懂李益；{{PUA}} 缺口照登不补；
--   * 页尾类目/挂法系整理者动作：非史料声明、不升格，V048 判例；
--   * 「通鉴无名」严格限于本地 75 卷快照——不排除全鉴另有名字（无快照即不能说）；
--   * KNOWN 零如实记录（第卅五例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向
--     断言本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014/V015/V016/V018/V020/V026/V027/V033/V035/V039/V042/V048/V049/V053/V055/V056/
--     V057/V058/V059–V078 已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 78，不含 79
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-335-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-335',
--     'source-quantangshi-28','source-quantangshi-283','source-quantangshi-19');  -- 恰三行（19 新建前不存在）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-335-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-335-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-335';                                  -- 4（1/1/1/1）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-335-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id='source-quantangshi-19';  -- 恰 1（本迁移所立）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-335'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-335';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-335-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V079_rollback.sql（按 id 全枚举删除；**source 只删一行**——
--   source-quantangshi-19 是本迁移新建的卷页源（恰一枚，审计断言）按 id 删除；
--   source-ws-t300-335 / source-quantangshi-28 / source-quantangshi-283 分别是 V018/V018/V033
--   所立（本迁移复用），绝不删；
--   work-t300-335 本体与其 text_line 4 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. 新建卷页源一枚（source-quantangshi-19——在册底本载体） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-quantangshi-19' AS id, '御定全唐詩 (四庫全書本) 卷十九（相和歌辭·江南曲十三家同调卷）' AS title, NULL AS author, '御定全唐詩 (四庫全書本)' AS edition, 'https://zh.wikisource.org/wiki/全唐詩/卷19' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v079.py 对 /tmp/src-dl 快照逐字定位。本诗（t300-335 李益）V018 立正文用的是《唐詩三百首》选本页（source-ws-t300-335，version_code ws-raw），选本页 notes ↑回指的底本是《全唐詩》卷19——该卷卷单在册（corpus 134 条含 019）、fetch.log 入账（vol019.txt 17673 chars）、inline 在录：**在册底本首枚**（V075 卷256/V077 卷251 FAILED、V078 卷250 从未入账之后的第四态：在）。本卷「==相和歌辭·江南曲==」锚恰十三（十三署名闭域机器断言）——江南曲即曲牌；本诗所在块署名李益，其 inline 全文与选本页折叠面逐字全等（生成时断言）。眘虛块系同调异诗（只计数不入引）。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'POETRY_COLLECTION' AS source_kind, 'HIGH' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-335-scene' AS id, 'BACKGROUND' AS entity_type, '335-scene' AS slug, '眼前：一次失约与两行诗面' AS title, '四层处境背景（阶段 D 第 60 首·四句五绝 1/1/1/1 第十次）；史实句均有逐字引证；系年第五十四次判决（题证系列第四十二状·题即曲名——十三家同调，V075 专办今日总办）；在册底本首枚（底本卷019 卷单在册+fetch 入账+inline 在录——V075 256/V077 251 FAILED、V078 250 从未入账之后的在册对照）；底本与选本两面全同首枚（019 inline=选本页折叠面逐字全等——与 V077 768 inline 两面互异成对照）；V075 异议两见证分属两诗（019 眘虛的江南曲是「美人何蕩漾」同调异诗），本诗两见证同署李益；卷283 锚壳错配首枚（锚署李益壳指韓翃——只登记不修复）；同字两界第二十四形态·异写跨界首见：瞿塘两界全零、瞿唐两界各恰一（史部杜甫传句 V016/V027 已引讫让渡只对照；通鉴 264 天復三年入引+窗口断言）；通鉴整族曲名零账（江南曲/相和/平調/清調/瑟調/房中全零）+清商恰一（200 显庆三年敬德退休乐入引+窗口断言）；白居易「潮有信」复用卷028 源入引（快照恰两机器断言）；存储面即定読面第四枚（两两拼接+行1裁随行空格——一次裁空格，生成时断言）；题名两态首枚（页题裸名 vs 存储题带歌辭前缀，V018 前缀面恰两闭域）；挂法三式总账（notes 内嵌 97 页含本页+独立行 59+随尾 145）；有传之人通鉴无名第二枚（xts-203 传唯一+通鉴李益恰零；同传分任首枚：V033 六段链零重开+本迁移续引传尾段）；恰新建 source-quantangshi-19 一枚+复用 ws-335/quantangshi-28/quantangshi-283（第四次）；正文第二引第二十七例零重开；KNOWN 零如实记录第卅五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-335-city' AS id, 'BACKGROUND' AS entity_type, '335-city' AS slug, '这座城：底本在账与十三家同调' AS title, '四层处境背景（阶段 D 第 60 首·四句五绝 1/1/1/1 第十次）；史实句均有逐字引证；系年第五十四次判决（题证系列第四十二状·题即曲名——十三家同调，V075 专办今日总办）；在册底本首枚（底本卷019 卷单在册+fetch 入账+inline 在录——V075 256/V077 251 FAILED、V078 250 从未入账之后的在册对照）；底本与选本两面全同首枚（019 inline=选本页折叠面逐字全等——与 V077 768 inline 两面互异成对照）；V075 异议两见证分属两诗（019 眘虛的江南曲是「美人何蕩漾」同调异诗），本诗两见证同署李益；卷283 锚壳错配首枚（锚署李益壳指韓翃——只登记不修复）；同字两界第二十四形态·异写跨界首见：瞿塘两界全零、瞿唐两界各恰一（史部杜甫传句 V016/V027 已引讫让渡只对照；通鉴 264 天復三年入引+窗口断言）；通鉴整族曲名零账（江南曲/相和/平調/清調/瑟調/房中全零）+清商恰一（200 显庆三年敬德退休乐入引+窗口断言）；白居易「潮有信」复用卷028 源入引（快照恰两机器断言）；存储面即定読面第四枚（两两拼接+行1裁随行空格——一次裁空格，生成时断言）；题名两态首枚（页题裸名 vs 存储题带歌辭前缀，V018 前缀面恰两闭域）；挂法三式总账（notes 内嵌 97 页含本页+独立行 59+随尾 145）；有传之人通鉴无名第二枚（xts-203 传唯一+通鉴李益恰零；同传分任首枚：V033 六段链零重开+本迁移续引传尾段）；恰新建 source-quantangshi-19 一枚+复用 ws-335/quantangshi-28/quantangshi-283（第四次）；正文第二引第二十七例零重开；KNOWN 零如实记录第卅五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-335-world' AS id, 'BACKGROUND' AS entity_type, '335-world' AS slug, '这个天下：解题一段乐志，通鉴零曲名' AS title, '四层处境背景（阶段 D 第 60 首·四句五绝 1/1/1/1 第十次）；史实句均有逐字引证；系年第五十四次判决（题证系列第四十二状·题即曲名——十三家同调，V075 专办今日总办）；在册底本首枚（底本卷019 卷单在册+fetch 入账+inline 在录——V075 256/V077 251 FAILED、V078 250 从未入账之后的在册对照）；底本与选本两面全同首枚（019 inline=选本页折叠面逐字全等——与 V077 768 inline 两面互异成对照）；V075 异议两见证分属两诗（019 眘虛的江南曲是「美人何蕩漾」同调异诗），本诗两见证同署李益；卷283 锚壳错配首枚（锚署李益壳指韓翃——只登记不修复）；同字两界第二十四形态·异写跨界首见：瞿塘两界全零、瞿唐两界各恰一（史部杜甫传句 V016/V027 已引讫让渡只对照；通鉴 264 天復三年入引+窗口断言）；通鉴整族曲名零账（江南曲/相和/平調/清調/瑟調/房中全零）+清商恰一（200 显庆三年敬德退休乐入引+窗口断言）；白居易「潮有信」复用卷028 源入引（快照恰两机器断言）；存储面即定読面第四枚（两两拼接+行1裁随行空格——一次裁空格，生成时断言）；题名两态首枚（页题裸名 vs 存储题带歌辭前缀，V018 前缀面恰两闭域）；挂法三式总账（notes 内嵌 97 页含本页+独立行 59+随尾 145）；有传之人通鉴无名第二枚（xts-203 传唯一+通鉴李益恰零；同传分任首枚：V033 六段链零重开+本迁移续引传尾段）；恰新建 source-quantangshi-19 一枚+复用 ws-335/quantangshi-28/quantangshi-283（第四次）；正文第二引第二十七例零重开；KNOWN 零如实记录第卅五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-335-person' AS id, 'BACKGROUND' AS entity_type, '335-person' AS slug, '这个人：传在两段，鉴无一行' AS title, '四层处境背景（阶段 D 第 60 首·四句五绝 1/1/1/1 第十次）；史实句均有逐字引证；系年第五十四次判决（题证系列第四十二状·题即曲名——十三家同调，V075 专办今日总办）；在册底本首枚（底本卷019 卷单在册+fetch 入账+inline 在录——V075 256/V077 251 FAILED、V078 250 从未入账之后的在册对照）；底本与选本两面全同首枚（019 inline=选本页折叠面逐字全等——与 V077 768 inline 两面互异成对照）；V075 异议两见证分属两诗（019 眘虛的江南曲是「美人何蕩漾」同调异诗），本诗两见证同署李益；卷283 锚壳错配首枚（锚署李益壳指韓翃——只登记不修复）；同字两界第二十四形态·异写跨界首见：瞿塘两界全零、瞿唐两界各恰一（史部杜甫传句 V016/V027 已引讫让渡只对照；通鉴 264 天復三年入引+窗口断言）；通鉴整族曲名零账（江南曲/相和/平調/清調/瑟調/房中全零）+清商恰一（200 显庆三年敬德退休乐入引+窗口断言）；白居易「潮有信」复用卷028 源入引（快照恰两机器断言）；存储面即定読面第四枚（两两拼接+行1裁随行空格——一次裁空格，生成时断言）；题名两态首枚（页题裸名 vs 存储题带歌辭前缀，V018 前缀面恰两闭域）；挂法三式总账（notes 内嵌 97 页含本页+独立行 59+随尾 145）；有传之人通鉴无名第二枚（xts-203 传唯一+通鉴李益恰零；同传分任首枚：V033 六段链零重开+本迁移续引传尾段）；恰新建 source-quantangshi-19 一枚+复用 ws-335/quantangshi-28/quantangshi-283（第四次）；正文第二引第二十七例零重开；KNOWN 零如实记录第卅五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-335-scene' AS id, 'bg-335-scene' AS subject_id, 'context' AS property_key, '四句取 ws 选本页 poem 块存原样面入引（两物理行各两五言句+行1行尾随行空格照登+全页零异文标记——无标记即不造标记；header author 署名直证同入引）；**存储面即定読面第四枚**（V018 ws-raw 四行净文=本页 poem 块两两拼接+行1裁一个随行空格——生成时拼合断言双向）；**题名两态首枚**（页题裸曲牌名「江南曲」vs V018 存储题「相和歌辭 江南曲」——V018 歌辭前缀题全库恰两面闭域机器断言，只登记不裁决）；正文第二引第二十七例（V018 句读式「嫁得瞿塘賈，……嫁與弄潮兒。」一引在先零重开硬断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-335-city' AS id, 'bg-335-city' AS subject_id, 'context' AS property_key, '**在册底本首枚**：↑回指卷19 三账全在（卷单134条含019+fetch.log 卷019行逐字入引+019 李益块 inline 逐字入引——V075 256/V077 251 FAILED、V078 250 从未入账之后的在册对照）；**底本与选本两面全同首枚**（019 inline=选本页折叠面逐字全等——生成时断言；V077 768 inline 而两面互异成对照）；**V075 专办兑现**：019 锚恰十三+十三署名闭域机器断言（宋之問…陸龜蒙×2）——江南曲即曲牌，眘虛江南曲系同调异诗（美人何蕩漾只计数不入引），V075 并列两见证分属两诗、本诗两见证同署李益；**卷283 锚壳错配首枚**（锚署李益而下挂 {{:江南曲 (長樂花枝雨點銷)}}——韓翃诗题，逐字入引只登记不修复）；挂法第三式 notes 内嵌 97 页闭域含本页（与 59/145 成三式总账）；类目单行 28 页闭域不升格（V048）；**恰新建 source-quantangshi-19 一枚**+复用 ws-335/quantangshi-28/quantangshi-283（第四次）audit 正反断言' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-335-world' AS id, 'bg-335-world' AS subject_id, 'context' AS property_key, '本页解题整值逐字入引（相和舊曲/執節者歌/清商三調/唐書樂志曰/七種全库各恰一页=本页机器断言——选本页自带乐志注）；**通鉴整族曲名零账**（江南曲/相和/平調/清調/瑟調/房中全零机器断言）；通鉴清商恰一（200 显庆三年尉遲敬德「奏清商樂以自奉養…凡十六年」入引+窗口断言）；**同字两界第二十四形态·异写跨界**：瞿塘通鉴史部全零/瞿唐两界各恰一——史部杜甫传句 V016/V027 已引讫让渡只对照（域恰两机器断言），通鉴 264 天復三年「蜀之議者，以瞿唐，蜀之險要」入引+窗口断言；快照瞿塘16/瞿唐11两式在录；白居易《浪淘沙》「相恨不如潮有信」复用卷028 源入引（快照潮有信恰两=019+028机器断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-335-person' AS id, 'bg-335-person' AS subject_id, 'context' AS property_key, '**有传之人通鉴无名第二枚**：xts-203「==李益==」传唯一+史部李益唯203七处机器断言；V033 六段链在册零重开硬断言，本迁移续引传尾段（俄-{復}-舊官/累遷{{PUA}}賢殿學士/凌藉士/右散騎常侍/大和初礼部尚書致仕——{{PUA}} 缺口声明 V033 同款；**同传分任首枚**：前段在 V033 终段在本迁移）；**通鉴 75 卷李益恰零**机器断言；眘虛史部全零（V075 在册判例复核）；V075 异议两见证分属两诗+本诗两见证同署——署名账对清仍不裁决异文；KNOWN 零如实记录第卅五例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-335-scene' AS subject_id, 'context' AS property_key, 'claim-bg-335-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-335-city' AS subject_id, 'context' AS property_key, 'claim-bg-335-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-335-world' AS subject_id, 'context' AS property_key, 'claim-bg-335-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-335-person' AS subject_id, 'context' AS property_key, 'claim-bg-335-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-335-scene' AS id, 'work-t300-335' AS work_id, 'SCENE' AS layer, '**诗的第一笔是一次失约**：「嫁得瞿塘賈，朝朝誤妾期」——嫁的是瞿塘的商人，误的是天天等的日期；二十个字里没有地名以外的风景，只有等。**ws 页的 poem 块存原样**：两个物理行、每行两个五言句、行1带一个行尾随行空格照登、行2不带、全页零异文标记（无标记即不造标记）。**存储面即定読面第四枚**（V076/V077/V078 之后）：V018 以 ws-raw 存的四行净文正是本页折叠面——折叠即两两拼接+行1 裁去那个随行空格（一次裁空格，介于 V076 裁标记与 V078 纯拼接之间；生成时拼合断言双向）。页题裸曲牌名「江南曲」而存储题「相和歌辭 江南曲」——**题名两态首枚**（V018 歌辭前缀题全库恰两面闭域，只登记不裁决）。署名 header 「author = 李益」逐字入引。**正文第二引上限用满第二十七例**（V018 句读式「嫁得瞿塘賈，……嫁與弄潮兒。」一引在先，零重开硬断言），此后此诗正文关闭。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-335-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-335-city' AS id, 'work-t300-335' AS work_id, 'CITY' AS layer, '**底本这次在账上**：notes 的 ↑ 回指「全唐詩·卷19」——卷019 卷单在册（134 条含019，机器断言）、fetch.log 入账（「全唐詩/卷019 -> vol019.txt 17673 chars」逐字入引）、inline 在录（019 李益块全文逐字入引——**在册底本首枚**：V075 卷256/V077 卷251 抓取 FAILED、V078 卷250 从未入账，本诗底本三账全在）。且**底本与选本两面全同首枚**：019 inline 与选本页折叠面逐字相同（V077 的 768 inline 而两面互异，019 两面不异——生成时全等断言）。**V075 专办兑现**：019 锚「==相和歌辭·江南曲==」恰十三——宋之問/劉眘虛/丁仙芝/于鵠/李益/李賀/李商隱/韓翃/溫庭筠/張籍/羅隱/陸龜蒙×2 十三署名闭域（机器断言），江南曲是**曲牌**不是单独诗题；眘虛的江南曲词为「美人何蕩漾…」（同调异诗，只计数不入引）——V075 并列的「019 署名眘虛 vs 选本署名李益」两见证**分属两诗**，本诗自己的 019 见证即李益块。**卷283 锚壳错配首枚**：「==[[江南曲 (李益)|江南曲]]==」锚而下挂 {{:江南曲 (長樂花枝雨點銷)}}（長樂花枝雨點銷是韓翃江南曲首句——245 锚韓翃）——逐字入引，只登记不修复不裁决（复用 source-quantangshi-283 第四次）。{{唐詩三百首}} 走 notes 内嵌挂法第三式（97 页闭域含本页——与 V075 body 独立行 59、V077「}}」随尾 145 成挂法三式总账）；页尾类目单行「唐詩」（28 页单类目闭域含本页；整理者动作：非史料声明、不升格，V048）。**恰新建 source 一枚 source-quantangshi-19**；复用 source-ws-t300-335、source-quantangshi-28（白居易浪淘沙）、source-quantangshi-283（V033 已立）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-335-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-335-world' AS id, 'work-t300-335' AS work_id, 'WORLD' AS layer, '**本页自带曲源注**：notes 解题整值逐字入引——「相和舊曲。絲竹更相和。執節者歌。本一部。魏明帝分為二。晉謂之清商三調。唐書樂志曰。平調、清調、瑟調。皆周房中曲之遺聲。又有楚調、側調。…凡相和。其器有笙、笛、節歌、琴、瑟、琵琶、箏七種。」（相和舊曲/執節者歌/清商三調/唐書樂志曰/七種五个解题语全库各恰一页=本页，机器断言——选本页替这首诗带着一段乐志）。**通鉴整族曲名零账**：江南曲/相和/平調/清調/瑟調/房中全零——编年史不记这种音乐的名字（机器断言）；通鉴关于这类音乐恰一句是退休乐：显庆三年段尉遲敬德「敬德晚年閒居，學延年術，修飾池台，奏清商樂以自奉養，不交通賓客，凡十六年。」（「清商」通鉴恰一恰在该卷，机器断言+年标题窗口断言——解题里是一整个乐制，通鉴里是一个功臣家的私乐）。**同字两界第二十四形态·异写跨界**：诗的「瞿塘」（带土）在通鉴与史部快照**全零**（机器断言）；异写「瞿唐」（带庚）两界各恰一——史部一处是杜甫传「大曆中，出瞿唐」（V016/V027已逐字引走用讫，域恰两迁移只对照不重开——让渡形态再次在场），通鉴一处是天復三年「蜀之議者，以瞿唐，蜀之險要，乃棄歸、峽，屯軍夔州。」（逐字入引+窗口断言——国的门槛 vs 商人出发处）；全唐诗快照瞿塘 16 处/瞿唐 11 处两种写法在录（机器断言）。白居易《浪淘沙》「相恨不如潮有信，相思始覺海非深。」复用卷028 源逐字入引（快照「潮有信」恰两=019+028——同一句「潮有信」在总集里另有白居易一响）。' AS body_text, 'SENIOR' AS audience, 'claim-bg-335-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-335-person' AS id, 'work-t300-335' AS work_id, 'PERSON' AS layer, '**有传之人，通鉴无名第二枚**（V078 皇甫冉反转首枚之后）：李益有新唐書卷203本传——xts「==李益==」传唯一、史部「李益」唯 203 卷七处（机器断言）。V033 已引六段链在册零重开硬断言（「李益，故宰相揆族子」起，止于「文章李益」辨同名段），本迁移**续引 V033 未取的传尾段**：「俄-{復}-舊官，累遷{{PUA}}賢殿學士。自負-{才}-，凌藉士，右散騎常侍。大和初，以禮部尚書致仕，卒。」（复旧官/集賢殿學士/凌藉人/右散騎常侍/大和初以礼部尚书致仕——传终于官；{{PUA}} 私用区字符缺口声明与 V033 同款照登）——一传两段，前段在 V033、终段在本迁移，**同传分任首枚**。**通鉴 75 卷「李益」恰零**（机器断言）：本传记足了他的一生，编年里没有他一行。眘虛在史部全零（「眘」字七史快照零——V075 在册判例复核不重开）：V075 那位零传记之人，其江南曲在 019 与本作同锚异诗。KNOWN 零第卅五例（V018 KNOWN text claim 在册零重开不碰，audit 反向断言）。选本页署名+019 块署名两见证同署李益，V075 的异议两见证分属两诗——署名账在两处对清，仍然不裁决任何异文。读法声明。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-335-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文 ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-335-scene' AS claim_id, 'source-ws-t300-335' AS source_id, '页面 江南曲 (嫁得瞿塘賈)（《唐詩三百首》第 335 首選本页；header author+poem 块两物理行存原样以「……」相连——行1行尾随行空格照登、行2不带、全页零异文标记（无标记即不造标记）；**存储面即定読面第四枚**：V018 ws-raw 四行净文=本页两两拼接+行1裁随行空格折叠面（生成时拼合双向断言）；**题名两态首枚**：页题裸名≠存储题带歌辭前缀（V018 前缀面恰两闭域）；正文第二引第二十六例在先零重开——第二十七例即此引' AS locator, '| title    = 江南曲……嫁得瞿塘賈，朝朝誤妾期。 
早知潮有信，嫁與弄潮兒。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-335-city' AS claim_id, 'source-ws-t300-335' AS source_id, '页面 江南曲 (嫁得瞿塘賈)（notes 头段（75% 评级+↑底本回指「全唐詩·卷19」+{{唐詩三百首}}内嵌同一 notes 值——挂法第三式 97 页闭域含本页，与 V075 独立行 59/V077 随尾 145 成挂法三式总账）+页尾类目单行（唐詩——28 页单类目闭域含本页；整理者动作：非史料声明、不升格，V048）+抓取日志卷019行入引（**在册底本首枚**：卷单 134 条含 019+fetch 入账+inline 在录——与 V075 256/V077 251 FAILED、V078 250 从未入账成在册对照）' AS locator, '| notes    = {{Textquality|75%}}↑ [[全唐詩/卷19#江南曲|全唐詩·卷19]]{{唐詩三百首}}……{{唐朝作品}}
[[Category:唐詩]]……全唐詩/卷019 -> vol019.txt 17673 chars' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-335-city' AS claim_id, 'source-quantangshi-19' AS source_id, '卷十九·「==相和歌辭·江南曲==」李益块全块（锚+署名+inline 全文逐字入引——**底本与选本两面全同首枚**：019 inline 与选本页折叠面逐字全等（生成时断言）；**V075 专办兑现**：本卷锚恰十三、十三署名闭域（宋之問/劉眘虛/丁仙芝/于鵠/李益/李賀/李商隱/韓翃/溫庭筠/張籍/羅隱/陸龜蒙×2，机器断言）——江南曲即曲牌；眘虛块系同调异诗只计数不入引；裸锚「==江南曲==」零（前缀锚唯一形态）；**本迁移恰新建此卷页源一枚**）' AS locator, '==相和歌辭·江南曲==
李益

嫁得瞿塘賈，朝朝誤妾期。早知潮有信，嫁與弄潮兒。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-335-city' AS claim_id, 'source-quantangshi-283' AS source_id, '卷二百八十三·「==[[江南曲 (李益)|江南曲]]==」锚下挂 {{:江南曲 (長樂花枝雨點銷)}}逐字入引（**锚壳错配首枚**：锚署李益、壳指韓翃江南曲首句——245 卷锚韓翃机器断言侧证；只登记不修复不裁决；283 源第四次复用零新建）' AS locator, '==[[江南曲 (李益)|江南曲]]==
{{:江南曲 (長樂花枝雨點銷)}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-335-world' AS claim_id, 'source-ws-t300-335' AS source_id, '页面 江南曲 (嫁得瞿塘賈)（notes 解题整值逐字入引——相和舊曲/執節者歌/清商三調/唐書樂志曰/七種五个解题语全库各恰一页=本页（机器断言）：选本页替这首诗带着一段乐志；与 WORLD 行通鉴零曲名断言合成两界乐账对照）' AS locator, '相和舊曲。絲竹更相和。執節者歌。本一部。魏明帝分為二。晉謂之清商三調。唐書樂志曰。平調、清調、瑟調。皆周房中曲之遺聲。又有楚調、側調。楚調者。漢房中樂也。側調者。生於楚調。與前三調總謂之相和。凡相和。其器有笙、笛、節歌、琴、瑟、琵琶、箏七種。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-335-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '卷二百·显庆三年（戊午，六五八）段尉遲敬德「敬德晚年閒居……奏清商樂以自奉養，不通交賓客，凡十六年。」+卷二百六十四·天復三年（癸亥，九〇三）段「蜀之議者，以瞿唐，蜀之險要，乃棄歸、峽，屯軍夔州。」（**通鉴清商恰一/瞿唐恰一**+**异写跨界**：瞿塘通鉴史部全零、瞿唐各恰一；两段各年标题窗口断言；江南曲/相和/平調/清調/瑟調/房中通鉴全零——编年史无这些曲名的账）' AS locator, '敬德晚年閒居，學延年術，修飾池台，奏清商樂以自奉養，不交通賓客，凡十六年。年七十四，以病終，朝廷恩禮甚厚。……蜀之議者，以瞿唐，蜀之險要，乃棄歸、峽，屯軍夔州。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-335-world' AS claim_id, 'source-quantangshi-28' AS source_id, '卷二十八·白居易《浪淘沙》「借問江湖與海水，何似君情與妾心。相恨不如潮有信，相思始覺海非深。」复用 V018 已立卷页源逐字入引（快照「潮有信」恰两=019 本诗+028 居易——同一句「潮有信」在总集里另有回响；雜曲歌辭面同族对照）' AS locator, '借問江湖與海水，何似君情與妾心。
相恨不如潮有信，相思始覺海非深。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-335-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, '卷二百零三·文藝下·李益传尾段逐字入引（**同传分任首枚**：V033 六段链在册零重开——本迁移续引未取的终官段「俄-{復}-舊官，累遷{{PUA}}賢殿學士。自負-{才}-，凌藉士，右散騎常侍。大和初，以禮部尚書致仕，卒。」——{{PUA}} 缺口声明 V033 同款照登；xts传唯一+史部李益唯203七处机器断言；**通鉴 75 卷李益恰零**——有传之人通鉴无名第二枚）' AS locator, '俄-{復}-舊官，累遷{{PUA|}}賢殿學士。自負-{才}-，凌藉士，右散騎常侍。大和初，以禮部尚書致仕，卒。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（四句五绝 1/1/1/1 顺次） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-335-scene' AS background_id, 'text-work-t300-335-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-335-city' AS background_id, 'text-work-t300-335-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-335-world' AS background_id, 'text-work-t300-335-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-335-person' AS background_id, 'text-work-t300-335-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 79, 'Li Yi''s Song of the South (work-t300-335) background layers (stage-D poem 60, five-character quatrain 1/1/1/1, tenth time): dating verdict fifty-four, forty-second shape of the title-evidence series -- the title IS a tune-name. THE V075 DEFERRAL, HONORED: V075 registered side by side, without adjudicating, "volume 019 signs Jiangnan-qu to Liu Shenxu" and "the anthology page signs it to Li Yi", and expressly left the case to V079. Opening the whole volume today: the anchor "==相和歌辭·江南曲==" occurs exactly thirteen times in volume 019, under thirteen bylines closed as a set (Song Zhiwen, Liu Shenxu, Ding Xianzhi, Yu Hu, LI YI, Li He, Li Shangyin, Han Hong, Wen Tingyun, Zhang Ji, Luo Yin, Lu Guimeng x2 -- machine-asserted): 江南曲 is a tune, thirteen poets wrote it; Liu Shenxu''s Jiangnan-qu is a different poem ("美人何蕩漾", counted never quoted, 3 inline markers) -- the two witnesses V075 set side by side belong to TWO DIFFERENT POEMS, and this poem''s own 019 witness is the Li Yi block. BASE BOOK ON RECORD, first of the series: the page''s notes pointer aims at volume 19, and volume 19 is in the 134-entry corpus volume list, in the fetch log ("全唐詩/卷019 -> vol019.txt 17673 chars", quoted verbatim), and holds the poem INLINE -- after V075''s 256 and V077''s 251 logged FAILED and V078''s 250 was never even fetched, the fourth base-book fate is: present. BASE FACE = ANTHOLOGY FACE, first seen: the volume-019 inline text is byte-identical to the folded face of the anthology page (generator asserts the equality) -- the mirror of V077, where the 768 inline text and the anthology face DIFFER. ANCHOR/SHELL MISMATCH, first seen: volume 283 anchors "==[[江南曲 (李益)|江南曲]]==" and transcludes {{:江南曲 (長樂花枝雨點銷)}} -- whose first line is Han Hong''s Jiangnan-qu (volume 245 anchors it under Han Hong): the anchor signs Li Yi, the shell points at another man''s poem; quoted verbatim, registered, never repaired, never adjudicated (volume 283''s source at its fourth reuse, created by V033). NEW SOURCES: exactly one -- source-quantangshi-19 (audit: exactly one source insert, one source delete in rollback); ws-t300-335 (second reuse), quantangshi-28 and quantangshi-283 are existing rows. SAME-CHARACTER-TWO-REALMS, twenty-fourth shape -- the variant-grapheme crossing, first seen: the poem''s 瞿塘 (with the earth radical) scores ZERO in both the Tongjian and the history snapshots (machine-asserted); the variant 瞿唐 (with the hall radical) appears exactly once in each realm -- in the histories it is Du Fu''s biography "大曆中，出瞿唐", already quoted verbatim and used up by V016 and V027 (domain exactly those two, machine-asserted; the conceded shape on stage again, juxtaposed only), and in the annals it is Tianyou 3 (guihai, 903): "the advisers of Shu held that Qutang was Shu''s strategic pinch, so they abandoned Gui and Xia and garrisoned Kuizhou" -- quoted verbatim with year-heading window assertion; the poem''s Qutang is where a merchant''s wife sends him off, the Shu council''s Qutang is a kingdom''s doorframe. In the Whole-Tangshi snapshot both graphforms are at home (瞿塘 16 / 瞿唐 11, machine-asserted). THE ANNALS CARRY NO TUNE-NAMES: 江南曲/相和/平調/清調/瑟調/房中 all zero in the 75 Tongjian volumes (machine-asserted); the annals'' exactly one sentence about this music is a retirement concert -- Xianqing 3 (wuwei, 658): Yuchi Jingde "in his late years lived at leisure, studied longevity arts, built up ponds and terraces, performed qingshang music for his own upkeep, and did not receive guests, sixteen years in all" (清商 exactly once, in that volume, machine-asserted; window asserted) -- the page-note carries a whole musical system, the Tongjian one retired general''s private band. THE PAGE CARRIES ITS OWN MUSIC TREATISE: the notes field''s jieti quoted whole ("相和舊曲。絲竹更相和。執節者歌。…唐書樂志曰。平調、清調、瑟調。皆周房中曲之遺聲…凡相和。其器有笙、笛、節歌、琴、瑟、琵琶、箏七種。") -- five jieti phrases each occurring on exactly one page corpus-wide, this page (machine-asserted). Bai Juyi''s 浪淘沙 "相恨不如潮有信，相思始覺海非深" reused from volume 028 (snapshot 潮有信 exactly twice: 019 + 028, machine-asserted) -- the same tide-with-troth line echoing once more in the same collection. PAGE FORM: {{唐詩三百首}} hangs INSIDE the notes value -- hang style three, closed set of 97 pages including this one, completing the three-style ledger with V075''s standalone body line (59) and V077''s "}}" inline hang (145); the footer is a SINGLE category line 唐詩 (closed set of 28 pages including this one; curator action, not upgraded, V048). THE STORED FACE IS THE READING FACE, fourth of its series: V018 stored four clean lines as this page''s folded face -- fold = pairwise concatenation PLUS one trimmed trailing space at the end of physical line 1 (between V076''s marker-trimming and V078''s pure concatenation; generator asserts both directions). TITLE, TWO STATES, first seen: the page title is the bare tune-name 江南曲 while V018 stored "相和歌辭 江南曲" with its music-class prefix (V018''s prefixed titles form a closed pair corpus-wide: 金縷衣 and this one, machine-asserted) -- registered, not adjudicated. PERSON: A MAN WITH A BIOGRAPHY AND NO ANNAL LINE, second of the series (after V078''s Huangfu Ran): Li Yi has his own biography in New Tangshu 203 (the "==李益==" heading unique, 7 hits in the history snapshot all in that one volume, machine-asserted). V033 quoted a six-segment chain of it, which stays closed (hard assertion); THIS migration continues with the segment V033 did not take -- "俄-{復}-舊官，累遷{{PUA}}賢殿學士。自負-{才}-，凌藉士，右散騎常侍。大和初，以禮部尚書致仕，卒。" (restored to his old post, presented to the Jixian Hall through a page-private-use-area gap declared exactly as V033 declared his, bullying his peers, Right Vice Director of the Instruction Bureau, retired as Minister of Rites in the Dahe era, died) -- ONE BIOGRAPHY SHARED BY TWO MIGRATIONS, first seen: the man''s opening in V033, his ending here. Yet the 75 Tongjian volumes score ZERO for 李益 (machine-asserted): the biography is complete and the annals have not one line on him. Liu Shenxu stays zero across the history snapshot (V075''s precedent rechecked, not re-opened). Body use-ceiling, twenty-seventh instance: V018''s punctuated excerpt on this poem ("嫁得瞿塘賈，……嫁與弄潮兒。") stands first and is never re-opened (hard assertion). KNOWN zero honestly recorded (thirty-fifth instance -- V018''s KNOWN text claim stays untouched; audit reverse-asserts no KNOWN literal in this migration); closed precedent keywords (V018''s punctuated quote and header-author line, V033''s six-segment chain and its 283 shell, V016/V027''s Qutang sentence, V075''s Shenxu lines, V056''s tear-trace) stay out of all citations of this migration.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 79);
COMMIT;
