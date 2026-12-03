-- V104：李商隱《常娥》(work-t300-028) 四层背景（阶段 D 第 85 首·校记不入卷路判例·或言面判例）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V103 已执行
--       （work-t300-028 与其 text-work-t300-028-ws 四行（version_code=ws-raw——V018 立此诗走**卷面路**：
--       底本 全唐詩/卷540 在册（fetch 恰一行断言——**不断链**）；存储四行=vol540 卷面「常娥/沈」拆半
--       **逐字节全同**断言=选本 json 两段两两相连断言（生成时硬断言）；claim-t300-028-text 之 KNOWN 句读式
--       「雲母屏風燭影深，……碧海青天夜夜心。」在册零重开不碰；source-quantangshi-540（V018 立——复用）；
--       source-zizhi-tongjian-events（V015 立——复用逸多不死藥面）；source-dushi-xiangzhu-05（V025 立——
--       复用仇注嫦娥两面）；source-xintangshu-wenyi（V016 立——复用或言面）；**source-ws-t300-028：V018 走
--       卷面路未立页源，本迁移恰补立承载页面 {{另|嫦|常}} 校记面（V101/V103 补立页源同族）——回滚恰删此一枚**；
--       person-tang-li-shangyin（V016 已全立——本传面零重开）；判例在册句（V016 李商隱传诸面、V018 028 句读式、
--       V101/V103 韋莊诸面、V102 貧女诸面、V015 本紀馬嵬段、V025 仇注面、V041 两面、V047 三面、V065 綠珠怨面、
--       V076 王之渙编者附记面、V087、V089 輪臺城頭面、V090–V103 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v104.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V016/V018 依赖面不断链）：
--   ws-poems/常娥.txt（<poem> 四行含 {{另|嫦|常}}娥 校记原面+沉读断言·title 即校记面·类目三行有类目断言·
--   {{VH1|/{{Vtext 排式 24 页闭域）+全唐詩快照卷540（常娥卷面「常娥/沈」——存储即拆半逐字节断言/本卷常娥
--   恰三面拆账）+通鑑 tj-201（總章元年「逸多自言能合不死藥，上將餌之」——window 總章断言；不死藥 tj 恰一）
--   +仇注 qss-卷04/05（嫦娥託身於月是為蟾蜍/羿請不死之藥於西王母嫦娥竊之奔月——嫦娥 hist 恰三面全在注断言）
--   +xts-卷203（「或言英國公世勣之裔孫」恰一断言——或言面）+选本 json（第 028 首）+V018 存储面重建
--   （四行=卷面拆半逐字全同=json 两段断言）+fetch.log（卷540 在册恰一行断言）+负证（嫦娥 qts/tj 零面·
--   常娥三卷闭域·姮娥 qts10/hist1·bare 嫦 ws 恰 4·不死之藥 qts 零面断言）+既有迁移引文域逐句查重——在册
--   零重开、复用源在册前提全部生成时断言。**系年第七十九次判决**：本诗零窗口立年——咏神话诗不系本朝年——
--   零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 6 组逐字引用（SCENE 卷面+页面校记面两读对；CITY 页头+页尾；
--   WORLD 通鑑逸多面+仇注神话两面；PERSON 或言面一枚）+ 4 background_line（四句绝句 **1/1/1/1**：scene→1
--   city→2 world→3 person→4，绑 text-work-t300-028-ws 的 4 行）+ **恰一枚补立 source**（source-ws-t300-028）
--   + 不碰 poetry_text_line。
-- 不做：**不新建其余 source**（540/tongjian/仇注/新唐書四源复用）；**不给诗铸 time.span、不写 event.name、
--   不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「存储跟底本、校记在页面上、神话在注里、世系带或言」）：
--   * **存储跟卷面是 V018 的路之账**，不是我们裁决常娥/嫦娥、沈/沉优劣——两读面俱入引照登；
--   * **取首读取决于路不取决于标**：V102 页面路取了标注首读，V104 卷面路连标都不看——两条路的账不同，
--     不存在统一的「校记处理规则」，只有「走哪条路读哪张面」；
--   * **神话面在注不在集**：嫦娥三面全在杜甫注——「这首诗写嫦娥」的话由注家面支撑，诗集正文里「嫦娥」二字
--     零面是同一账的另一半；
--   * **或言照登不升格**：xts 自己写「或言」，我们连「或言」引——世系真伪不是本迁移的判决对象；
--   * **通鑑逸多面不坐实诗的悔**：求药是世间事的坐标，不是「嫦娥悔」的史证；
--   * KNOWN 零如实记录（第六十例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V103
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 103，不含 104
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-028-%';             -- 空
--   SELECT id FROM poetry_source WHERE id='source-ws-t300-028';         -- 空（本迁移补立一枚）
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-540','source-zizhi-tongjian-events',
--     'source-dushi-xiangzhu-05','source-xintangshu-wenyi');            -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-028-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-028-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-028';                                  -- 4（1/1/1/1 绑四行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-028-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-028-%';  -- 6
--   SELECT COUNT(*) FROM poetry_source WHERE id='source-ws-t300-028';   -- 恰 1（本迁移补立）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-028'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-028';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-028-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V104_rollback.sql（按 id 全枚举删除；**恰删 source-ws-t300-028 一枚**——本迁移补立唯一
--   新建；540/tongjian-events/仇注05/新唐書诸源系 V018/V015/V025/V016 所立——绝不删；
--   work-t300-028 本体与其 text_line 4 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：恰一枚补立（页面路补立承载 {{另|嫦|常}} 校记面——V101/V103 同族） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-ws-t300-028' AS id, '唐詩三百首·常娥（維基文库选本页——标题即有标校记 {{另|嫦|常}}娥）' AS title, NULL AS author, '唐詩三百首（维基文库选本页）' AS edition, 'https://zh.wikisource.org/wiki/唐詩三百首/常娥' AS url, '维基文库《唐詩三百首》选本页，公有领域。本行由 emit_v104.py 对 /tmp/src-dl 快照逐字定位。V018 立本诗走卷面路（底本 全唐詩/卷540），未立页源——本迁移补立承载**页面有标校记面**：title 与 <poem> 皆作 {{另|嫦|常}}娥（ws 全快照恰一页），页面读「沉」而存储/卷面作「沈」。存储正文不依赖本源（存储=卷面逐字节断言——校记不入卷路判例）。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-028-scene' AS id, 'BACKGROUND' AS entity_type, '028-scene' AS slug, '眼前：校记在页面上，存储跟的是底本' AS title, '四层处境背景（阶段 D 第 85 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**校记不入卷路（判例第一枚·校记谱系第四新制）**：本页 {{另|嫦|常}} 校记 ws 恰一页断言，而存储四行=vol540「常娥/沈」卷面拆半逐字节全同断言+json 两段断言——V018 卷面路连校记面都不读（与 V102 页面路取标注首读恰成对仗：取首读取决于路不取决于标）——两读面俱入引不裁决；**名字词账**：「嫦娥」qts全零而 hist 恰三面全在杜甫注断言·「常娥」qts5 三卷闭域（本卷恰三面拆账）·「姮娥」qts10/hist1·bare 嫦 ws 恰 4 全在标记里断言；页面 {{VH1| 24 页闭域+有类目断言（21/34 页闭域——与 V102 无类目恰对不升格 V048）；**偷靈藥两面坐标**：通鑑總章元年逸多不死藥恰一（window 總章·只立该段纪年）+仇注引靈憲託身/奔月面（神话面载体是注家）——只对照不坐实诗的悔断言；**有传而无通鑑**（与 V101 韋莊对偶第三对）：两传俱在·V016 本传全立零重开·tj0 断言；**或言面判例**：xts「或言英國公世勣之裔孫」恰一——史家自书 hedge 连 hedge 照登不升格；**系年第七十九次判决**（咏神话诗不系本朝年·零铸造不变量）；正文第二引第五十二例零重开；**恰一枚补立页源**（source-ws-t300-028——回滚恰删此一枚·540/tongjian/仇注/新唐書四复用源零删除断言·fetch 卷540 在册恰一行不断链）；KNOWN 零如实记录第六十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-028-city' AS id, 'BACKGROUND' AS entity_type, '028-city' AS slug, '这座城：这首诗的名字有三本账' AS title, '四层处境背景（阶段 D 第 85 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**校记不入卷路（判例第一枚·校记谱系第四新制）**：本页 {{另|嫦|常}} 校记 ws 恰一页断言，而存储四行=vol540「常娥/沈」卷面拆半逐字节全同断言+json 两段断言——V018 卷面路连校记面都不读（与 V102 页面路取标注首读恰成对仗：取首读取决于路不取决于标）——两读面俱入引不裁决；**名字词账**：「嫦娥」qts全零而 hist 恰三面全在杜甫注断言·「常娥」qts5 三卷闭域（本卷恰三面拆账）·「姮娥」qts10/hist1·bare 嫦 ws 恰 4 全在标记里断言；页面 {{VH1| 24 页闭域+有类目断言（21/34 页闭域——与 V102 无类目恰对不升格 V048）；**偷靈藥两面坐标**：通鑑總章元年逸多不死藥恰一（window 總章·只立该段纪年）+仇注引靈憲託身/奔月面（神话面载体是注家）——只对照不坐实诗的悔断言；**有传而无通鑑**（与 V101 韋莊对偶第三对）：两传俱在·V016 本传全立零重开·tj0 断言；**或言面判例**：xts「或言英國公世勣之裔孫」恰一——史家自书 hedge 连 hedge 照登不升格；**系年第七十九次判决**（咏神话诗不系本朝年·零铸造不变量）；正文第二引第五十二例零重开；**恰一枚补立页源**（source-ws-t300-028——回滚恰删此一枚·540/tongjian/仇注/新唐書四复用源零删除断言·fetch 卷540 在册恰一行不断链）；KNOWN 零如实记录第六十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-028-world' AS id, 'BACKGROUND' AS entity_type, '028-world' AS slug, '这个天下：求不死药的人和注灵宪的人' AS title, '四层处境背景（阶段 D 第 85 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**校记不入卷路（判例第一枚·校记谱系第四新制）**：本页 {{另|嫦|常}} 校记 ws 恰一页断言，而存储四行=vol540「常娥/沈」卷面拆半逐字节全同断言+json 两段断言——V018 卷面路连校记面都不读（与 V102 页面路取标注首读恰成对仗：取首读取决于路不取决于标）——两读面俱入引不裁决；**名字词账**：「嫦娥」qts全零而 hist 恰三面全在杜甫注断言·「常娥」qts5 三卷闭域（本卷恰三面拆账）·「姮娥」qts10/hist1·bare 嫦 ws 恰 4 全在标记里断言；页面 {{VH1| 24 页闭域+有类目断言（21/34 页闭域——与 V102 无类目恰对不升格 V048）；**偷靈藥两面坐标**：通鑑總章元年逸多不死藥恰一（window 總章·只立该段纪年）+仇注引靈憲託身/奔月面（神话面载体是注家）——只对照不坐实诗的悔断言；**有传而无通鑑**（与 V101 韋莊对偶第三对）：两传俱在·V016 本传全立零重开·tj0 断言；**或言面判例**：xts「或言英國公世勣之裔孫」恰一——史家自书 hedge 连 hedge 照登不升格；**系年第七十九次判决**（咏神话诗不系本朝年·零铸造不变量）；正文第二引第五十二例零重开；**恰一枚补立页源**（source-ws-t300-028——回滚恰删此一枚·540/tongjian/仇注/新唐書四复用源零删除断言·fetch 卷540 在册恰一行不断链）；KNOWN 零如实记录第六十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-028-person' AS id, 'BACKGROUND' AS entity_type, '028-person' AS slug, '这个人：两本史书有他，通鉴没有他' AS title, '四层处境背景（阶段 D 第 85 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**校记不入卷路（判例第一枚·校记谱系第四新制）**：本页 {{另|嫦|常}} 校记 ws 恰一页断言，而存储四行=vol540「常娥/沈」卷面拆半逐字节全同断言+json 两段断言——V018 卷面路连校记面都不读（与 V102 页面路取标注首读恰成对仗：取首读取决于路不取决于标）——两读面俱入引不裁决；**名字词账**：「嫦娥」qts全零而 hist 恰三面全在杜甫注断言·「常娥」qts5 三卷闭域（本卷恰三面拆账）·「姮娥」qts10/hist1·bare 嫦 ws 恰 4 全在标记里断言；页面 {{VH1| 24 页闭域+有类目断言（21/34 页闭域——与 V102 无类目恰对不升格 V048）；**偷靈藥两面坐标**：通鑑總章元年逸多不死藥恰一（window 總章·只立该段纪年）+仇注引靈憲託身/奔月面（神话面载体是注家）——只对照不坐实诗的悔断言；**有传而无通鑑**（与 V101 韋莊对偶第三对）：两传俱在·V016 本传全立零重开·tj0 断言；**或言面判例**：xts「或言英國公世勣之裔孫」恰一——史家自书 hedge 连 hedge 照登不升格；**系年第七十九次判决**（咏神话诗不系本朝年·零铸造不变量）；正文第二引第五十二例零重开；**恰一枚补立页源**（source-ws-t300-028——回滚恰删此一枚·540/tongjian/仇注/新唐書四复用源零删除断言·fetch 卷540 在册恰一行不断链）；KNOWN 零如实记录第六十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-028-scene' AS id, 'bg-028-scene' AS subject_id, 'context' AS property_key, '校记不入卷路（判例第一枚）：页面 {{另|嫦|常}} 恰一页断言而存储四行=vol540「常娥/沈」拆半逐字节全同=json 两段断言——V018 卷面路连校记面都不读（与 V102 页面路取首读对仗：取首读取决于路不取决于标）；两读面俱入引不裁决；正文第二引第五十二例零重开（V018 句读式不重开断言）；四句 1/1/1/1' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-028-city' AS id, 'bg-028-city' AS subject_id, 'context' AS property_key, '名字词账：「嫦娥」qts 全零而 hist 恰三面全在杜甫注断言·「常娥」qts5/tj0/hist0 三卷闭域断言（本卷恰三面拆账）·「姮娥」qts10/hist1 只拆账·bare 嫦 ws 恰 4 全在标记里断言；{{VH1| 24 页闭域+类目三行有类目断言（21/34 页闭域——与 V102 无类目恰对不升格 V048）；补立页源一枚断言' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-028-world' AS id, 'bg-028-world' AS subject_id, 'context' AS property_key, '偷靈藥两面坐标：通鑑總章元年逸多「自言能合不死藥上將餌之」（tj 不死藥恰一·window 總章·只立该段纪年）+仇注引靈憲嫦娥託身面/羿請不死之藥奔月面（qss 三面闭域——神话面载体是注家非诗集）；只作坐标对照不坐实诗的悔断言；系年第七十九次判决（咏神话诗不系本朝年·零铸造不变量）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-028-person' AS id, 'bg-028-person' AS subject_id, 'context' AS property_key, '有传而无通鑑（与 V101 韋莊对偶第三对）：jts190下/xts203 两传俱在·本传面 V016 全立零重开·李商隱 tj0 断言；或言面判例：xts203「或言英國公世勣之裔孫」恰一断言——史家自书 hedge 连 hedge 照登不升格断言；KNOWN 零如实记录第六十例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-028-scene' AS subject_id, 'context' AS property_key, 'claim-bg-028-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-028-city' AS subject_id, 'context' AS property_key, 'claim-bg-028-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-028-world' AS subject_id, 'context' AS property_key, 'claim-bg-028-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-028-person' AS subject_id, 'context' AS property_key, 'claim-bg-028-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-028-scene' AS id, 'work-t300-028' AS work_id, 'SCENE' AS layer, '**校记不入卷路（判例第一枚·校记谱系第四新制）**：本页标题与诗行都带**有标校记** {{另|嫦|常}}（ws 全快照恰一页断言），而存储四行与 vol540 卷面「常娥/沈」拆半**逐字节全同**断言、与选本 json 两段两两相连断言——V018 走**卷面路**立此诗，页面的 {{另|}} 标记与「沉」读**从未被存储读到**。与 V102《貧女》恰成对仗：页面路遇有标校记取标注首读，卷面路连校记面都不看——**取不取首读取决于路，不取决于标**。页面四行无標點、卷面有標點断言；两读面（校记原面+底本标点面）俱入引不裁决断言。**正文第二引第五十二例**：V018 句读式「雲母屏風燭影深，……碧海青天夜夜心。」一引在先零重开硬断言。四句绝句形制 **1/1/1/1**' AS body_text, 'PRIMARY' AS audience, 'claim-bg-028-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-028-city' AS id, 'work-t300-028' AS work_id, 'CITY' AS layer, '**名字的词账（这首诗的名字自己有三本账）**：「嫦娥」二字在诗集快照（qts）**全零断言**——其名三面**全在杜甫注**（qss 卷04/05 恰三面闭域断言）；「常娥」qts5/tj0/hist0 断言（vol017/539/540 三卷闭域——本卷恰三面：题锚/本诗/他诗「寶婺搖珠佩」拆账）；「姮娥」qts10/hist1 断言（避讳改名链只拆账不重开）。bare「嫦」ws 全快照**恰 4**断言——全在本页 {{另|}} 标记里（标记外页面不用此字）。页面形制：{{VH1|/{{Vtext 排式 24 页闭域断言；类目三行**有**类目断言（Category:李商隱 21 页闭域+简体唐诗类目 34 页闭域——与 V102 无类目页恰对，有无皆不升格 V048）。复用+补立页源账见 rights_note 断言' AS body_text, 'JUNIOR' AS audience, 'claim-bg-028-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-028-world' AS id, 'work-t300-028' AS work_id, 'WORLD' AS layer, '**偷靈藥的两面世界坐标**：诗里「應悔偷靈藥」四字之外，快照里有两面——**通鑑面**：總章元年烏茶國婆羅門盧迦逸多「自言能合不死藥，上將餌之」（tj 全快照「不死藥」**恰一**断言·window 總章断言·只立该段纪年——史部记的是求药的世间事，不评神话）；**注面**：仇注引靈憲「嫦娥託身於月是為蟾蜍」+卷04「羿請不死之藥於西王母嫦娥竊之奔月是謂蟾蜍」（qss 恰三面闭域断言——神话面的载体是注家，诗集正文零「嫦娥」断言在 CITY）。两面只作坐标对照：诗的「悔」是诗的，不以任何一面坐实断言。系年第七十九次判决：本诗零通鑑窗口立年——咏神话诗不系本朝年——**零铸造不变量**' AS body_text, 'SENIOR' AS audience, 'claim-bg-028-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-028-person' AS id, 'work-t300-028' AS work_id, 'PERSON' AS layer, '**有传而无通鑑（与韋莊 V101 恰成对偶）**：李商隱**两传俱在**（jts-卷190下/xts-卷203——本传面 V016 已全立：字义山/开成二年进士/随郑亚岭表/大中末废罢郑州病卒/三十六体——零重开断言）而通鑑**零面**：「李商隱」tj0 断言——韋莊是有通鑑面而无传，李商隱是有传而无通鑑，谱系对偶第三对。**或言面（判例第一枚）**：xts-卷203 传首「或言英國公世勣之裔孫」恰一断言——**史家自己写的 hedge**：世系说法带「或言」，我们连「或言」一起照登，不升格成「是」断言。KNOWN 零如实记录第六十例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-028-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 两读对；CITY 页头+页尾；WORLD 通鑑+仇注三面；PERSON 或言面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-028-scene' AS claim_id, 'source-quantangshi-540' AS source_id, 'vol540 常娥卷面四行标点原面（「常娥/沈」底本读——存储即此面拆半逐字节断言在生成段；锚 vol540 内恰一；本源 V018 已立——复用零新建；V018 句读式在册零重开不碰）' AS locator, '==常娥==
<poem>
雲母屏風燭影深，長河漸落曉星沈。
常娥應悔偷靈藥，碧海青天夜夜心。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-028-scene' AS claim_id, 'source-ws-t300-028' AS source_id, '选本页 <poem> 四行面（{{另|嫦|常}}娥校记原面在面内+「沉」读——与存储「沈」恰成两读对照；校记从未被存储读到断言见生成段；页源本迁移补立承载页面校记面——见 rights_note）' AS locator, '<poem>
雲母屏風燭影深
長河漸落曉星沉
{{另|嫦|常}}娥應悔偷靈藥
碧海青天夜夜心
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-028-city' AS claim_id, 'source-ws-t300-028' AS source_id, '页头 title「{{另|嫦|常}}娥」（标题即有标校记面+author 行恰一）……页尾类目两行面（Category:李商隱 21 页闭域+简体唐诗类目 34 页闭域——有类目不升格 V048；名字词账 qts/hist/ws 闭域断言全在生成段）' AS locator, '{{header
| title    = {{另|嫦|常}}娥
| section  =
| author   = 李商隱……{{唐朝作品}}
[[Category:李商隱]]
[[Category:唐诗]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-028-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑總章元年 烏茶國婆羅門盧迦逸多面（「自言能合不死藥，上將餌之」——tj 全快照不死藥恰一断言在生成段；window 總章断言·只立该段纪年；与诗的偷靈藥只作坐标对照不坐实断言；本源 V015 已立——复用零新建）' AS locator, '逸多自言能合不死藥，上將餌之。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-028-world' AS claim_id, 'source-dushi-xiangzhu-05' AS source_id, '仇注两面：卷05 引靈憲「嫦娥託身於月是為蟾蜍」……卷04「羿請不死之藥於西王母嫦娥竊之奔月是謂蟾蜍」——神话面在注不在集断言（嫦娥 qts 全零/hist 恰三面全在此两卷断言在生成段；本源 V025 已立——复用零新建）' AS locator, '嫦娥託身於月是為蟾蜍……羿請不死之藥於西王母嫦娥竊之奔月是謂蟾蜍' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-028-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, 'xts-卷203 李商隱传首「或言英國公世勣之裔孫」（恰一断言——**或言面判例**：史家自书 hedge 连 hedge 照登不升格断言；本传其余面 V016 已立零重开；本源 V016 已立——复用零新建）' AS locator, '或言英國公世勣之裔孫' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（四句绝句 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-028-scene' AS background_id, 'text-work-t300-028-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-028-city' AS background_id, 'text-work-t300-028-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-028-world' AS background_id, 'text-work-t300-028-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-028-person' AS background_id, 'text-work-t300-028-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 104, 'Li Shangyin''s "Chang''e" (work-t300-028) background layers (stage-D poem 85; quatrain, bgline 1/1/1/1). Dating verdict seventy-ninth: zero windows — a poem on myth is not anchored to a Tang year — zero minting. THE COLLATION MARK NEVER ENTERS THE VOLUME ROAD (first precedent, fourth new regime): the anthology page carries a MARKED variant {{另|嫦|常}} on title and poem line (exactly one such page in ws — asserted), yet the four stored lines equal the juan-540 volume face (常娥/沈) line-split byte-for-byte (and the json couplets) — V018 built this poem via the volume road and never read the page''s mark; mirror pair of V102 where the page road took the marked first reading: whether the first reading is taken depends on the ROAD, not on the mark; both reading faces quoted, no adjudication. THE NAME''S THREE LEDGERS: "嫦娥" has ZERO face in the poetry collection (asserted) — its three faces are all in Du Fu''s commentaries (qss closed domain); "常娥" qts5 across three volumes (this volume exactly three faces: title anchor / this poem / another poem''s line); "姮娥" qts10 ledger-only; the bare character 嫦 occurs exactly 4 times in all of ws — all inside this page''s mark. WORLD: two coordinates beside "stole the elixir": Tongjian Zongzhang 1 — the Brahmin Lujiyiduo "claims he can compound the elixir of immortality; the emperor was about to take it" (exactly one 不死藥 face in Tongjian — asserted, window, only that segment dated); the commentaries quote the Lingxian (Chang''e entrusted her body to the moon) and the Yi-and-the-elixir story — the myth''s carrier is the commentary, not the collection (zero 嫦娥 in poems, asserted); coordinates only, nothing pins down the poem''s "regret". PERSON: biographies in BOTH Tang books (fully built in V016, nothing reopened) yet ZERO Tongjian mentions (asserted) — the mirror-pair partner of V101''s Wei Zhuang (who had Tongjian faces but no biography). THE "SOME SAY" FACE (first precedent): the xts biography opens the lineage claim with "some say he was a descendant of the Duke of Ying, Shiji" — the historians'' own hedge; we quote the hedge and do not promote it to fact. Exactly one page source re-established (source-ws-t300-028; rollback deletes exactly this one; four reused sources zero-deletion — juan-540 IS in the fetch log). KNOWN zero honestly recorded (sixtieth instance); body use-ceiling fifty-second instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 104);
COMMIT;
