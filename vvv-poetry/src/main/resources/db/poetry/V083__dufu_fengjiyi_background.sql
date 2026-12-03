-- V083：杜甫《奉濟驛重送嚴公四韻》(work-t300-216) 四层背景（阶段 D 第 64 首·零新建源与转录面）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014、V015、V016、V017、V018、V020、V021–V024、V025、V026、V027、V033、V035、
--       V039、V042、V048、V049、V052、V053、V055–V082 已执行
--       （work-t300-216 与其 text-work-t300-216-ws（version_code=ws-fold——V018 立此诗正文走选本路：
--       存储八行实为选本 json 面拆八（「幾時桮重把」——桮在折叠账内——快照三面 桮 恰零）；
--       **本迁移六源全部复用零新建**——source-ws-t300-216（V018 立）、source-quantangshi-227
--       （V018 立/V052/V082 复用）、source-zizhi-tongjian-events（V014/V015 立）、
--       source-jiutangshu-dufu（V010 立/V011 核验）、source-xintangshu-wenyi（V016 立）、
--       source-dushi-xiangzhu（卷四——V017 立）、source-dushi-xiangzhu-05（卷五——V025 立）；
--       audit 断言本文件恰零枚 poetry_source INSERT、回滚恰零行 source 删除——**零新建第一枚**；
--       person-tang-du-fu 挂 PENDING 署名；判例在册句（V018 句读式「遠送從此別，……寂寞養殘生。」、
--       V018「header author=杜甫」、V073「notes {{Textquality|50%}}{{唐詩三百首}}」串、
--       V016/V022/V023/V024 严武奏辟语、V023 合两道语、V023/V024 薨三鎮劍南语、V022–V024 往依焉语、
--       V081 登床两形与「有時不冠」、V082 世舊两史与「乆之召補」、V021 房琯案语——只对照不重开）。
--
-- 数据源（可复现）：emit_v083.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（exit 0：V018 依赖面不断链，
--   216 锚+转录指针可复现）：
--   ws-poems/奉濟驛重送嚴公四韻.txt（恰名页存在——与 V082 消歧页名成两制；<poem> 对句连写四行
--   杯+？面；题栏 [[author:嚴武|嚴公]] 链全库恰一页；from/from2 双底本 32/3 闭域；50% 自报页
--   92 闭域；类目繁体两行（繁 255/简 34）；裸 poem 制 291 闭域；全页零 {{另}}/{{*}}+无壳断言）、
--   全唐詩快照卷227（锚恰一+{{:转录指针}}恰一——四净句 118 卷全零断言——**卷页转录面第一枚**；
--   {{: 5723 处 82 卷制度档扫；嚴公字样 4 卷只计数）、V018 存储面重建=选本 json 拆四逐字断言+
--   选本页 vs json 差行恰第 2 联断言+快照三面 桮 恰零断言（chinese-poetry 唐诗三百首.json 第 216 首）、
--   fetch.log（卷227 在册行——底本在册凭证只断言不入引）、通鑑卷221/222/224/228/236
--   （六枚逐字入引+六窗口断言）+通鑑 75 卷负证（驿名/讴歌/残生/净句全零；嚴武 9 处 4 卷/
--   嚴公恰一恰 tj-242/三朝恰三闭域）+史部负证（嚴武六处四书闭域；净句/三朝/奉濟全零）+
--   既有迁移引文域逐句查重——在册零重开、复用源在册前提全部生成时断言。
--
-- 做：4 BACKGROUND content/claim/background + 6 组逐字引用（(claim,source) 主键每对恰一行）+
--   4 background_line（五律八句 **2/2/2/2 顺次**：scene→1,2 city→3,4 world→5,6 person→7,8，
--   绑 text-work-t300-216-ws 的 8 行）+ **零新建 source（第一枚）** + 不碰 poetry_text_line。
-- 不做：**不新建任何 source**（audit 断言恰零枚 INSERT、回滚恰零行删除）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「卷页是一根指针，人名的认定写在题栏里」）：
--   * **卷页转录面**：vol227 面上此诗只有锚+{{:指针}}——诗体在卷快照零面；V018「同书异转录
--     第二证成立」的断言在册零重开，其卷面在本快照即此指针——这道缝只登记不推翻；转录正文
--     页不在快照内，不能据快照见其字；
--   * 三面字差（第 2 联 桮/杯）**只登记不裁决**——折叠 V018 在册；「？」标点差只选本页有面，
--     不排除编者另有所据本；
--   * **题栏认人（嚴公=嚴武）是整理者判断**：只登记不裁决，本迁移不以它铸史实；通鑑「嚴公」
--     恰一处是嚴公素另一人（同面异人只计数）；
--   * 本诗不考系年：通鑑三窗口只立该段纪年，注面无本诗编年注可采（注面皆他诗条目）——
--     **不主张本诗作于任何年**；
--   * 节度使账与诗为对照判决非史实因果——通鑑不因此诗存此段，诗不因通鑑作此句；
--   * 三朝两界只登不连：通鑑三处各自为人（上皇之乐/颜真卿/黄裳），不与诗面「三朝」连线；
--   * 注面四段挂**他诗条目**名下只登不挪（V081 崔明府判例同型）——不为本诗背书；
--   * 同人三面（题栏认/史面官账/注面世旧与诗人）各登各账**不铸一**（V082 崔旰两面对偶扩展）；
--   * 在册诸段（合两道/薨三鎮/往依焉/拒嚴武/登床/世舊措辞/有时不冠/房琯案）零重开只对照；
--   * 页名/类目繁简/50% 自报/裸 poem 制系整理者动作：非史料声明、不升格，V048 判例；
--   * 「奉濟驿名史部通鑑无名」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第卅九例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014/V015/V016/V017/V018/V020/V021–V027/V033/V035/V039/V042/V048/V049/V052/V053/
--     V055–V082 已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 82，不含 83
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-216-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-216',
--     'source-quantangshi-227','source-zizhi-tongjian-events','source-jiutangshu-dufu',
--     'source-xintangshu-wenyi','source-dushi-xiangzhu','source-dushi-xiangzhu-05');  -- 恰七行（全既有）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-216-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-216-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-216';                                  -- 8（2/2/2/2）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-216-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source;                                 -- 与执行前同数（零新建）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-216'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-216';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-216-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V083_rollback.sql（按 id 全枚举删除；**source 零删除**——本迁移零新建
--   （恰零枚，审计断言），七个用源全是既有行：ws-t300-216 系 V018 所立、quantangshi-227 系
--   V018 所立、tongjian/jiutangshu/xintangshu/dushi-xiangzhu(-05) 各系他迁移所立，绝不删；
--   work-t300-216 本体与其 text_line 8 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. 零新建 source（第一枚：六源全部在册复用——见文件头与 audit） ----------

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-216-scene' AS id, 'BACKGROUND' AS entity_type, '216-scene' AS slug, '眼前：三面有面，卷页只剩指针' AS title, '四层处境背景（阶段 D 第 64 首·五律八句 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十八次判决（不考本诗系年——通鑑三窗口只立该段纪年、注面无本诗编年注可采，零铸造）；**零新建 source 第一枚**（六源全在册——audit 断言 INSERT 恰零/回滚删除恰零行——与 V080–V082 恰新建一枚成两制）；**卷页转录面第一枚**（vol227只锚+{{:指针}}——四净句 118 卷全零断言——V018 在册断言之卷面之缝只登记不推翻）；三面字差恰一处（桮/杯·在 V018 折叠账内·生成断言）+？标点只选本页有面（35 闭域）；**题栏认人第一枚**（[[author:嚴武|嚴公]] 链全库恰一页——只登记不裁决——通鑑嚴公恰一恰另一人同面异人只计数）；三朝两界第 27 形态（通鑑恰三处三窗口/史部恰零/诗面恰本页）；自报页 92/无评级 37 两态+类目繁 255 简 34 两制+裸 poem 291/带壳两制（V048 不升格）；注面四段他诗条目只登不挪（V081 判例同型）；同人三面各登各账不铸一；正文第二引第三十一例零重开；KNOWN 零如实记录第卅九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-216-city' AS id, 'BACKGROUND' AS entity_type, '216-city' AS slug, '这座城：整理者在题栏里认了人' AS title, '四层处境背景（阶段 D 第 64 首·五律八句 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十八次判决（不考本诗系年——通鑑三窗口只立该段纪年、注面无本诗编年注可采，零铸造）；**零新建 source 第一枚**（六源全在册——audit 断言 INSERT 恰零/回滚删除恰零行——与 V080–V082 恰新建一枚成两制）；**卷页转录面第一枚**（vol227只锚+{{:指针}}——四净句 118 卷全零断言——V018 在册断言之卷面之缝只登记不推翻）；三面字差恰一处（桮/杯·在 V018 折叠账内·生成断言）+？标点只选本页有面（35 闭域）；**题栏认人第一枚**（[[author:嚴武|嚴公]] 链全库恰一页——只登记不裁决——通鑑嚴公恰一恰另一人同面异人只计数）；三朝两界第 27 形态（通鑑恰三处三窗口/史部恰零/诗面恰本页）；自报页 92/无评级 37 两态+类目繁 255 简 34 两制+裸 poem 291/带壳两制（V048 不升格）；注面四段他诗条目只登不挪（V081 判例同型）；同人三面各登各账不铸一；正文第二引第三十一例零重开；KNOWN 零如实记录第卅九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-216-world' AS id, 'BACKGROUND' AS entity_type, '216-world' AS slug, '这个天下：节度使账与三朝两界' AS title, '四层处境背景（阶段 D 第 64 首·五律八句 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十八次判决（不考本诗系年——通鑑三窗口只立该段纪年、注面无本诗编年注可采，零铸造）；**零新建 source 第一枚**（六源全在册——audit 断言 INSERT 恰零/回滚删除恰零行——与 V080–V082 恰新建一枚成两制）；**卷页转录面第一枚**（vol227只锚+{{:指针}}——四净句 118 卷全零断言——V018 在册断言之卷面之缝只登记不推翻）；三面字差恰一处（桮/杯·在 V018 折叠账内·生成断言）+？标点只选本页有面（35 闭域）；**题栏认人第一枚**（[[author:嚴武|嚴公]] 链全库恰一页——只登记不裁决——通鑑嚴公恰一恰另一人同面异人只计数）；三朝两界第 27 形态（通鑑恰三处三窗口/史部恰零/诗面恰本页）；自报页 92/无评级 37 两态+类目繁 255 简 34 两制+裸 poem 291/带壳两制（V048 不升格）；注面四段他诗条目只登不挪（V081 判例同型）；同人三面各登各账不铸一；正文第二引第三十一例零重开；KNOWN 零如实记录第卅九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-216-person' AS id, 'BACKGROUND' AS entity_type, '216-person' AS slug, '这个人：注家的世旧面与诗人面' AS title, '四层处境背景（阶段 D 第 64 首·五律八句 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十八次判决（不考本诗系年——通鑑三窗口只立该段纪年、注面无本诗编年注可采，零铸造）；**零新建 source 第一枚**（六源全在册——audit 断言 INSERT 恰零/回滚删除恰零行——与 V080–V082 恰新建一枚成两制）；**卷页转录面第一枚**（vol227只锚+{{:指针}}——四净句 118 卷全零断言——V018 在册断言之卷面之缝只登记不推翻）；三面字差恰一处（桮/杯·在 V018 折叠账内·生成断言）+？标点只选本页有面（35 闭域）；**题栏认人第一枚**（[[author:嚴武|嚴公]] 链全库恰一页——只登记不裁决——通鑑嚴公恰一恰另一人同面异人只计数）；三朝两界第 27 形态（通鑑恰三处三窗口/史部恰零/诗面恰本页）；自报页 92/无评级 37 两态+类目繁 255 简 34 两制+裸 poem 291/带壳两制（V048 不升格）；注面四段他诗条目只登不挪（V081 判例同型）；同人三面各登各账不铸一；正文第二引第三十一例零重开；KNOWN 零如实记录第卅九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-216-scene' AS id, 'bg-216-scene' AS subject_id, 'context' AS property_key, '三面存原样入引：选本页 <poem> 四行（杯+？面）、卷页锚+转录指针两行（**转录面第一枚——诗体在卷快照面零面·四净句 118 卷全零断言**）、存储面（=选本 json，桮面）在册对照；字差恰一处（第 2 联桮/杯·在 V018 折叠账内）、？标点只选本页有面（？ 页 35 闭域）；存储拆四=json 逐字断言、选本页 vs json 差行恰第 2 联断言、快照三面 桮 恰零断言；{{: 转录 5723 处 82 卷制度档扫；V018 在册断言与快照卷面之缝只登记不推翻（KNOWN 零重开）；零 {{另}}/{{*}} 机器断言；正文第二引第三十一例零重开硬断言' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-216-city' AS id, 'bg-216-city' AS subject_id, 'context' AS property_key, '**题栏认人第一枚**：title 字段 [[author:嚴武|嚴公]] 链——全 320 页恰一页（单品闭域）+ws 嚴公字样恰本页+qts 嚴公 4 卷/通鑑嚴公恰一恰另一人（同面异人只计数）——编辑判断只登记不裁决；header 自述双底本 from/from2（32 页闭域+杜集 3 页闭域含本页）；{{Textquality|50%}} 自报页 92 闭域（与 V081 无评级成两态——该 notes 串 V073 在册域零重开只对照）；类目繁体两行（繁 255/简 34 两制——V048 不升格）；裸 poem 制 291 闭域（与带壳页两制）；**零新建 source 第一枚**：六源全在册（audit 正反断言 INSERT 恰零/回滚 source 删除恰零行）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-216-world' AS id, 'bg-216-world' AS subject_id, 'context' AS property_key, '严武节度使账三枚通鑑首入册：拜西川（寶應元年窗口）+奏崔旰利州+再镇赂献诚求旰（永泰元年两窗口）——各全快照恰一逐字入引；嚴武 9 处 4 卷闭域只档扫；在册四段（合两道/薨三鎮/往依焉/拒嚴武）零重开不引（域断言）；**三朝两界第 27 形态**：通鑑恰三处三窗口（上元/建中/永貞）各自为人、史部恰零、诗面三朝 ws 恰本页——字同界异只登不连；奉濟/謳歌/殘生通鑑恰零；通鑑嚴公恰一恰嚴公素另一人只计数；对照判决非史实因果' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-216-person' AS id, 'bg-216-person' AS subject_id, 'context' AS property_key, '注面三段入册（各恰一）：國史補堂老/閣老称谓+至德初武累迁给事中（房琯案 V021 在册零重开）+顧注世旧注面（与 V082 两史世舊同账不互证——挺之名 V081 在册零重开）；麓堂詩話「高適嚴武韋迢郭受之詩附諸杜集」严武诗人面第三面只登；**注面条目他诗只登不挪**（V081 崔明府判例同型——四段皆他诗条目名下不为本诗背书不系年）；**同人三面各登各账**（题栏/史面/注面——V082 两面对偶扩展）不铸一；KNOWN 零如实记录第卅九例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-216-scene' AS subject_id, 'context' AS property_key, 'claim-bg-216-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-216-city' AS subject_id, 'context' AS property_key, 'claim-bg-216-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-216-world' AS subject_id, 'context' AS property_key, 'claim-bg-216-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-216-person' AS subject_id, 'context' AS property_key, 'claim-bg-216-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-216-scene' AS id, 'work-t300-216' AS work_id, 'SCENE' AS layer, '**三面各有面，卷面只剩指针（转录面第一枚）**：此诗三面——存储面（V018 八行，version_code=ws-fold，选本 json 拆八）作「**幾時桮重把，**」；选本页（wiki <poem> 对句连写四行）作「**幾時杯重把？**」；御定卷页面在 vol227 **只有锚+「{{:奉濟驛重送嚴公四韻}}」转录指针两行——诗体在卷快照面上零面**（四净句全唐詩 118 卷机器断言全零）。V018 当年断「页面自述底本 全唐詩/卷227（同书异转录，第二证成立）」——其第二证之**卷面**在本快照即此转录指针面，转录正文页不在快照内：在册断言与本快照面之间的这道缝只登记，不推翻V018（其 KNOWN text claim 零重开）。全唐詩 {{: 转录 5723 处 82/118 卷——转录是制度不是孤例（只档扫）。三面字差恰一处：第 2 联 桮/杯——**在 V018 折叠账内**（读法甲折叠在册明文）；标点差「？」只选本页有面（存储/json 作逗号——通篇 ？ 页 35 闭域含本页）；生成时断言：存储拆四=选本 json 逐字；选本页 vs json 差行恰第 2 联一处；快照三面 桮 恰零（存储之 桮 只在存储/json 面）。选本页零 {{另}}/{{*}} 标记——**只登记不裁决**。正文第二引第三十一例：V018 句读式「遠送從此別，……寂寞養殘生。」一引在先零重开硬断言。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-216-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-216-city' AS id, 'work-t300-216' AS work_id, 'CITY' AS layer, '**整理者在题栏里认了人（题栏认人第一枚）**：此页 title 字段把「嚴公」录成「奉濟驛重送**[[author:嚴武|嚴公]]**四韻」——人名认定嵌进题栏（全 320 页含 [[author: 链恰一页——单品闭域；ws「嚴公」字样页恰本页；qts「嚴公」四字样 4 卷只档扫；通鑑「嚴公」恰一处恰是另一人嚴公素——**同面异人只计数**）。整理者认嚴公=嚴武是编辑判断：只登记不裁决，本迁移不以它铸任何史实。页形制：header 自述双底本「from=杜工部集/卷12」+「from2=全唐詩/卷227」（from2 字段 32 页/杜集转录 3 页闭域均含本页——本页自证其两底本）；{{Textquality|50%}} 自报页（92 页闭域含本页——与 V081 的不自评级页恰成两态；此页 notes 串 V073 曾在他页入册（域 V073）零重开只对照）；页尾类目两行**繁体**「唐詩/五言律詩」（繁体类目 255 页/简体 34 页两制闭域——本页繁体，V081/V082 简体：整理者动作不齐，非史料声明、不升格，V048）；全页无 VH1/Vtext 壳（裸 poem 制 291 页闭域——与 V081/V082 带壳页成两制）。**零新建 source 第一枚**：此诗六源全部在册——ws-t300-216 系 V018 所立（audit 断言 SQL 里 source INSERT 恰零、回滚 source 删除恰零行）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-216-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-216-world' AS id, 'work-t300-216' AS work_id, 'WORLD' AS layer, '**送别的对象在通鑑里是一路节度使**：拜西川「**壬戌，以兵部侍郎嚴武為西川節度使。**」（寶應元年窗口）+ 奏辟属吏「**初，劍南節度使嚴武奏將軍崔旰為利州刺史**」与再镇「**及武再鎮劍南，賂山南西道節度使張獻誠以求旰**」（永泰元年两窗口）——各全快照恰一逐字入册；「嚴武」通鑑 9 处 4 卷闭域档扫（在册四段——V023 合两道、V023/V024 薨三鎮劍南、V022–V024 往依焉、V081 徐知道拒嚴武——零重开只对照不引）。**三朝两界第 27 形态**：诗面「**三朝出入榮**」的三朝是门楣话，通鑑「三朝」恰三处各在其卷各自为人——上元元年「陛下有三朝之樂」、建中四年「顏真卿三朝舊臣」、永貞元年「黃裳受恩三朝」（三窗口断言；史部「三朝」恰零）——字同界异，只登不连；诗面「三朝」ws 恰本页。奉濟驿名通鑑史部恰零（驿在诗面不在史面）；謳歌/殘生通鑑恰零；通鑑「嚴公」恰一处是嚴公素另一人（只计数不入因果）。节度使账与诗为对照判决非史实因果——诗不因通鑑作，通鑑不因此诗存。' AS body_text, 'SENIOR' AS audience, 'claim-bg-216-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-216-person' AS id, 'work-t300-216' AS work_id, 'PERSON' AS layer, '**注家笔下的严武三面（皆在他诗条目名下）**：仇注卷五「奉贈嚴八閣老」条目——「**國史補宰相相呼為堂老兩省相呼為閣老**」（尊称账）、「**至德初武以房琯薦累遷給事中**」（官守迁转账注面——房琯一案 V021 在册零重开只对照）、「**顧注武父挺之與公友善故稱武為妙年而自稱老夫**」（**世旧注面**——与 V082 两史「世舊」措辞同账各登不互证：史面言世舊待遇，注面言父辈友善之故——挺之名与 V081 嚴挺之语在册零重开）；仇注卷四引李東陽《麓堂詩話》「**高適嚴武韋迢郭受之詩附諸杜集皆有可觀**」（**严武诗人面**——其诗附杜集流传：第三面只登）。**注面条目他诗只登不挪**（V081 崔明府判例同型）：四段皆挂他诗条目名下，不为本诗背书、不据以系年——此诗无编年注可采，一律不铸年代。两史已引诸段（登床/不巾/世舊措辞——V081/V082 在册）零重开只对照。「奉濟驛重送」的嚴公是谁：页上题栏认（CITY）、通鑑有官账（WORLD）、注家有世旧（PERSON）——**同人三面各登各账**（V082 崔旰两面的对偶扩展），认定合看留给读者，不铸一。KNOWN 零如实记录第卅九例（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-216-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文 ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-216-scene' AS claim_id, 'source-ws-t300-216' AS source_id, '页面 奉濟驛重送嚴公四韻（《唐詩三百首》第 216 首选本页——<poem> 对句连写四行存原样以「……」相连：第 2 联杯+？面；全页零 {{另}}/{{*}} 标记+无 VH1/Vtext 壳机器断言；此页 V018 已立源——本迁移零新建复用）' AS locator, '遠送從此別，青山空復情。……幾時杯重把？昨夜月同行。……列郡謳歌惜，三朝出入榮。……江村獨歸處，寂寞養殘生。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-216-scene' AS claim_id, 'source-quantangshi-227' AS source_id, '卷二百二十七·锚+转录指针两行存原样（**转录面第一枚**：诗体在卷快照面零面——四净句 118 卷全零断言；V018「同书异转录第二证」之卷面在本快照即此指针——缝只登记不推翻；{{: 转录 5723 处82 卷制度档扫；正文第二引第三十一例零重开）' AS locator, '==[[奉濟驛重送嚴公四韻]]==
{{:奉濟驛重送嚴公四韻}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-216-city' AS claim_id, 'source-ws-t300-216' AS source_id, '页面 奉濟驛重送嚴公四韻（题栏 [[author:嚴武|嚴公]] 链全库恰一页——整理者认人只登记不裁决；自述双底本 from 杜工部集/卷12+from2 全唐詩/卷227（32/3 闭域含本页）；类目繁体两行（繁 255/简 34 两制——整理者动作不升格 V048；50% 自报页与无评级页两态——该 notes 串 V073 在册零重开只对照不入引））' AS locator, '| title    = 奉濟驛重送[[author:嚴武|嚴公]]四韻……| from     = 杜工部集/卷12……| from2     = 全唐詩/卷227……[[Category:唐詩]]
[[Category:五言律詩]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-216-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑六枚逐字（寶應元年窗口拜西川节度+永泰元年两窗口奏崔旰利州/再镇赂求旰——严武节度使账首入册；三朝恰三处三窗口上元元年/建中四年/永貞元年各自为人只登不连；嚴武 9 处 4 卷/在册合两道薨三鎮往依拒严武四段零重开不引；奉濟謳歌殘生恰零；嚴公恰一恰嚴公素另一人只计数；对照判决非史实因果）' AS locator, '壬戌，以兵部侍郎嚴武為西川節度使。……初，劍南節度使嚴武奏將軍崔旰為利州刺史……及武再鎮劍南，賂山南西道節度使張獻誠以求旰……陛下有三朝之樂……顏真卿三朝舊臣……黃裳受恩三朝' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-216-person' AS claim_id, 'source-dushi-xiangzhu-05' AS source_id, '杜詩詳註卷五·奉贈嚴八閣老条目三段（{{SK anchor|}} 标记照登——他诗条目名下**只登不挪**：國史補堂老/閣老称谓+至德初武累迁给事中（房琯案 V021 只对照）+顧注世旧注面（与两史世舊同账不互证）；注源复用零新建）' AS locator, '{{SK anchor|奉贈嚴八閣老}}……國史補宰相相呼為堂老兩省相呼為閣老……至德初武以房琯薦累遷給事中……顧注武父挺之與公友善故稱武為妙年而自稱老夫' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-216-person' AS claim_id, 'source-dushi-xiangzhu' AS source_id, '杜詩詳註卷四·引李東陽《麓堂詩話》段（高適嚴武韋迢郭受之詩附諸杜集皆有可觀——严武诗人面第三面只登不展开；注源复用零新建）' AS locator, '高適嚴武韋迢郭受之詩附諸杜集皆有可觀' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（五律八句 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-216-scene' AS background_id, 'text-work-t300-216-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-216-scene' AS background_id, 'text-work-t300-216-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-216-city' AS background_id, 'text-work-t300-216-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-216-city' AS background_id, 'text-work-t300-216-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-216-world' AS background_id, 'text-work-t300-216-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-216-world' AS background_id, 'text-work-t300-216-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-216-person' AS background_id, 'text-work-t300-216-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-216-person' AS background_id, 'text-work-t300-216-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 83, 'Du Fu''s "Farewell Again to Lord Yan at Fengji Post, Four Rhymes" (work-t300-216) background layers (stage-D poem 64; five-character regulated verse, eight lines, 2/2/2/2): dating verdict fifty-eight, no dating minted -- the Tongjian''s three year windows date only their own entries, and the commentary has no dating note for this poem. ZERO NEW SOURCES, first of its kind: all six sources already registered (the page source was established by V018 itself) -- the audit asserts exactly zero poetry_source INSERTs in the SQL and exactly zero source deletions in the rollback, pairing with V080-V082''s "exactly one new source" into two regimes. TRANSCRIPTION FACE, first instance: on vol227 this poem is only anchor plus the transclusion pointer line "{{:奉濟驛重送嚴公四韻}}" -- the poem text has no face on the volume snapshot at all (four clean lines asserted zero across all 118 volumes): V018''s registered claim of a second attestation via the same book''s other transcription has, in this snapshot, exactly that pointer as its volume face -- the seam between the registered claim and the snapshot face is registered, V018 not overturned, its KNOWN text claim un-reopened; the {{: transclusion institution spans 5723 occurrences across 82 of 118 volumes (filed). Three faces, one character: stored (= selection-json) reads 幾時桮重把，; the anthology page reads 幾時杯重把？ -- the 桮/杯 difference is inside V018''s own fold ledger, while the question mark is face-local to the wiki page only (35-page closed set asserted); generator asserts stored-pairs == json verbatim and page-vs-json differing at exactly one couplet; 桮 appears zero times across all three snapshot faces. PAGE-NAME AUTHOR LINK, first instance: the page''s title field renders 嚴公 as "[[author:嚴武|嚴公]]" -- the curator embeds an identification of the addressee in the title bar (the only such page in all 320; 嚴公 on exactly one ws page; four qts volumes carry the string; in the Tongjian 嚴公 occurs exactly once -- 嚴公素, a different man: same-surface different-person, counted only). The identification is registered, never adjudicated into a fact. Page form: a self-declared double base (from 杜工部集/卷12 + from2 全唐詩/卷227; closed sets 32/3 include this page); a 50%-self-rated page (closed set 92, pairing with V081''s unrated page; the notes string''s V073 registration stays closed and unquoted); a TRADITIONAL two-line category footer (traditional 255 vs simplified 34 -- two regimes against V081/V082, curator variance not upgraded, V048); no transcript shells (bare-poem regime, 291 pages). WORLD: Yan Wu''s commission ledger enters first -- appointed Jiedushi of Xichuan (Baoying 1 window), memorializing Cui Gan as prefect of Lizhou, and "when Wu garrisoned Jianan again he bribed Zhang Xiancheng to get Gan" (two Yongtai 1 windows), each unique; the four registered Yan Wu segments (merging the two circuits, his death after three garrisons, Du Fu going to depend on him, Xu Zhidao blocking him) stay closed and unquoted. SAME CHARACTER TWO REALMS, twenty-seventh shape: the poem''s "三朝出入榮" hangs a household doorplate while the Tongjian uses 三朝 exactly three times in three volumes for three other men (Shangyuan 1, Jianzhong 4, Yongzhen 1 windows asserted), zero in the histories, 三朝 on exactly one ws page -- same character, different realms, registered unconnected. 奉濟 (the post), 謳歌, 殘生: zero across the Tongjian. PERSON: the commentary''s three faces of Yan Wu enter, all under OTHER poems'' entries -- the Guoshi bu note on the honorifics 堂老/閣老, "in Zhide 1 Wu, recommended by Fang Guan, was promoted to supervising secretary" (the Fang Guan case closed by V021, unquoted), and Gu Zhu''s note "Wu''s father Tingzhi was on friendly terms with Du, hence calling Wu ''the young one'' while calling himself ''the old man''" -- the commentary-side face of the family-acquaintance ledger whose history-side wording V082 registered, the two never cross-proved; plus the Sitong Shihua note that poems by Gao Shi, Yan Wu, Wei Tiao and Guo Shou were appended to Du''s collected works -- Yan Wu as poet, a third face, registered only. Notes filed under other poems do not back this poem nor date it: same-person-three-facings (page title / history / commentary), each in its own ledger, deliberately not merged into one verdict. KNOWN zero honestly recorded (thirty-ninth instance); body use-ceiling thirty-first instance -- V018''s punctuated excerpt stays first and un-reopened.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 83);
COMMIT;
