-- V082：杜甫《野望》(work-t300-215) 四层背景（阶段 D 第 63 首·账内折叠与同锚相碰）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014、V015、V016、V018、V020、V021–V024、V026、V027、V033、V035、V039、
--       V042、V048、V049、V052、V053、V055–V081 已执行
--       （work-t300-215 与其 text-work-t300-215-ws（version_code=vol-fold——V018 立此诗正文走
--       卷页路：底本 全唐詩/卷227，登记锚点「==野望杜甫|野望==」——存储八行实为选本 json 面
--       拆八（存储之 荅 卷页无有——卷227 荅恰零）；source-quantangshi-227（V018 立/V052 复用——
--       本迁移再复用零新建）；source-zizhi-tongjian-events（V014/V015 立）、source-jiutangshu-dufu
--       （V010 立/V011 核验）、source-xintangshu-wenyi（V016 立）是既有行；person-tang-du-fu 挂
--       PENDING 署名；**本迁移恰新建一枚 source：source-ws-t300-215**——《唐詩三百首》选本页源
--       （页名消歧形「野望__西山白雪三奇戍」；audit 断言本文件恰一枚 poetry_source INSERT、
--       回滚恰删此一枚）；判例在册句（V018 句读式「西山白雪三奇戍，……不堪人事日蕭條。」、
--       V018 锚点脱落登记语「==野望杜甫|野望==」、V024「吐蕃陷松、維、保三州及雲山新築二城…」、
--       V016/V022/V023/V024 严武奏辟语「嚴武鎮成都，奏為節度…」、V021 出甫為華州司功段、
--       V080「關畿亂離」「兒女餓殍者數人。」、V081 三面账诸句与「有時不冠」段——
--       只对照不重开）。
--
-- 数据源（可复现）：emit_v082.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（exit 0：V018 依赖面不断链，
--   215 联合锚可复现）：
--   ws-poems/野望__西山白雪三奇戍_.txt（<poem> 对句连写四行答面——Vtext 双壳行存原样；全页零
--   {{另}}/{{*}}+无 Textquality 机器断言；__ 后缀页 104/type 字段单品/类目两行单品/VH1 24/
--   空壳 24/双壳 22/无评级 37 闭域均含本页）、全唐詩快照卷227（两物理行答面——行1=存储拼合
--   逐字、行2=拼合荅→答断言；裸锚恰二/两联合锚各恰一断言）、选本 json 四分句=存储拆四逐字
--   断言（chinese-poetry 唐诗三百首.json 第 215 首）、V018 存储面重建比对、fetch.log（卷227
--   在册行「全唐詩/卷227 -> vol227.txt 8926 chars」——底本在册凭证只断言不入引）、通鑑卷224
--   （西山两枚逐字入引+两窗口断言）+通鑑 75 卷负证（诗面语七针全零；西山 19 处 14 卷/三城
--   恰23/聖朝恰10/高適 5 处三卷/崔旰 7 处两卷闭域只计数）+全唐詩负证（净句六针卷分布；
--   三奇戍恰一/三城戍零/荅聖朝零/答聖朝恰一）+史部负证（PERSON 四针各恰一各在其书；
--   三奇戍/三城戍/萬里橋全零；西山四处三书只计数）+既有迁移引文域逐句查重——在册零重开、
--   新源未立/复用源在册前提全部生成时断言。
--
-- 做：4 BACKGROUND content/claim/background + 7 组逐字引用（(claim,source) 主键每对恰一行）+
--   4 background_line（八句七律 **2/2/2/2 顺次**：scene→1,2 city→3,4 world→5,6 person→7,8，
--   绑 text-work-t300-215-ws 的 8 行）+ 恰新建 source 一枚（source-ws-t300-215）+
--   不碰 poetry_text_line。
-- 不做：**不新建除 ws-t300-215 外的任何 source**（audit 断言恰一枚、回滚恰删此一枚）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「三面只差一个字，而那个字早就在 V018 的账上；一条锚挂了两首诗」）：
--   * 三面异文（差恰一处荅/答）**只登记不裁决**——该折叠 V018 已登记在册（摘要明文），本迁移
--     只把三面各存原样入引；不排除编者另有所据本；
--   * **同锚相碰（裸锚卷内恰二）只登记不裁决**：哪首当配哪锚是整理者的账，V018 的归属登记
--     （脱落语 LIKELY）在册零重开；另一首《野望》（梓州）入引只为见证题面碰撞，不评其诗；
--   * **三奇戍/三城旧说异文**：本快照三面皆「三奇」——「三城」在本快照无面（三城戍零），
--     不判孰是、不据旧说改字；
--   * 本诗不考系年：永泰/大曆窗口只立通鑑该段纪年，**不主张本诗作于该年**（无编年注可采）；
--   * 西山战线与诗为对照判决非史实因果——通鑑不因此诗存此段，诗不因通鑑作此句；
--   * V024 沦陷句在册零重开：三州归吐蕃那一笔已在账，本迁移不引不叠；
--   * 崔旰**同人两面各登不互证**——史面防御使与传面作乱之间的因果不铸；高適只档扫；
--   * 不巾(新史)对不冠(旧史)措辞异文只登不裁（旧史语 V081 在册零重开）；
--   * 页名/类目/双壳/type 字段系整理者动作：非史料声明、不升格，V048 判例；
--   * 「通鉴无名」严格限于本地 75 卷快照——不排除全鉴另有名字（无快照即不能说）；
--   * KNOWN 零如实记录（第卅八例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014/V015/V016/V018/V020/V021–V024/V026/V027/V033/V035/V039/V042/V048/V049/V052/
--     V053/V055–V081 已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 81，不含 82
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-215-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-227',
--     'source-ws-t300-215','source-zizhi-tongjian-events','source-jiutangshu-dufu',
--     'source-xintangshu-wenyi');                                       -- 恰四行（ws-t300-215 新建前不存在）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-215-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-215-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-215';                                  -- 8（2/2/2/2）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-215-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id='source-ws-t300-215';   -- 恰 1（本迁移所立）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-215'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-215';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-215-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V082_rollback.sql（按 id 全枚举删除；**source 只删一行**——
--   source-ws-t300-215 是本迁移新建的选本页源（恰一枚，审计断言）按 id 删除；
--   source-quantangshi-227 是 V018 所立/V052 复用的卷页源（本迁移复用），绝不删；
--   source-zizhi-tongjian-events / source-jiutangshu-dufu / source-xintangshu-wenyi
--   为他迁移所立，零删除；
--   work-t300-215 本体与其 text_line 8 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. 新建选本页源一枚（source-ws-t300-215——此诗选本页第一次立源） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-ws-t300-215' AS id, '维基文库《唐詩三百首》页面：野望（页名消歧形「野望__西山白雪三奇戍」）' AS title, NULL AS author, '维基文库《唐詩三百首》录入本' AS edition, 'https://zh.wikisource.org/wiki/野望__西山白雪三奇戍_' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v082.py 对 /tmp/src-dl 快照逐字定位。此诗 V018 立正文用的是《御定全唐詩》卷227（source-quantangshi-227，version_code vol-fold，登记锚点「==野望杜甫|野望==」）——三面独立见证：选本页作「答聖朝」，卷页作「答聖朝」，存储面（=选本 json）作「荅聖朝」——三面之差恰一处且在 V018 折叠账内；选本页全页零 {{另}}/{{*}} 标记、无 Textquality 评级（不自评级，只登记不裁决）。页名是消歧形（把首句嵌进页名——同卷另有《野望》「金華山北涪水西」）。本迁移引选本页非新源不能承载（audit 断言恰一枚 source INSERT、回滚恰删此一枚）。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-215-scene' AS id, 'BACKGROUND' AS entity_type, '215-scene' AS slug, '眼前：三面之差恰在折叠账内' AS title, '四层处境背景（阶段 D 第 63 首·八句七律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十七次判决（不考本诗系年——通鉴只立永泰/大曆西山战线两枚，两处年标题窗口机器断言，零铸造）；异文三面·账内折叠第一枚（三面之差恰一处恰在 V018 折叠账荅/答内——与 V081 账外一字成两态——生成时四处拼合/差行断言）；恰新建 source-ws-t300-215 一枚（页名消歧形 __ 后缀 104 闭域+恰名页不存在断言）；同锚相碰第一枚（裸锚卷内恰二——联合锚救回——两首野望并登只登记不裁决）；VtextStart 双壳 22 闭域+type 字段单品闭域+类目两行单品闭域（V048 不升格）+无评级 37 闭域；西山战线两枚窗口断言+西山 19/三城 23/聖朝 10 只计数+三奇戍唯一面三城戍零断言；V024 沦陷句在册零重开；高適五处只档扫；两传四段首入册（不巾对不冠只登不裁——崔旰同人两面各登不互证）；正文第二引第三十例零重开；KNOWN 零如实记录第卅八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-215-city' AS id, 'BACKGROUND' AS entity_type, '215-city' AS slug, '这座城：页名带首句，一锚两首相碰' AS title, '四层处境背景（阶段 D 第 63 首·八句七律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十七次判决（不考本诗系年——通鉴只立永泰/大曆西山战线两枚，两处年标题窗口机器断言，零铸造）；异文三面·账内折叠第一枚（三面之差恰一处恰在 V018 折叠账荅/答内——与 V081 账外一字成两态——生成时四处拼合/差行断言）；恰新建 source-ws-t300-215 一枚（页名消歧形 __ 后缀 104 闭域+恰名页不存在断言）；同锚相碰第一枚（裸锚卷内恰二——联合锚救回——两首野望并登只登记不裁决）；VtextStart 双壳 22 闭域+type 字段单品闭域+类目两行单品闭域（V048 不升格）+无评级 37 闭域；西山战线两枚窗口断言+西山 19/三城 23/聖朝 10 只计数+三奇戍唯一面三城戍零断言；V024 沦陷句在册零重开；高適五处只档扫；两传四段首入册（不巾对不冠只登不裁——崔旰同人两面各登不互证）；正文第二引第三十例零重开；KNOWN 零如实记录第卅八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-215-world' AS id, 'BACKGROUND' AS entity_type, '215-world' AS slug, '这个天下：通鑑里的西山战线' AS title, '四层处境背景（阶段 D 第 63 首·八句七律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十七次判决（不考本诗系年——通鉴只立永泰/大曆西山战线两枚，两处年标题窗口机器断言，零铸造）；异文三面·账内折叠第一枚（三面之差恰一处恰在 V018 折叠账荅/答内——与 V081 账外一字成两态——生成时四处拼合/差行断言）；恰新建 source-ws-t300-215 一枚（页名消歧形 __ 后缀 104 闭域+恰名页不存在断言）；同锚相碰第一枚（裸锚卷内恰二——联合锚救回——两首野望并登只登记不裁决）；VtextStart 双壳 22 闭域+type 字段单品闭域+类目两行单品闭域（V048 不升格）+无评级 37 闭域；西山战线两枚窗口断言+西山 19/三城 23/聖朝 10 只计数+三奇戍唯一面三城戍零断言；V024 沦陷句在册零重开；高適五处只档扫；两传四段首入册（不巾对不冠只登不裁——崔旰同人两面各登不互证）；正文第二引第三十例零重开；KNOWN 零如实记录第卅八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-215-person' AS id, 'BACKGROUND' AS entity_type, '215-person' AS slug, '这个人：不巾与不冠，崔旰两面' AS title, '四层处境背景（阶段 D 第 63 首·八句七律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十七次判决（不考本诗系年——通鉴只立永泰/大曆西山战线两枚，两处年标题窗口机器断言，零铸造）；异文三面·账内折叠第一枚（三面之差恰一处恰在 V018 折叠账荅/答内——与 V081 账外一字成两态——生成时四处拼合/差行断言）；恰新建 source-ws-t300-215 一枚（页名消歧形 __ 后缀 104 闭域+恰名页不存在断言）；同锚相碰第一枚（裸锚卷内恰二——联合锚救回——两首野望并登只登记不裁决）；VtextStart 双壳 22 闭域+type 字段单品闭域+类目两行单品闭域（V048 不升格）+无评级 37 闭域；西山战线两枚窗口断言+西山 19/三城 23/聖朝 10 只计数+三奇戍唯一面三城戍零断言；V024 沦陷句在册零重开；高適五处只档扫；两传四段首入册（不巾对不冠只登不裁——崔旰同人两面各登不互证）；正文第二引第三十例零重开；KNOWN 零如实记录第卅八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-215-scene' AS id, 'bg-215-scene' AS subject_id, 'context' AS property_key, '诗三面逐字入引：选本页 <poem> 四行（答面）、卷页 poem 两物理行（答面）、存储面（=选本 json，荅面）——**三面之差恰一处恰在 V018 折叠账内（荅/答——V018 摘要有明文）·账内折叠第一枚**（与 V081 账外一字成两态）；存储拆四=选本 json 逐字断言、卷页行1=存储拼合逐字/行2=拼合荅→答断言、选本页 vs json 恰差第三行断言、卷227 荅恰零断言；选本页零 {{另}}/{{*}} 标记机器断言——只登记不裁决；正文第二引第三十例零重开硬断言' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-215-city' AS id, 'bg-215-city' AS subject_id, 'context' AS property_key, '**此诗选本页第一次立源**：恰新建 source-ws-t300-215 一枚（audit 正反断言+回滚恰删此一枚）；**页名消歧制首入账**：页名「野望__西山白雪三奇戍」带首句——__ 后缀页 104 闭域含本页+恰名页野望.txt 不存在断言；**同锚相碰第一枚**：裸锚卷内恰二（两首野望共锚——另一首金華山北涪水西联合锚并登只登记不裁决）；VtextStart 双壳 22 闭域+VH1 24 闭域=空壳页集断言；type=詩 字段全库恰一页（单品闭域）；类目两行（无杜甫行）全库恰一页——与 V081 三行成两制（V048 不升格）；无评级页 37 闭域含本页；227 卷源复用零新建' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-215-world' AS id, 'bg-215-world' AS subject_id, 'context' AS property_key, '西山战线两枚通鑑首入册：严武击吐蕃于西山连拔数城（永泰元年窗口）+崔旰充西山防御使（大曆元年窗口）——各全快照恰一逐字入引；「西山」19 处 14 卷闭域只档扫；**三奇/三城字面账**：三奇戍全快照只此一面向（本诗三面皆三奇）；三城戍全快照恰两面并登——底本同卷卷227《西山三首》「辛苦三城戍」+通鑑 tj-210「琬考按三城戍兵」（景雲二年窗口·朔方事只登不入因果）——旧说本诗「三城」异文在本诗三面皆无面·只登记不裁决不据旧说改字；聖朝恰 10只计数不入引硬断言；V024 沦陷句在册零重开本迁移不引（域断言）；高適五处三卷只档扫不挪用；诗面语七针全零；对照判决非史实因果' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-215-person' AS id, 'bg-215-person' AS subject_id, 'context' AS property_key, '两传未引段首入册：旧唐書召补功曹+世旧待遇甚隆（各恰一）；新唐書世旧不巾段（恰一——**不巾对不冠两史措辞异文只登不裁**——旧史不冠语 V081 在册零重开）+崔旰乱梓夔语（恰一）；**同人两面第一枚**：崔旰通鑑史面（西山防御使）与传面（崔旰等亂）各登各账不互证不升格（通鑑七处两卷闭域只档扫）；V016 奏辟语在册零重开不引（域断言）；两传次序非纪年一律不铸；KNOWN 零如实记录第卅八例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-215-scene' AS subject_id, 'context' AS property_key, 'claim-bg-215-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-215-city' AS subject_id, 'context' AS property_key, 'claim-bg-215-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-215-world' AS subject_id, 'context' AS property_key, 'claim-bg-215-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-215-person' AS subject_id, 'context' AS property_key, 'claim-bg-215-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-215-scene' AS id, 'work-t300-215' AS work_id, 'SCENE' AS layer, '**异文三面·账内折叠第一枚（与 V081 账外一字恰成对）**：此诗存三面——存储面（V018 八行，version_code=vol-fold，选本 json 拆八）作「**荅**聖朝」；御定卷页面（卷227 两物理行）作「**答**聖朝」；选本页（wiki，对句连写四行）亦作「答聖朝」。**三面之差恰一处，且恰在V018 已登记的折叠账内（荅/答——V018 摘要有「先折叠登记过的异体字」明文）**：异文至此有账内/账外两态——V081 有账外一字（盤飧/盤餐不在其账），此诗全部差都在账内——两态成对。生成时断言：存储拆四=选本 json 四分句逐字；卷页行1=存储行1..4拼合逐字、行2=存储行5..8拼合后荅→答（差恰一处）；选本页四行 vs 选本 json 恰差第三行荅/答；卷227 全卷荅恰零。选本页零 {{另}}/{{*}} 标记（全页机器断言）——**只登记不裁决**，不排除编者另有所据本。正文第二引第三十例：V018 句读式「西山白雪三奇戍，……不堪人事日蕭條。」一引在先零重开硬断言，此后此诗正文关闭。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-215-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-215-city' AS id, 'work-t300-215' AS work_id, 'CITY' AS layer, '**页名就是消歧形·同锚相碰第一枚（联合锚救回）**：ws 此诗页名是「野望__西山白雪三奇戍」——**把首句嵌进页名**的消歧制（320 页带 __ 后缀页恰 104 闭域含本页；恰名页「野望.txt」不存在）。卷页侧更险：vol227 裸锚「==[[野望 (杜甫)|野望]]==」本卷恰**两处**——同卷两首《野望》共用一条锚（另一首作「金華山北涪水西」——梓州野望）——裸锚不满足唯一性，本迁移以**联合锚**（锚+<poem>+首句）各恰一入引：本诗块与另一首块并登，**题面只登记不裁决**（9 卷有「野望」题字样闭域档扫）。选本页形制：{{VH1|}} 壳+{{Vtext|}} 空壳/裸名行+八行 {{VtextStart}}…{{VtextEnd}} 双壳（双壳制 22 页闭域含本页——与 V081 裸 {{Vtext| 单行制成两制）；header 独有「| type     = 詩」字段（全 320 页恰一页——单品闭域首引）；页尾类目**两行**（无杜甫行——全 320 页恰一页含此连写——与 V081 三行成两制：类目多寡不齐，整理者动作不升格，V048）；notes 仅挂 {{唐詩三百首}}、全页无 Textquality——无评级页 37 闭域含本页（与 V081 同态）。此诗第一次有选本页源：恰新建 source-ws-t300-215 一枚；卷页源 source-quantangshi-227 （V018 立）复用零新建。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-215-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-215-world' AS id, 'work-t300-215' AS work_id, 'WORLD' AS layer, '**「西山白雪三奇戍」的那个西山，通鑑里有战线**：永泰元年段「**武以為漢州刺史，使將兵擊吐蕃於西山，連拔其數城，攘地數百里**」（严武账——全快照恰一、窗口断言）+大曆元年段「**以崔旰為茂州刺史，充西山防禦使**」（崔旰西山防线——恰一、窗口断言）；「西山」通鑑75 卷 19 处 14 卷闭域档扫（不逐处入引）；**三奇/三城字面账（同卷旁证）**：「三奇戍」全快照只此一面向（本诗三面皆三奇）；「三城戍」全快照有两面——一面恰在本诗底本**同一卷**（卷227 杜甫《西山三首》「辛苦三城戍，長防萬里秋」——整理者锚点题注「即岷山，捍阻羌夷，全蜀巨障」并登）、一面在通鑑 tj-210「琬考按三城戍兵」（景雲二年段——朔方事另一面入册只登不入因果——窗口断言）——旧说本诗「三城」异文**在本诗三面皆无面**，只登记不裁决、不据旧说改字；「聖朝」通鑑恰 10 处只计数不入引。V024 在册沦陷句（吐蕃陷松、維、保三州…劍南西山諸州亦入於吐蕃）在册零重开、本迁移不引——西山归吐蕃那一笔早已在账，此诗只对照不重开；高適五处三卷闭域档扫（其人通鑑自有一账，不挪用为本诗证明）。诗面语 野望/西山白雪/萬里橋/涓埃/遲暮/涕淚/清江 通鑑全零（闭域档扫）。**西山连拔与西山防御是史面实账，三奇戍是诗面门牌**——对照判决，非史实因果。' AS body_text, 'SENIOR' AS audience, 'claim-bg-215-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-215-person' AS id, 'work-t300-215' AS work_id, 'PERSON' AS layer, '**两部唐书里没被引过的两笔**：旧唐書——「**乆之，召補京兆府功曹**」（官守迁转账——全史部恰一首入册）+「**武與甫世舊，待遇甚隆**」（世旧账旧史面——恰一首入册；V016 所立奏辟语在册零重开本迁移不引）；新唐書——「**武以世舊，待甫甚善，親至其家。甫見之，或時不巾**」（恰一首入册——**不巾(新史)对不冠(旧史)两史措辞异文只登不裁**：旧史不冠语在 V081 浣花草堂段在册零重开）+「**武卒，崔旰等亂，甫往來梓、夔間**」（恰一首入册）。**同人两面第一枚**：崔旰——通鑑大曆元年「充西山防禦使」（史面，本迁移 WORLD 层入引）与新唐書「崔旰等亂」（传面，本入册）各登各账：通鑑崔旰七处两卷闭域只档扫——**两面并登不互证不升格**（史面防御使与传面作乱是否同一人的因果不铸）。杜甫依武、武卒而乱、甫往来梓夔——两传次序非纪年，本迁移一律不铸年代。野望望中的西山与传里的梓夔——草堂之外的人间——系读法声明；KNOWN 零如实记录第卅八例（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-215-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文 ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-215-scene' AS claim_id, 'source-ws-t300-215' AS source_id, '页面 野望（《唐詩三百首》第 215 首选本页——<poem> 对句连写四行存原样以「……」相连：答面；全页零 {{另}}/{{*}} 标记机器断言——裸差不系编者异读装置；全页无 Textquality——无评级页；本迁移恰新建此页源一枚）' AS locator, '西山白雪三奇戍，南浦清江萬里橋。……海內風塵諸弟隔，天涯涕淚一身遙。……唯將遲暮供多病，未有涓埃答聖朝。……跨馬出郊時極目，不堪人事日蕭條。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-215-scene' AS claim_id, 'source-quantangshi-227' AS source_id, '卷二百二十七·poem 两物理行存原样（答面；联合锚入引——裸锚本卷恰二相碰见 CITY 引；与 V018 存储面对账：行1逐字=存储拼合、行2=拼合后荅→答差恰一处——**账内折叠第一枚**（V018 折叠账荅/答在册明文）；正文第二引第三十例零重开）' AS locator, '==[[野望 (杜甫)|野望]]==
<poem>
西山白雪三奇戍，南浦清江萬里橋。海內風塵諸弟隔，天涯涕淚一身遙。
唯將遲暮供多病，未有涓埃答聖朝。跨馬出郊時極目，不堪人事日蕭條。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-215-city' AS claim_id, 'source-ws-t300-215' AS source_id, '页面 野望（页名消歧形「野望__西山白雪三奇戍」——__ 后缀 104 闭域含本页+恰名页不存在断言；{{VH1|}} 壳+{{Vtext|}} 空壳/裸名行+{{VtextStart}}…{{VtextEnd}} 双壳（22 闭域含本页——与 V081 单行制成两制）；「| type     = 詩」全库恰一页；类目两行无杜甫行（全库恰一页——V048 不升格）；notes 仅挂三百首无评级（37 闭域)）' AS locator, '{{VH1|野望}}……{{Vtext|}}
{{Vtext|杜甫}}……{{VtextStart}}未有涓埃答聖朝{{VtextEnd}}……| type     = 詩……[[Category:唐诗]] 
[[Category:七言律詩]]……| notes    = {{唐詩三百首}}
}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-215-city' AS claim_id, 'source-quantangshi-227' AS source_id, '卷二百二十七·另一首《野望》（梓州）联合锚恰一并登——裸锚「==[[野望 (杜甫)|野望]]==」本卷恰二·**同锚相碰只登记不裁决**（V018 以脱落登记语「==野望杜甫|野望==」立归属账在册零重开；9 卷有野望题字样闭域档扫；227 卷源 V018 立——复用零新建）' AS locator, '==[[野望 (杜甫)|野望]]==
<poem>
金華山北涪水西，仲冬風日始淒淒。山連越巂蟠三蜀，水散巴渝下五溪。
獨鶴不知何事舞，飢烏似欲向人啼。射洪春酒寒仍綠，目極傷神誰爲攜。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-215-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑三枚逐字（永泰元年段「武以為漢州刺史，使將兵擊吐蕃於西山，連拔其數城，攘地數百里」+大曆元年段「以崔旰為茂州刺史，充西山防禦使」——各全快照恰一各在其年窗口——西山战线实账；另登「琬考按三城戍兵」（景雲二年段——朔方事「三城」另一面只入册计数不入因果——窗口断言）；西山 19 处 14 卷/三城 23 处/聖朝恰 10 只计数不入引；V024 沦陷句在册零重开不引；高適五处三卷只档扫；对照判决非史实因果）' AS locator, '武以為漢州刺史，使將兵擊吐蕃於西山，連拔其數城，攘地數百里……以崔旰為茂州刺史，充西山防禦使……琬考按三城戍兵' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-215-world' AS claim_id, 'source-quantangshi-227' AS source_id, '卷二百二十七·《西山三首》「辛苦三城戍，長防萬里秋。」（全唐詩快照「三城戍」唯一面恰在本诗底本同卷——旧说本诗「三城」异文在同卷他诗有面、本诗三面皆作三奇——字面账并登不裁决；此句是杜甫另一组诗，不为本诗背书）' AS locator, '辛苦三城戍，長防萬里秋。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-215-person' AS claim_id, 'source-jiutangshu-dufu' AS source_id, '卷一百九十下·杜甫传两段（「乆之，召補京兆府功曹」官守迁转账+「武與甫世舊，待遇甚隆」世旧账——各全史部恰一首入册；V016 奏辟语在册零重开不引；两传次序非纪年不铸年代）' AS locator, '乆之，召補京兆府功曹。……武與甫世舊，待遇甚隆，' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-215-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, '卷二百一·文藝上·杜甫传两段（「武以世舊，待甫甚善，親至其家。甫見之，或時不巾」——不巾(新史)对不冠(旧史·V081 在册)两史措辞异文只登不裁；「武卒，崔旰等亂，甫往來梓、夔間」——与通鑑西山防御使句**同人两面**各登各账不互证——各恰一首入册）' AS locator, '武以世舊，待甫甚善，親至其家。甫見之，或時不巾，……武卒，崔旰等亂，甫往來梓、夔間。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（八句七律 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-215-scene' AS background_id, 'text-work-t300-215-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-215-scene' AS background_id, 'text-work-t300-215-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-215-city' AS background_id, 'text-work-t300-215-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-215-city' AS background_id, 'text-work-t300-215-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-215-world' AS background_id, 'text-work-t300-215-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-215-world' AS background_id, 'text-work-t300-215-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-215-person' AS background_id, 'text-work-t300-215-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-215-person' AS background_id, 'text-work-t300-215-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 82, 'Du Fu''s "Gazing from the Wilds" (work-t300-215) background layers (stage-D poem 63; seven-character regulated verse, eight lines, 2/2/2/2): dating verdict fifty-seven, no dating minted -- the Tongjian only establishes a western front under two machine-asserted year windows (Yan Wu strikes the Tibetans in the Western Mountains and takes city after city, Yongtai 1; Cui Gan made Defender of the Western Mountains, Dali 1). THREE-FACE WITNESS, WITHIN-LEDGER FOLD, first of its kind: three faces -- stored (= selection-json, reads 荅聖朝), imperial volume vol227 (答), anthology wiki page (答) -- differ in exactly one character, and that one is inside V018''s own registered fold (荅/答, stated in V018''s summary): paired with V081''s out-of-ledger character, variant divergence now has both states. Generator-asserted: stored-pairs == selection-json verbatim; volume line 1 == stored join verbatim, line 2 == join with 荅→答; page-vs-json differs only at line 3; vol227 has zero 荅. ANCHOR COLLISION, first instance: the bare anchor "==[[野望 (杜甫)|野望]]==" occurs exactly twice in vol227 -- two poems titled 野望 in one volume share it (the other reads 金華山北涪水西) -- so both blocks are quoted under joint anchors (anchor + <poem> + first line), each unique, registered not adjudicated. PAGE-NAME DISAMBIGUATION enters the ledger: the ws page is named 野望__西山白雪三奇戍_ -- the first line embedded in the page name (closed set of 104 __-suffixed pages; the plain page name does not exist). Page form: {{VtextStart}}…{{VtextEnd}} twin shells (closed set 22, pairing with V081''s single-line {{Vtext|}} regime); a "| type = 詩" header field unique to this page in all 320; a two-line category footer without the 杜甫 line, unique in 320 (two regimes against V081''s three lines -- curator variance, not upgraded, V048); unrated (no Textquality; closed set 37 includes this page). NEW SOURCE: exactly one -- source-ws-t300-215; the 227 volume source (V018, reused by V052) is reused again. WORLD: the poem''s "三奇戍" garrison-face is the snapshot''s only such face (三城戍 zero everywhere -- the old claimed 三城 variant has no face in this snapshot; not judged, not patched); 西山 19x/14 volumes and 三城 23x and 聖朝 10x are counted only, never quoted; V024''s registered fall-of-Song-Wei-Bao sentence stays closed and unquoted; Gao Shi 5x/3 volumes filed, never borrowed. Poem words zero across the Tongjian. PERSON: unquoted segments enter first -- old Tangshu "after a while he was recalled to supplement the功曹 of the Jingzhao prefecture" and "Wu and Fu were of old families; his treatment was generous"; new Tangshu "Wu, out of old acquaintance, treated Fu very well, coming to his house; when Fu met him he sometimes wore no headcloth" and "Wu died; Cui Gan and others rebelled; Fu travelled between Zi and Kui" -- the 不巾/不冠 wording difference between the two histories registered not adjudicated (the old-history 不冠 line closed by V081). SAME PERSON, TWO FACINGS, first instance: Cui Gan appears as the Tongjian''s Western Mountains defender (world layer, this migration) and the New Tangshu''s rebel (biography layer, this migration) -- two ledgers side by side, no cross-proof, no upgrade of causality. Body use-ceiling thirtieth instance -- V018''s punctuated excerpt stays first and un-reopened; KNOWN zero honestly recorded (thirty-eighth instance); biography order is not chronology -- no dating minted.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 82);
COMMIT;
