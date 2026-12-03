-- V111：《新年作》(work-t300-097·劉長卿) 四层背景（阶段 D 第 92 首·存储择枝·底本回环第二例·卷首全传）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V110 已执行
--       （work-t300-097 与其 text-work-t300-097-ws 八行（version_code=ws-raw——V018 立此诗走**页面路**：
--       页源 source-ws-t300-097 已 V018 立（复用）；
--       claim-t300-097-text 之 KNOWN 句读式「鄉心新歲切，……從今又幾年。」在册零重开不碰——
--       本迁移引页面原面（带两读框）不引句读式；
--       source-zizhi-tongjian-events（V015 立——复用開元元年籍貫注面）；
--       person-tang-liu-changqing（V018 立——PENDING 照登零重开）；
--       **本迁移补立一枚 source-quantangshi-147（第十七例——V109 卷115 同型：维基文库卷页骨架）**；
--       判例在册句（V018 诸句读式、V093/V097 校记诸面、V101–V110 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v111.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/新年作__劉長卿_.txt（<poem> 八行带框面+↑卷147 锚面——两面对入引）
--   +全唐詩 vol147（卷首全传面+题锚/收录锚对——回环另一头+体骨架 143/146+本体五针全零断言）
--   +通鑑 tj-210（開元元年 籍貫注夹行力士潘州面——window 開元断言）
--   +选本 json（第 97 首）+V018 存储面重建（剥框取第一枝拆半==存储八行）
--   +fetch.log（vol147 在册恰一行——链在凭证；与 V110 卷131 FAILED 态成对照）
--   +负证（劉長卿 qts53/tj0/hist0/ws11·新年作 ws2/qts6/tj0/hist0·長沙傅恰一在页·潘州 1/1/1/0·
--   力士潘州人也恰一·五言長城/老兵/吳仲孺 各恰一/tj0/hist0/ws0·天畔 ws1/tj0/hist0）
--   +既有迁移引文域逐句查重——在册零重开、复用源在册前提、bg id 未立前提全部生成时断言。
--   **系年第八十六次判决**：本诗零窗口立年——卷首传有贬历，诗不借——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（SCENE 带框八行面；CITY ↑锚面+卷147 锚对；
--   WORLD 籍貫注面；PERSON 卷首全传面）+ 4 background_line（八行律诗 **2/2/2/2**：scene→1,2
--   city→3,4 world→5,6 person→7,8，绑 text-work-t300-097-ws 的 8 行）+ **一枚新建 source**
--   （source-quantangshi-147——第十七例）+ 不碰 poetry_text_line。
-- 不做：**不裁决是/似**（照登 V018 择枝）；**不给诗铸 time.span、不写 event.name、不挂
--   written_during、零 poetry_relation 行**——见下；**不把卷首传升格为正史**（两唐书零名是快照域
--   事实，全传是集部事实，各归各账）；**不重开 V018 句读式**。
--
-- 诚实边界（这首的边界是「诗在两个读法之间，传记在正史外面，地名在两部书里各活各的」）：
--   * **择枝不裁决**：是/似两读——V018 取了第一枝，本迁移照登其选择；不判哪个对；
--   * **回环不猜因**：骨架卷是文库的收录方式——不猜为什么不放正文，只登账；
--   * **零名有域**：hist 零名只在快照域成立——不据快照断言全史无传；
--   * **异域不挪**：潘州在四域各一枚各一事——不把宦官籍贯挪成诗的背景，也不把贬历挪进通鑑；
--   * KNOWN 零如实记录（第六十七例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V110
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 110，不含 111
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-097-%';             -- 空
--   SELECT id FROM poetry_source WHERE id='source-quantangshi-147';     -- 空（本迁移补立）
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-097',
--     'source-zizhi-tongjian-events');                                  -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-097-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-097-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-097';                                  -- 8（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-097-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-097-%';  -- 5
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-097'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-097';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-097-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V111_rollback.sql（按 id 全枚举删除；**恰删一枚 source（source-quantangshi-147——
--   本迁移补立）**；ws-t300-097/tongjian-events 系 V018/V015 所立——绝不删；
--   work-t300-097 本体及其 text_line 是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：一枚新建（source-quantangshi-147——第十七例；余皆复用） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-quantangshi-147' AS id, '全唐詩·卷147（維基文庫卷页——快照内为 transclusion 骨架）' AS title, NULL AS author, '全唐詩卷一百四十七（维基文库卷页；快照 vol147.txt 5624 chars——143 个==[[标题锚+146 个{{: 收录锚，诗文本体零枚——正文各在独立页上；卷首存劉長卿全传与名望语）' AS edition, 'https://zh.wikisource.org/wiki/全唐詩/卷147' AS url, '御定全唐詩为公有领域古籍；维基文库卷页为整理层（骨架+卷首小传），录入本本身可能需据扫描版校对，核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'POETRY_COLLECTION_VOL' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-097-scene' AS id, 'BACKGROUND' AS entity_type, '097-scene' AS slug, '眼前：这一句页上留了两个读法' AS title, '四层处境背景（阶段 D 第 92 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**存储取校记第一枝（判例）**：页第 7 句「已{{另|是|似}}長沙傅」两读框恰一枚——剥框取第一枝拆半==存储八行逐字全同断言（照登选择不裁决是/似——校记谱系续枚 V093/V097/此）；長沙傅全库恰一只在此页断言；**底本回环第二例（V109 首例）**：页 ↑卷147 锚入引+fetch 在册恰一行（链在且卷在——与 V110 FAILED 态相反）+卷147 骨架 143/146 锚+诗本体五针全零断言——{{:指回选本页：链两头同一张纸；**补立单源 source-quantangshi-147（第十七例——V109 同型）**——回滚恰删一枚；**潘州同词异域**：通鑑潘州恰一枚在開元元年籍貫注夹行（力士，潘州人也——window 開元·只立该段纪年）对卷首传貶潘州——贬官待罪处即宦官出生处，坐标对照不坐实（潘州 1/1/1/0；天畔 ws1/tj0/hist0 诗语零史面）；系年第八十六次判决·卷首传有贬历而诗不系年·零铸造不变量；**两唐书零名·卷首有全传（判例）**：劉長卿 qts恰53/tj0/hist快照0/ws11 断言（snapshot 域诚实边界）——全传在御定卷147 卷首入引（字文房…誣奏貶潘州…終隨州刺史）+名望面（五言長城/老兵各恰一）——V109 传面在集部升全格；署名 PENDING 照登；正文第二引第五十九例零重开；KNOWN 零如实记录第六十七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-097-city' AS id, 'BACKGROUND' AS entity_type, '097-city' AS slug, '这条链：往上指到底本是同一张纸' AS title, '四层处境背景（阶段 D 第 92 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**存储取校记第一枝（判例）**：页第 7 句「已{{另|是|似}}長沙傅」两读框恰一枚——剥框取第一枝拆半==存储八行逐字全同断言（照登选择不裁决是/似——校记谱系续枚 V093/V097/此）；長沙傅全库恰一只在此页断言；**底本回环第二例（V109 首例）**：页 ↑卷147 锚入引+fetch 在册恰一行（链在且卷在——与 V110 FAILED 态相反）+卷147 骨架 143/146 锚+诗本体五针全零断言——{{:指回选本页：链两头同一张纸；**补立单源 source-quantangshi-147（第十七例——V109 同型）**——回滚恰删一枚；**潘州同词异域**：通鑑潘州恰一枚在開元元年籍貫注夹行（力士，潘州人也——window 開元·只立该段纪年）对卷首传貶潘州——贬官待罪处即宦官出生处，坐标对照不坐实（潘州 1/1/1/0；天畔 ws1/tj0/hist0 诗语零史面）；系年第八十六次判决·卷首传有贬历而诗不系年·零铸造不变量；**两唐书零名·卷首有全传（判例）**：劉長卿 qts恰53/tj0/hist快照0/ws11 断言（snapshot 域诚实边界）——全传在御定卷147 卷首入引（字文房…誣奏貶潘州…終隨州刺史）+名望面（五言長城/老兵各恰一）——V109 传面在集部升全格；署名 PENDING 照登；正文第二引第五十九例零重开；KNOWN 零如实记录第六十七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-097-world' AS id, 'BACKGROUND' AS entity_type, '097-world' AS slug, '这个天下：同一个地名两种命' AS title, '四层处境背景（阶段 D 第 92 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**存储取校记第一枝（判例）**：页第 7 句「已{{另|是|似}}長沙傅」两读框恰一枚——剥框取第一枝拆半==存储八行逐字全同断言（照登选择不裁决是/似——校记谱系续枚 V093/V097/此）；長沙傅全库恰一只在此页断言；**底本回环第二例（V109 首例）**：页 ↑卷147 锚入引+fetch 在册恰一行（链在且卷在——与 V110 FAILED 态相反）+卷147 骨架 143/146 锚+诗本体五针全零断言——{{:指回选本页：链两头同一张纸；**补立单源 source-quantangshi-147（第十七例——V109 同型）**——回滚恰删一枚；**潘州同词异域**：通鑑潘州恰一枚在開元元年籍貫注夹行（力士，潘州人也——window 開元·只立该段纪年）对卷首传貶潘州——贬官待罪处即宦官出生处，坐标对照不坐实（潘州 1/1/1/0；天畔 ws1/tj0/hist0 诗语零史面）；系年第八十六次判决·卷首传有贬历而诗不系年·零铸造不变量；**两唐书零名·卷首有全传（判例）**：劉長卿 qts恰53/tj0/hist快照0/ws11 断言（snapshot 域诚实边界）——全传在御定卷147 卷首入引（字文房…誣奏貶潘州…終隨州刺史）+名望面（五言長城/老兵各恰一）——V109 传面在集部升全格；署名 PENDING 照登；正文第二引第五十九例零重开；KNOWN 零如实记录第六十七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-097-person' AS id, 'BACKGROUND' AS entity_type, '097-person' AS slug, '这个人：史书没有他，卷首有他' AS title, '四层处境背景（阶段 D 第 92 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**存储取校记第一枝（判例）**：页第 7 句「已{{另|是|似}}長沙傅」两读框恰一枚——剥框取第一枝拆半==存储八行逐字全同断言（照登选择不裁决是/似——校记谱系续枚 V093/V097/此）；長沙傅全库恰一只在此页断言；**底本回环第二例（V109 首例）**：页 ↑卷147 锚入引+fetch 在册恰一行（链在且卷在——与 V110 FAILED 态相反）+卷147 骨架 143/146 锚+诗本体五针全零断言——{{:指回选本页：链两头同一张纸；**补立单源 source-quantangshi-147（第十七例——V109 同型）**——回滚恰删一枚；**潘州同词异域**：通鑑潘州恰一枚在開元元年籍貫注夹行（力士，潘州人也——window 開元·只立该段纪年）对卷首传貶潘州——贬官待罪处即宦官出生处，坐标对照不坐实（潘州 1/1/1/0；天畔 ws1/tj0/hist0 诗语零史面）；系年第八十六次判决·卷首传有贬历而诗不系年·零铸造不变量；**两唐书零名·卷首有全传（判例）**：劉長卿 qts恰53/tj0/hist快照0/ws11 断言（snapshot 域诚实边界）——全传在御定卷147 卷首入引（字文房…誣奏貶潘州…終隨州刺史）+名望面（五言長城/老兵各恰一）——V109 传面在集部升全格；署名 PENDING 照登；正文第二引第五十九例零重开；KNOWN 零如实记录第六十七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-097-scene' AS id, 'bg-097-scene' AS subject_id, 'context' AS property_key, '存储择枝判例：页第 7 句两读框恰一枚断言+剥框取第一枝拆半==存储八行逐字全同断言（照登选择不裁决）；長沙傅全库恰一只在此页断言；V018 句读式在册零重开——正文第二引第五十九例；八行律诗 2/2/2/2' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-097-city' AS id, 'bg-097-city' AS subject_id, 'context' AS property_key, '底本回环第二例：页 ↑卷147 锚恰一入引+fetch 在册恰一行（与 V110 FAILED 态相反）+卷147 骨架 143/146 锚+本体五针全零断言（{{:指回选本页——链两头同一张纸）；补立单源 source-quantangshi-147（第十七例——V109 同型）——回滚恰删一枚其余零删除' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-097-world' AS id, 'bg-097-world' AS subject_id, 'context' AS property_key, '潘州同词异域坐标判例：通鑑潘州恰一枚在開元元年籍貫注夹行入引（window 開元·只立该段纪年）——贬官待罪处即宦官出生处，坐标对照不坐实断言；潘州 qts1/tj1/hist1/ws0 各一各事断言；天畔 ws1/tj0/hist0 诗语零史面断言；系年第八十六次判决·卷首传有贬历而诗不系年·零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-097-person' AS id, 'bg-097-person' AS subject_id, 'context' AS property_key, '两唐书零名判例：劉長卿 qts恰53/tj0/hist快照0/ws11 断言（snapshot 域诚实边界）；集部卷首全传入引断言（字文房…吳仲孺誣奏貶潘州…終隨州刺史——V109 传面升全格）；名望面入引（權德輿五言長城/皇甫湜老兵——各恰一/tj0/hist0/ws0）；署名 PENDING 照登零重开；KNOWN 零如实记录第六十七例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-097-scene' AS subject_id, 'context' AS property_key, 'claim-bg-097-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-097-city' AS subject_id, 'context' AS property_key, 'claim-bg-097-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-097-world' AS subject_id, 'context' AS property_key, 'claim-bg-097-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-097-person' AS subject_id, 'context' AS property_key, 'claim-bg-097-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-097-scene' AS id, 'work-t300-097' AS work_id, 'SCENE' AS layer, '**存储取校记第一枝（判例）**：页面第 7 句「已{{另|是|似}}長沙傅」页上带两读（本页校记框恰一枚断言）；V018 存储面「已是長沙傅」——**剥框取第一枝后拆半==存储八行逐字节全同**断言（存储面账在生成段重建——数据库的选择可见；照登选择，不裁决是/似——校记谱系续枚：V093 单枚最小形态/V097 两枚异形/此存储择枝）；「長沙傅」全库**恰一**只在此页断言（qts/tj/hist 全零——用典活在诗页上）；V018 句读式在册零重开不碰——**正文第二引第五十九例**。八行律诗形制 **2/2/2/2**——新年作于天畔，「切」字在第一句' AS body_text, 'PRIMARY' AS audience, 'claim-bg-097-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-097-city' AS id, 'work-t300-097' AS work_id, 'CITY' AS layer, '**底本回环第二例（V109 首例）**：页注自书 ↑[[全唐詩/卷147#新年作|全唐詩·卷147]] 恰一入引断言；fetch 卷147 在册恰一行（vol147.txt 5624 chars——与 V110 卷131 FAILED 态相反：链在且卷在）；但卷147 是 transclusion 骨架——==[[×143+{{:×146 断言+诗本体五针全零断言：{{:新年作 (劉長卿)}} 指回的就是选本页指上去的那张纸——**链两头同一张纸**（断链谱系的反面：V109 首例此第二例）；**补立单源 source-quantangshi-147（第十七例——V109 卷115 同型）**：回滚恰删这一枚，其余复用源零删除断言' AS body_text, 'JUNIOR' AS audience, 'claim-bg-097-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-097-world' AS id, 'work-t300-097' AS work_id, 'WORLD' AS layer, '**潘州同词异域（坐标判例）**：诗的贬所账不在诗里在卷首传（貶潘州南邑尉——PERSON 层入引）；通鑑里潘州恰一枚且只在開元元年誅竇懷貞谋 lists 的**籍貫注夹行**：「皎，謨之曾孫；令問，靖弟客師之孫；守一，仁皎之子；力士，潘州人也」入引断言（window 開元断言·恰一断言·只立该段纪年）——同一地名两世界：贬官在那儿待罪，宦官在那儿出生；**坐标对照不坐实**：高力士的籍贯不是诗的注脚。词账：潘州 qts1（卷首传）/tj1（籍注）/hist1/ws0 断言（四域各一各事——同词异域不挪不并）；「天畔」ws1/tj0/hist0 断言——天畔是诗语，史部没有这个词。系年第八十六次判决：本诗零窗口立年——卷首传有贬历而诗不系年——**零铸造不变量**' AS body_text, 'SENIOR' AS audience, 'claim-bg-097-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-097-person' AS id, 'work-t300-097' AS work_id, 'PERSON' AS layer, '**两唐书零名·卷首有全传（判例）**：「劉長卿」词账 qts恰53/tj全零/**hist 快照零名**/ws恰11 断言——两唐书（快照域）里没有这个人一个字（诚实边界：卷只抓了这些，零面不证全史无传）；他的全传活在御定全唐詩卷147 **卷首**：「劉長卿，字文房，河間人。開元二十一年進士……鄂岳觀察使吳仲孺誣奏，貶潘州南邑尉……終隨州刺史」入引断言——集部卷首存全传（V109 传面在集部升全格）；名望面同段：「權德輿{{另|嘗|常}}謂爲五言長城」+皇甫湜「詩未有劉長卿一句，已呼宋玉爲老兵」入引断言——五言長城/老兵各恰一/tj0/hist0/ws0 断言（批评也活在卷首上）。署名 person-tang-liu-changqing V018 已立 PENDING 照登零重开断言。KNOWN 零如实记录第六十七例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-097-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 带框八行面；CITY ↑锚面+卷147 锚对；WORLD 籍貫注面；PERSON 卷首全传面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-097-scene' AS claim_id, 'source-ws-t300-097' AS source_id, '选本页 <poem> 八行标点面（第 7 句带两读框「已{{另|是|似}}長沙傅」——择枝判例硬卡；剥框拆半==存储八行断言在生成段；長沙傅全库恰一断言在生成段；页源 V018 已立——复用零新建）' AS locator, '<poem>
鄉心新歲切，天畔獨潸然。
老至居人下，春歸在客先。
嶺猨同旦暮，江柳共風煙。
已{{另|是|似}}長沙傅，從今又幾年。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-097-city' AS claim_id, 'source-ws-t300-097' AS source_id, '页注 ↑底本锚面（↑[[全唐詩/卷147#新年作|全唐詩·卷147]]——链在且卷在自证恰一；fetch 在册恰一行与骨架本体零枚账在生成段）' AS locator, '↑ [[全唐詩/卷147#新年作|全唐詩·卷147]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-097-city' AS claim_id, 'source-quantangshi-147' AS source_id, '卷147 题锚+收录锚对（==[[新年作 (劉長卿)|新年作]]==+{{:新年作 (劉長卿)}}——回环另一头恰一；骨架 143/146 断言在生成段；本源本迁移补立（第十七例））' AS locator, '==[[新年作 (劉長卿)|新年作]]==
{{:新年作 (劉長卿)}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-097-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑開元元年 誅竇謀 lists 籍貫注夹行（「皎，謨之曾孫……力士，潘州人也」——潘州恰一枚在宦官籍；window 開元断言·只立该段纪年；与诗的贬所只作坐标对照不坐实断言；本源 V015 已立——复用零新建）' AS locator, '皎，謨之曾孫；令問，靖弟客師之孫；守一，仁皎之子；力士，潘州人也。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-097-person' AS claim_id, 'source-quantangshi-147' AS source_id, '卷147 卷首全传面（字文房·河間人·開元二十一年進士·吳仲孺誣奏貶潘州南邑尉·終隨州刺史+權德輿五言長城+皇甫湜老兵对句——全传+名望两面同段合引；两唐书快照零名词账在生成段——集部存传不升格为正史；本源本迁移补立）' AS locator, '劉長卿，字文房，河間人。開元二十一年進士，至德中，爲監察御史，以檢校祠部員外郎爲轉運使判官，知淮南鄂岳轉運留後。鄂岳觀察使吳仲孺誣奏，貶潘州南邑尉，會有爲之辯者，除睦州司馬，終隨州刺史。以詩馳聲上元、寶應間，權德輿{{另|嘗|常}}謂爲五言長城。皇甫湜亦云：「詩未有劉長卿一句，已呼宋玉爲老兵。」其見重如此。集十卷，內詩九卷，今編詩五卷。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（八行律诗 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-097-scene' AS background_id, 'text-work-t300-097-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-097-scene' AS background_id, 'text-work-t300-097-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-097-city' AS background_id, 'text-work-t300-097-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-097-city' AS background_id, 'text-work-t300-097-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-097-world' AS background_id, 'text-work-t300-097-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-097-world' AS background_id, 'text-work-t300-097-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-097-person' AS background_id, 'text-work-t300-097-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-097-person' AS background_id, 'text-work-t300-097-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 111, 'The "New Year" (work-t300-097, Liu Changqing) background layers (stage-D poem 92; eight-line regulated verse, bgline 2/2/2/2). Dating verdict eighty-sixth: zero windows for the poem — the prefatory biography lists a demotion, the poem borrows no year — zero minting. THE ARCHIVE TOOK THE FIRST BRANCH (precedent): line 7 on the page reads 已{{另|是|似}}長沙傅 — two readings, one frame (exactly one frame on this page, asserted); V018 stored 已是長沙傅, and stripping the frame and splitting gives byte-identical storage for all eight lines — the database''s choice is visible on the record; registered, not adjudicated (collation genealogy: single mark V093, two faces V097, storage-branch this). THE CIRCLE CLOSES AGAIN (second after V109): the page points up to juan-147, and unlike juan-131 in V110 this volume is in the snapshot (exactly one fetch line, 5624 chars) — yet it is a transclusion skeleton (143 title anchors + 146 inclusion anchors asserted, zero poem-body tokens asserted): {{:新年作 (劉長卿)}} points back at the very page that points up to it. Both ends of the chain are the same paper. One new source enthroned (seventeenth single-source instance; rollback deletes exactly this one). PAN-ZHOU, SAME WORD, OTHER WORLDS: the tongjian holds exactly one Pan-zhou, in a 開元 1 genealogy aside among the plotters against the princess — Gao Lishi is a man of Pan-zhou (window, only that segment dated); the biography in the anthology-preface says the poet was demoted to a pan-zhou lie尉 — demoted officer waits there, palace eunuch born there; coordinates side by side, never glued; ledgers 潘州 1/1/1/0, 天畔 ws1/tj0/hist0 (the poem-word has no history face). NO ENTRY IN THE TWO TANG HISTORY SNAPSHOTS, A FULL BIOGRAPHY AT THE HEAD OF THE VOL(U)ME (precedent): 劉長卿 53/0/0/11 machine-asserted (honest boundary: snapshot domain only); the full biography lives in the quantangshi volume-head (courtesy name Wenfang, a man of Hejian, jinshi 733, slandered by Wu Zhongru, demoted, died Sui-zhou prefect) with Quan Deyu''s "wall of five-character lines" and Huangfu Shi''s "before one line of Liu Changqing is in hand, one already calls Song Yu an old soldier" — criticism too lives at the volume head (V109''s collected-works biography face, upgraded to full). Person node PENDING since V018. Body use-ceiling fifty-ninth. KNOWN zero honestly recorded (sixty-seventh instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 111);
COMMIT;
