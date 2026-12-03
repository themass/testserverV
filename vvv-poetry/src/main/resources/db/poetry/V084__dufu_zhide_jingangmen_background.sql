-- V084：杜甫《至德二載甫自京金光門出問道歸鳳翔…》(work-t300-210) 四层背景（阶段 D 第 65 首·账外两字与题外有题）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014、V015、V016、V017、V018、V020、V021–V027、V032、V033、V035、V039、
--       V042、V047、V048、V049、V052、V053、V055–V083 已执行
--       （work-t300-210 与其 text-work-t300-210-ws（version_code=vol-raw——V018 立此诗正文走卷页路：
--       底本 全唐詩/卷225，登记锚点「==因許八奉寄江甯旻上人==」——实为邻条锚（在册 [V018] 零重开
--       只对照）；存储八行=选本 json 拆八=卷面两行拼合逐字全同（三面 殘/得 一致——生成断言）；
--       source-quantangshi-225（V018 立/V021/V080 复用——本迁移再复用零新建）、
--       source-zizhi-tongjian-events（V014/V015 立）、source-dushi-xiangzhu（卷四——V017 立）、
--       source-dushi-xiangzhu-05（卷五——V025 立）是既有行；
--       **本迁移恰新建一枚 source：source-ws-t300-210**——《唐詩三百首》选本页源（此诗选本页
--       第一次立源——audit 断言本文件恰一枚 poetry_source INSERT、回滚恰删此一枚）；
--       person-tang-du-fu 挂 PENDING 署名；判例在册句（V018 句读式「此道昔歸順，……駐馬望千門。」、
--       V015「田令孜帥神策兵五百奉帝自金光門出」、V016/V032/V047 左拾遺诸语、V073「50%」notes 串、
--       V081/V082/V083 三面账诸句——只对照不重开）。
--
-- 数据源（可复现）：emit_v084.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（exit 0：V018 依赖面不断链，
--   210 卷面两行可复现）：
--   ws-poems/至德二載甫自京金光門出_間道歸鳳翔_…txt（恰名页存在——单下划线空格折叠形 6 页闭域
--   含本页；<poem> 拆行八行无标点（猶/侍面）——42 页闭域含本页；题栏空格折叠間道面；notes 仅
--   三百首无评级 27 闭域；类目三行繁简混排——繁简同页 23 闭域含本页·pipe 排序键单品；全页零
--   {{另}}/{{*}}+无壳机器断言）、全唐詩快照卷225（自锚恰一（校记（一作間）嵌锚中）+<poem> 两
--   物理行（殘/得面）——存储拼合=卷面逐字全同断言；犹/侍两针 118 卷全零断言；一作校记 33 锚/
--   卷225 8 锚制度档扫）、选本 json（第 210 首——题面「出問道」全快照零面断言）、V018 存储面
--   重建三面账断言（V018 文件 猶破膽/近侍歸 恰零——**账外两字**）、fetch.log（卷225 在册行
--   「全唐詩/卷225 -> vol225.txt 12889 chars」——底本在册凭证只断言不入引）、通鑑卷218/245
--   （两枚逐字入引+两窗口断言 至德元年/太和九年）+通鑑 75 卷负证（净句六针全零；金光門恰二
--   恰两卷闭域）+全唐詩负证（殘/得各恰一；猶/侍全零）+史部负证（注面五针各恰一各在其卷；
--   金光門注面恰一；净句全零）+既有迁移引文域逐句查重——在册零重开、新源未立/复用源在册
--   前提全部生成时断言。
--
-- 做：4 BACKGROUND content/claim/background + 6 组逐字引用（(claim,source) 主键每对恰一行）+
--   4 background_line（五律八句 **2/2/2/2 顺次**：scene→1,2 city→3,4 world→5,6 person→7,8，
--   绑 text-work-t300-210-ws 的 8 行）+ 恰新建 source 一枚（source-ws-t300-210）+
--   不碰 poetry_text_line。
-- 不做：**不新建除 ws-t300-210 外的任何 source**（audit 断言恰一枚、回滚恰删此一枚）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「两字之差谁都没记过账，一首诗的题名有四面」）：
--   * **账外两字（猶破膽/近侍歸）只登记不裁决**：该两字不在 V018 折叠账内（文件恰零断言），
--     也不在任何既往册内；不排除编者另有所据本；三面各存原样入引；
--   * **题外有题四面（問道/問（一作間）/間道/自京竄至鳯翔）只登不裁**——json 题面全快照零面
--     （断言），卷锚校记只校题面兩字不涉诗 body；
--   * V018 此首登记锚为**邻条锚**：在册 [V018] 零重开只对照，本迁移不以邻锚铸任何事实；
--   * 本诗不考系年：仇注虽有**朱注編年**（有编年注首入册——与 V083 无编年注对照），一家之言
--     **仍不铸 time.span**；通鑑两窗口只立该段纪年——**不主张本诗作于任何年**；
--   * **金光門同字异时只登不连**：太和九年那段与杜甫无关，tj-254 段 V015 在册零重开不引；
--   * 行在之路与诗为对照判决非史实因果——通鑑不因此诗存此段，诗不因通鑑作此句；
--   * 注面编年/路线/地理与通鑑同事各面各登不互证；注面他诗条目（藺相如事典）只登不挪（V081）；
--   * 页名折叠/notes/类目繁简混排/pipe 键系整理者动作：非史料声明、不升格，V048 判例；
--   * 「通鉴无名/净句全零」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第四十例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014/V015/V016/V017/V018/V020–V027/V032/V033/V035/V039/V042/V047/V048/V049/V052/
--     V053/V055–V083 已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 83，不含 84
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-210-%';             -- 空
--   SELECT id FROM poetry_source WHERE id = 'source-ws-t300-210';       -- 空（本迁移新建）
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-225',
--     'source-zizhi-tongjian-events','source-dushi-xiangzhu','source-dushi-xiangzhu-05');  -- 恰四行（全既有）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-210-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-210-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-210';                                  -- 8（2/2/2/2）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-210-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id = 'source-ws-t300-210'; -- 1
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-210'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-210';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-210-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V084_rollback.sql（按 id 全枚举删除；source 恰删 source-ws-t300-210 一枚——
--   本迁移新建（恰一枚，审计断言）；quantangshi-225 系 V018 所立（V021/V080 复用）、
--   tongjian/dushi-xiangzhu(-05) 各系他迁移所立——绝不删；work-t300-210 本体与其 text_line
--   8 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. 新建选本页源一枚（source-ws-t300-210——此诗选本页第一次立源） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-ws-t300-210' AS id, '维基文库《唐詩三百首》页面：至德二載甫自京金光門出 間道歸鳳翔…（页名空格折叠形）' AS title, NULL AS author, '维基文库《唐詩三百首》录入本' AS edition, 'https://zh.wikisource.org/wiki/至德二載甫自京金光門出_間道歸鳳翔_乾元初從左拾遺移華州掾_與親故別_因出此門_有悲往事.txt' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v084.py 对 /tmp/src-dl 快照逐字定位。此诗 V018 立正文用的是《御定全唐詩》卷225（source-quantangshi-225，version_code vol-raw，登记锚点「==因許八奉寄江甯旻上人==」——实为邻条锚，本迁移只对照不重开）——三面账：存储面（=选本 json）与卷面逐字全同（殘/得），选本页独作 猶/侍——两字之差不在 V018 账内（账外两字第一枚，只登记不裁决）。选本页拆行无标点、题栏径取校记异字「間道」不标、notes 仅选本标记无自报评级、类目繁简混排——整理者动作只登记。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-210-scene' AS id, 'BACKGROUND' AS entity_type, '210-scene' AS slug, '眼前：两字之差在谁面上' AS title, '四层处境背景（阶段 D 第 65 首·五律八句 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十九次判决（不考本诗系年——仇注虽有朱注編年（注面有编年注首入册），一家之言不铸 time.span，通鑑两窗口只立该段纪年；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-210——此诗 V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；与 V083 零新建成两制）；**账外两字第一枚**（选本页 猶破膽/近侍歸 与存储=卷面逐字全同的 殘/得 差恰两字·在 V018 账外（文件恰零断言）·与 V081 账外一字/V082 账内一字成三制·只登记不裁决）；**题外有题第一枚**（json 問道全快照零面断言/卷锚問（一作間）/选本页間道/仇注自京竄至鳯翔——四面题名只登不裁）；金光門同字异时第一枚（通鑑恰二恰两卷·V015 段在册零重开）；繁简混页 23/notes 无评级 27/拆行无标点 42/单下划线页名 6 闭域（V048 不升格）；注面他诗条目只登不挪（V081 判例同型）；两史入引零（PERSON 纯注面第一枚）；正文第二引第三十二例零重开；KNOWN 零如实记录第四十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-210-city' AS id, 'BACKGROUND' AS entity_type, '210-city' AS slug, '这座城：一首诗四面题名' AS title, '四层处境背景（阶段 D 第 65 首·五律八句 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十九次判决（不考本诗系年——仇注虽有朱注編年（注面有编年注首入册），一家之言不铸 time.span，通鑑两窗口只立该段纪年；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-210——此诗 V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；与 V083 零新建成两制）；**账外两字第一枚**（选本页 猶破膽/近侍歸 与存储=卷面逐字全同的 殘/得 差恰两字·在 V018 账外（文件恰零断言）·与 V081 账外一字/V082 账内一字成三制·只登记不裁决）；**题外有题第一枚**（json 問道全快照零面断言/卷锚問（一作間）/选本页間道/仇注自京竄至鳯翔——四面题名只登不裁）；金光門同字异时第一枚（通鑑恰二恰两卷·V015 段在册零重开）；繁简混页 23/notes 无评级 27/拆行无标点 42/单下划线页名 6 闭域（V048 不升格）；注面他诗条目只登不挪（V081 判例同型）；两史入引零（PERSON 纯注面第一枚）；正文第二引第三十二例零重开；KNOWN 零如实记录第四十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-210-world' AS id, 'BACKGROUND' AS entity_type, '210-world' AS slug, '这个天下：行在之路与一座晚八十年的门' AS title, '四层处境背景（阶段 D 第 65 首·五律八句 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十九次判决（不考本诗系年——仇注虽有朱注編年（注面有编年注首入册），一家之言不铸 time.span，通鑑两窗口只立该段纪年；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-210——此诗 V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；与 V083 零新建成两制）；**账外两字第一枚**（选本页 猶破膽/近侍歸 与存储=卷面逐字全同的 殘/得 差恰两字·在 V018 账外（文件恰零断言）·与 V081 账外一字/V082 账内一字成三制·只登记不裁决）；**题外有题第一枚**（json 問道全快照零面断言/卷锚問（一作間）/选本页間道/仇注自京竄至鳯翔——四面题名只登不裁）；金光門同字异时第一枚（通鑑恰二恰两卷·V015 段在册零重开）；繁简混页 23/notes 无评级 27/拆行无标点 42/单下划线页名 6 闭域（V048 不升格）；注面他诗条目只登不挪（V081 判例同型）；两史入引零（PERSON 纯注面第一枚）；正文第二引第三十二例零重开；KNOWN 零如实记录第四十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-210-person' AS id, 'BACKGROUND' AS entity_type, '210-person' AS slug, '这个人：注家的本题与编年注' AS title, '四层处境背景（阶段 D 第 65 首·五律八句 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十九次判决（不考本诗系年——仇注虽有朱注編年（注面有编年注首入册），一家之言不铸 time.span，通鑑两窗口只立该段纪年；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-210——此诗 V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；与 V083 零新建成两制）；**账外两字第一枚**（选本页 猶破膽/近侍歸 与存储=卷面逐字全同的 殘/得 差恰两字·在 V018 账外（文件恰零断言）·与 V081 账外一字/V082 账内一字成三制·只登记不裁决）；**题外有题第一枚**（json 問道全快照零面断言/卷锚問（一作間）/选本页間道/仇注自京竄至鳯翔——四面题名只登不裁）；金光門同字异时第一枚（通鑑恰二恰两卷·V015 段在册零重开）；繁简混页 23/notes 无评级 27/拆行无标点 42/单下划线页名 6 闭域（V048 不升格）；注面他诗条目只登不挪（V081 判例同型）；两史入引零（PERSON 纯注面第一枚）；正文第二引第三十二例零重开；KNOWN 零如实记录第四十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-210-scene' AS id, 'bg-210-scene' AS subject_id, 'context' AS property_key, '三面存原样入引：选本页 <poem> 八行拆行无标点（**猶/侍面**——42 页闭域）、卷页自锚+两物理行（**殘/得面**——与存储拼合逐字全同断言·V018 KNOWN 零重开）、存储面（=选本 json）在册对照；**账外两字第一枚**（猶破膽/近侍歸 在 V018 文件恰零断言——与 V081 账外一字/V082 账内一字成三制）；差行恰第 3/5 断言+净句 118 卷/75 通鑑/14 史部分布断言；一作校记 33 锚/卷225 8 锚只档扫；V018 邻锚登记语在册 [V018] 零重开只对照；零 {{另}}/{{*}}/壳断言；正文第二引第三十二例零重开' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-210-city' AS id, 'bg-210-city' AS subject_id, 'context' AS property_key, '**题外有题第一枚**：json 题面「出問道」全快照零面断言+卷锚「問（一作間）」校记嵌锚+选本页页名/题栏「間道」空格折叠（单下划线 6 页闭域含本页——与 __ 消歧 104 页两制）——四面题名只登不裁；notes 仅三百首无评级（恰本页面首入册·27 闭域——V073 50% 串此页无有）；类目三行繁简混排（繁简同页 23 闭域含本页——纯繁(V083)/纯简(V081/V082)/混排三制；pipe 排序键单品恰一页——V048 不升格）；**恰新建 source 一枚 source-ws-t300-210**（此诗 V018 走 vol-raw 选本页无源——audit 断言 INSERT 恰一枚/回滚恰删一枚——与 V083 零新建成两制）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-210-world' AS id, 'bg-210-world' AS subject_id, 'context' AS property_key, '两枚通鑑首入册各恰一各一窗口：改鳳翔郡（至德元年——行在之路）+全操入金光門（太和九年——**同字异时第一枚**：同门晚八十年只登不连）；通鑑金光門恰二恰两卷闭域——tj-254 田令孜语 V015 在册零重开不引（域断言）；鳳翔 223 处 41 卷/行在 23 卷只档扫；净句五枚通鑑恰零；注面鳯体改郡与通鑑敕文同事各面各登不互证；对照判决非史实因果' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-210-person' AS id, 'bg-210-person' AS subject_id, 'context' AS property_key, '注面本诗条五针各恰一入册：仇注五条目锚（**题外有题第四面**）+英華六字题变注+**朱注編年有编年注首入册**（与 V083 无编年注对照——仍不铸 time.span·零铸造不变量）+朱注路线（金光門注面——与通鑑两金光門三面各账不连线）+岐陽地理注；仇注四藺相如間道事典他诗条目只登不挪（V081 判例同型）；**两史入引零**（PERSON 层纯注面第一枚——与 V082/V083 成对照）；KNOWN 零如实记录第四十例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-210-scene' AS subject_id, 'context' AS property_key, 'claim-bg-210-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-210-city' AS subject_id, 'context' AS property_key, 'claim-bg-210-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-210-world' AS subject_id, 'context' AS property_key, 'claim-bg-210-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-210-person' AS subject_id, 'context' AS property_key, 'claim-bg-210-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-210-scene' AS id, 'work-t300-210' AS work_id, 'SCENE' AS layer, '**两字之差在选本页面上，不在任何账内（账外两字第一枚）**：三面——存储面（V018 八行，version_code=vol-raw，=选本 json 拆八）作「至今**殘**破膽」「近**得**歸京邑」；御定卷页面（vol225 两物理行）与之**逐字全同**（生成断言：存储拼合=卷面行1/行2——V018「正文与卷页逐字一致」之 KNOWN 在册零重开）；选本页八行（**拆行无标点制**——无标点页 42 闭域含本页，与 V083 选本页对句连写制成两制）独作「至今**猶**破膽」「近**侍**歸京邑」——两字差**不在V018 折叠账内**（V018 此首摘要通篇不涉 猶/侍——生成断言 V018 文件 猶破膽/近侍歸 恰零）。与 V081 账外一字、V082 账内一字**成三制**：异文差从此有账内/账外一处/账外两处三档。**只登记不裁决**——不排除任何一面另有所据；卷面自锚的校记「問（一作間）道」校的是题面兩字（一作校记 33 锚/118 卷制度只档扫），不涉诗 body 的 猶/侍。V018 此首登记锚「==因許八奉寄江甯旻上人==」实为邻条之锚（在册域 [V018] 零重开只对照）——本诗自锚恰一首入册，锚之出入只登不纠。生成时断言：存储拆四=json 逐字；卷面两行=存储拼合逐字；选本页 vs 存储差行恰第 3/5 两行；快照三面 猶/侍 只在选本页有面。正文第二引第三十二例：V018 句读式「此道昔歸順，……駐馬望千門。」一引在先零重开硬断言。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-210-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-210-city' AS id, 'work-t300-210' AS work_id, 'CITY' AS layer, '**一首诗四面题名（题外有题第一枚）**：选本 json 题面「…出**問**道歸鳳翔…」——此题面全快照零面（机器断言 0 命中：qts/ws/tj/史部皆无「出問道」）；御定卷页自锚作「出**問（一作間）**道」——校记嵌进锚里；选本页页名与题栏作「出_**間**道」——整理者径取校记异字入题不标（页名单下划线空格折叠制 6 页闭域含本页——与 V082 的 __ 消歧形 104 页成两制）；仇注条目名「自京竄至鳯翔喜達行在所」——注面题面第四面（PERSON 层入引）。四面只登不裁，哪面是「正题」不做判决。页形制：notes 行仅「{{唐詩三百首}}」无自报评级（该串恰本页面首入册——27 页闭域含本页；V073 在册的 50% 串此页无有）；页尾类目三行**繁简混排**「杜甫/唐诗(简)/唐詩三百首|杜甫(繁+pipe 排序键)」——繁简同页 23 页闭域含本页，与 V083 纯繁体、V081/V082 纯简体**成三制**；pipe 排序键单品恰一页——整理者动作皆非史料声明、不升格（V048）。**恰新建 source 一枚**：source-ws-t300-210——此诗 V018 立正文走卷页路（vol-raw），选本页此前从无源行，本迁移第一次立之（audit 断言恰一枚 poetry_source INSERT、回滚恰删此一枚；与 V083 零新建成两制）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-210-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-210-world' AS id, 'work-t300-210' AS work_id, 'WORLD' AS layer, '**诗走过的地方各有一面史账（同字异时第一枚）**：凤翔面「**敕改扶風為鳳翔郡。**」（至德元年窗口，全快照恰一）——此诗题里的鳳翔正是改名后的行在之路；金光門面「**全操等乘驛疾驅入金光門**」（太和九年窗口，恰一）——同一座门在通鑑的出现比杜甫晚八十年：**同字异时，只登不连**，不与诗连线铸因果。通鑑「金光門」恰二处两卷（tj-245/tj-254）——tj-254「田令孜帥神策兵五百奉帝自金光門出」V015 在册零重开不引只对照。鳳翔 223 处 41 卷、行在 23 卷只档扫不引；此诗净句五枚通鑑恰零；注面朱注「改扶風為鳯翔郡」（鳯异体）引舊書与通鑑敕文同事**各面各登不互证**（PERSON 入引）。节镇行在账与诗为对照判决非史实因果——诗不因通鑑作，通鑑不因此诗存。' AS body_text, 'SENIOR' AS audience, 'claim-bg-210-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-210-person' AS id, 'work-t300-210' AS work_id, 'PERSON' AS layer, '**仇注有本诗条，且有编年注（注面本诗条首入册）**：仇注卷五条目锚「**自京竄至鳯翔喜達行在所**」——此诗在注家名下的第四面题（题外有题）；注「**從英華諸本無上六字**」（题变注：注家自记题面异本）、**朱注編年**「**按舊注公自京竄至鳯翔在{{YL|至德二年}}夏四月**」——**有编年注首入册**（与 V083 无编年注可采恰成对照）：然注面编年是一家之言，**仍不铸 time.span**（零铸造不变量），只登不铸；朱注路线「**公自金光門出西歸鳯翔不應走華隂道**」与岐陽地理「**岐陽即鳯翔在長安之西**」——金光門在史面两枚（WORLD）、注面一枚（PERSON），**三面各登各账不连线**。仇注卷四「**使人奉璧間道而馳歸**」（藺相如事典注間道）挂他诗条目名下——**注面条目他诗只登不挪**（V081 判例同型），不为本诗背书。两史甫传诸段本迁移**零入引**（PERSON 层纯注面第一枚——与 V082/V083 两史入引成对照）。KNOWN 零如实记录第四十例（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-210-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文 ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-210-scene' AS claim_id, 'source-ws-t300-210' AS source_id, '选本页 <poem> 拆行八行无标点存原样（猶/侍面——与存储/卷面差恰第 3/5 行断言；全页零{{另}}/{{*}}+无壳断言；此页 V084 第一次立源——恰新建一枚）' AS locator, '此道昔歸順
西郊胡正繁
至今猶破膽
應有未招魂……近侍歸京邑
移官豈至尊
無才日衰老
駐馬望千門' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-210-scene' AS claim_id, 'source-quantangshi-225' AS source_id, '卷225 自锚（校记（一作間）嵌锚恰一）+<poem> 两物理行存原样（殘/得面——=存储拼合逐字断言·V018 KNOWN 零重开；一作校记 33 锚/118 卷制度档扫）' AS locator, '==[[至德二載甫自京金光門出問（一作間）道歸鳳翔乾元初從左拾遺移華州掾與親故別因出此門有悲往事]]==……此道昔歸順，西郊胡正繁。至今殘破膽，應有未招魂。……近得歸京邑，移官豈至尊。無才日衰老，駐馬望千門。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-210-city' AS claim_id, 'source-ws-t300-210' AS source_id, '题栏空格折叠「間道」面（校记异字径入题不标）；notes 仅三百首无评级（27 闭域含本页）；类目繁简混排 pipe 键单品（23/恰一——整理者动作不升格 V048）' AS locator, '| title    = 至德二載甫自京金光門出 間道歸鳳翔 乾元初從左拾遺移華州掾 與親故別 因出此門 有悲往事……| notes    = {{唐詩三百首}}……[[Category:杜甫]]
[[Category:唐诗]]
[[Category:唐詩三百首|杜甫]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-210-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑两枚各恰一（至德元年窗口改鳳翔郡·太和九年窗口入金光門——同字异时只登不连；金光門恰二两卷·V015 段不引；净句通鑑恰零；对照判决非史实因果）' AS locator, '敕改扶風為鳳翔郡。……全操等乘驛疾驅入金光門' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-210-person' AS claim_id, 'source-dushi-xiangzhu-05' AS source_id, '仇注卷五本诗条五针（题面第四面+英華六字题变+朱注編年有编年注首入册仍不铸+朱注路线+岐陽地理——鳯体照登不裁；注源复用零新建）' AS locator, '{{SK anchor|自京竄至鳯翔喜達行在所}}……從英華諸本無上六字……按舊注公自京竄至鳯翔在{{YL|至德二年}}夏四月……公自金光門出西歸鳯翔不應走華隂道……岐陽即鳯翔在長安之西' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-210-person' AS claim_id, 'source-dushi-xiangzhu' AS source_id, '仇注卷四藺相如間道事典（他诗条目名下只登不挪——V081 判例同型；不为本诗背书；注源复用）' AS locator, '使人奉璧間道而馳歸' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（五律八句 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-210-scene' AS background_id, 'text-work-t300-210-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-210-scene' AS background_id, 'text-work-t300-210-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-210-city' AS background_id, 'text-work-t300-210-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-210-city' AS background_id, 'text-work-t300-210-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-210-world' AS background_id, 'text-work-t300-210-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-210-world' AS background_id, 'text-work-t300-210-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-210-person' AS background_id, 'text-work-t300-210-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-210-person' AS background_id, 'text-work-t300-210-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 84, 'Du Fu''s "In the Second Year of Zhide, Leaving the Capital through the Golden Gate by the By-Road to Fengxiang..." (work-t300-210) background layers (stage-D poem 65; five-character regulated verse, eight lines, 2/2/2/2): dating verdict fifty-nine, still zero minting -- the commentary for once HAS a dating note (first registered here: Zhu note, Zhide 2, summer 4th month), yet a single commentator''s year is not cast into time.span. NEW SOURCE, exactly one: source-ws-t300-210 -- V018 established this poem through the volume face (vol-raw), so the anthology page had never had a source row; paired with V083''s zero-new into two regimes (audit asserts exactly one INSERT, exactly one rollback deletion). OUT-OF-LEDGER TWO CHARACTERS, first of its kind: stored face (= selection-json) and volume vol225 are verbatim identical (generator-asserted joins) and read 至今殘破膽 / 近得歸京邑; the anthology page, in its eight-line punct-free regime (closed set 42, pairing with V083''s couplet-joined page), alone reads 至今猶破膽 / 近侍歸京邑 -- a two-character divergence registered NOWHERE in V018 (asserted zero across the whole V018 file), completing the three regimes with V081''s out-of-ledger single character and V082''s in-ledger single character. Registered, never adjudicated. FOUR TITLE FACES, first instance: selection-json reads 問道 (this title face has zero face anywhere in the snapshot -- asserted); the volume anchor embeds the collation note 問（一作間） (institution: 33 such anchors, 8 in vol227, filed); the ws page name and title bar take the variant 間道 outright without marking (single-underscore space-folding regime, closed set 6); Qichun''s commentary entry is titled 自京竄至鳯翔喜達行在所 -- the fourth face, the commentary''s own title for the same poem. V018''s registered anchor for this poem is actually the neighbor''s anchor (closed domain [V018], un-reopened, cross-checked only); the self-anchor enters unique. WORLD, SAME GATE TWO ERAS, first form: the rename of Fengxiang commandery (Zhide 1 window -- the road to the emperor''s travelling court the poem names) and Cui Gan-era horsemen riding hard into the Golden Gate (Taihe 9 window -- the same gate eighty years after Du Fu): same characters, different centuries, registered unconnected; Tongjian 金光門 exactly twice in two files, the V015-registered Huang Chao-era exit sentence closed and unquoted. PERSON: the commentary entry for this very poem enters first -- entry anchor, the Yunhua six-character title variant note, the dating note, Zhu''s route note (the commentary face of the Golden Gate: poem/history/commentary three faces, three ledgers, never merged) and Qiyang geography; the Sima Xiangru by-road allusion sits under ANOTHER poem''s entry (registered, not borrowed, V081 precedent); the two dynastic histories enter zero times this migration -- first PERSON layer built purely on commentary. KNOWN zero honestly recorded (thirty-ninth instance); body use-ceiling thirty-second instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 84);
COMMIT;
