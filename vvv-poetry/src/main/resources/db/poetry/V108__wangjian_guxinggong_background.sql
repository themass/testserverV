-- V108：《故行宮》(work-t300-009·王建) 四层背景（阶段 D 第 89 首·同文两立王建半边·卷即人·两世行宮）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V107 已执行
--       （work-t300-009 与其 text-work-t300-009-ws 四行（version_code=ws-raw——V018 立此诗走**卷面路**：
--       source-quantangshi-301 已立在册（复用——本迁移**零枚新建**（第十一例））；
--       claim-t300-009-text 之 KNOWN 句读式「寥落古行宮，……閑坐說玄宗。」在册零重开不碰；
--       V018 归一化锚「卷301_23故行宮王建」在册零重开不碰（本迁移引带索引号原面——两本账）；
--       V107 无号块面「《故行宮》王建 …」与页面 <poem> 面对在册零重开不碰（同文两立对面）；
--       V093 盧綸传面「盧綸字允言」在册零重开不碰（本迁移只引山店题面不引传面）；
--       source-zizhi-tongjian-events（V015 立——复用貞觀两面）；person-tang-wang-jian（V018 立——
--       PENDING 照登零重开）；判例在册句（V018 047 句读式、045/028/036/037/189/048 句读式、V077
--       梨花段与金昌緒诸面、V101–V107 诸面、V015 本紀馬嵬段、V092/V093 大暦十諸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v108.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   全唐詩快照卷301（王建专卷——卷头 25% 面+author 空欄面+带索引号题行面+山店一作面+本体拆半）
--   +通鑑 tj-195/tj-196（貞觀犯行宮/夜射行宮面——window 贞观断言）+tj-214（作行宮面零年头——
--   不引只登账的机器根据）+选本 json（第 009 首）+V018 存储面重建（009/047 逐字节全同+json 两段）
--   +fetch.log（卷301 在册恰一行——不断链）+负证（故行宮 qts恰一/tj0/hist0/ws0·古行宮 qts1/tj0/
--   hist0/ws1·行宮 qts6/tj12/hist2/ws3 12卷·盧綸 qts44/tj0/hist4/ws7·一作盧綸詩恰一·大暦十 hist恰一·
--   122 题==122 署·一作九枚·25% 30卷/author 空欄 23卷闭域）+既有迁移引文域逐句查重——在册零重开、
--   复用两源在册前提全部生成时断言。**系年第八十三次判决**：本诗零窗口立年——通鑑面自有年
--   （貞觀），诗不借——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 4 组逐字引用（SCENE 带索引号题行面；CITY 卷头面；
--   WORLD 通鑑貞觀两面；PERSON 山店一作题行面）+ 4 background_line（四句绝句 **1/1/1/1**：
--   scene→1 city→2 world→3 person→4，绑 text-work-t300-009-ws 的 4 行）
--   + **零枚新建 source**（第十一例——两源复用）+ 不碰 poetry_text_line。
-- 不做：**不新建任何 source**（quantangshi-301/tongjian 两源复用）；**不重开诗文本体**（三本账在册——
--   本迁移零正文引文）；**不铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**；
--   **不合并 009/047、不裁决署名**；**不引盧綸传面**（V093 已立——只登账）。
--
-- 诚实边界（这首的边界是「它的孪生已把正文立了三本账，它只剩面可立」）：
--   * **第四本账不重复第三本**：带索引号题行面≠归一化锚≠无号块面——三写法三本账各有所司；
--   * **拆半断言只活在生成段**：卷面与存储互为镜像是生成时机器断言，不在 SQL 里复制正文；
--   * **25%/75% 两制不换算**：卷级评级与页级评级不可互推——只并立不折算；
--   * **通鑑三面只立两面**：tj-214 零年头不可 window——引之即铸锚——只登账；
--   * **「古」字账不越诗**：故/古行宮通鑑史部全零——诗的字不冒充史的字；
--   * **一作九枚不枚枚引**：闭域计数断言+一枚入引——计数也是证；
--   * KNOWN 零如实记录（第六十四例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V107
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 107，不含 108
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-009-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-301',
--     'source-zizhi-tongjian-events');                                   -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-009-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-009-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-009';                                  -- 4（1/1/1/1 绑四行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-009-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-009-%';  -- 4
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-009'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-009';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-009-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V108_rollback.sql（按 id 全枚举删除；**零 source 删除**——本迁移零枚新建（第十一例），
--   quantangshi-301/tongjian-events 诸源系 V018/V015 所立——绝不删；
--   work-t300-009 与 work-t300-047 本体及其 text_line 都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：零枚新建（第十一例——两源全复用） ----------

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-009-scene' AS id, 'BACKGROUND' AS entity_type, '009-scene' AS slug, '眼前：这首诗已有三本账，这里立第四本' AS title, '四层处境背景（阶段 D 第 89 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**同文两立的王建半边**：本诗已有三本账在册（V018 存储四行=json[8] 断言/V018 句读式正文第二引第五十六例零重开/V107 页面+卷面两原面对逐字节全同断言）——本迁移只立第四本：带索引号题行面「卷301_23 《故行宮》王建」（归一化锚去空格——带号原面零域首引断言）+本体拆半==存储断言（生成段）；**卷即人（判例）**：122 题面全署王建（题数==署名数断言）而卷头 author 空欄（恰 23 卷闭域断言）——作者由署名行自己扛；**评级两制**：卷首 25% 恰 30 卷闭域断言对页级 75% 恰 162 页在册对照——存疑打在卷上还是页上；底本在册恰一行不断链断言——对 V107 卷410 无行断链态，**两立的两半连底本一有一无**；**两世行宮（判例）**：通鑑行宮恰 12 卷 12 面全活设施断言（犯行宮+夜射行宮两面入引·window 貞觀·各恰一·只立该段纪年；作行宮千餘間面零年头不可 window——只登账不引断言）；故行宮 qts恰一/古行宮 qts1/ws1——「古」只随诗在册通鑑史部全零断言；坐标对照不坐实；系年第八十三次判决·零铸造不变量；**卷内一作九枚闭域（署名存疑卷面制）**：专卷九处一作注断言——存疑是常态非孤例；只引《山店（一作盧綸詩）》恰一断言——被疑者盧綸有传（V093 已立零重开断言）对 V107 诗人王建无传——两案并立；署名 PENDING 照登零重开；**零枚新建源（第十一例）**（两源复用——回滚零删源断言）；KNOWN 零如实记录第六十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-009-city' AS id, 'BACKGROUND' AS entity_type, '009-city' AS slug, '这座城：卷不写作者，一百二十二首诗自己署名' AS title, '四层处境背景（阶段 D 第 89 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**同文两立的王建半边**：本诗已有三本账在册（V018 存储四行=json[8] 断言/V018 句读式正文第二引第五十六例零重开/V107 页面+卷面两原面对逐字节全同断言）——本迁移只立第四本：带索引号题行面「卷301_23 《故行宮》王建」（归一化锚去空格——带号原面零域首引断言）+本体拆半==存储断言（生成段）；**卷即人（判例）**：122 题面全署王建（题数==署名数断言）而卷头 author 空欄（恰 23 卷闭域断言）——作者由署名行自己扛；**评级两制**：卷首 25% 恰 30 卷闭域断言对页级 75% 恰 162 页在册对照——存疑打在卷上还是页上；底本在册恰一行不断链断言——对 V107 卷410 无行断链态，**两立的两半连底本一有一无**；**两世行宮（判例）**：通鑑行宮恰 12 卷 12 面全活设施断言（犯行宮+夜射行宮两面入引·window 貞觀·各恰一·只立该段纪年；作行宮千餘間面零年头不可 window——只登账不引断言）；故行宮 qts恰一/古行宮 qts1/ws1——「古」只随诗在册通鑑史部全零断言；坐标对照不坐实；系年第八十三次判决·零铸造不变量；**卷内一作九枚闭域（署名存疑卷面制）**：专卷九处一作注断言——存疑是常态非孤例；只引《山店（一作盧綸詩）》恰一断言——被疑者盧綸有传（V093 已立零重开断言）对 V107 诗人王建无传——两案并立；署名 PENDING 照登零重开；**零枚新建源（第十一例）**（两源复用——回滚零删源断言）；KNOWN 零如实记录第六十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-009-world' AS id, 'BACKGROUND' AS entity_type, '009-world' AS slug, '这个天下：史里的行宮有弓箭，诗里的只有宫女' AS title, '四层处境背景（阶段 D 第 89 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**同文两立的王建半边**：本诗已有三本账在册（V018 存储四行=json[8] 断言/V018 句读式正文第二引第五十六例零重开/V107 页面+卷面两原面对逐字节全同断言）——本迁移只立第四本：带索引号题行面「卷301_23 《故行宮》王建」（归一化锚去空格——带号原面零域首引断言）+本体拆半==存储断言（生成段）；**卷即人（判例）**：122 题面全署王建（题数==署名数断言）而卷头 author 空欄（恰 23 卷闭域断言）——作者由署名行自己扛；**评级两制**：卷首 25% 恰 30 卷闭域断言对页级 75% 恰 162 页在册对照——存疑打在卷上还是页上；底本在册恰一行不断链断言——对 V107 卷410 无行断链态，**两立的两半连底本一有一无**；**两世行宮（判例）**：通鑑行宮恰 12 卷 12 面全活设施断言（犯行宮+夜射行宮两面入引·window 貞觀·各恰一·只立该段纪年；作行宮千餘間面零年头不可 window——只登账不引断言）；故行宮 qts恰一/古行宮 qts1/ws1——「古」只随诗在册通鑑史部全零断言；坐标对照不坐实；系年第八十三次判决·零铸造不变量；**卷内一作九枚闭域（署名存疑卷面制）**：专卷九处一作注断言——存疑是常态非孤例；只引《山店（一作盧綸詩）》恰一断言——被疑者盧綸有传（V093 已立零重开断言）对 V107 诗人王建无传——两案并立；署名 PENDING 照登零重开；**零枚新建源（第十一例）**（两源复用——回滚零删源断言）；KNOWN 零如实记录第六十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-009-person' AS id, 'BACKGROUND' AS entity_type, '009-person' AS slug, '这个人：王建卷里，一作是九处不是一处' AS title, '四层处境背景（阶段 D 第 89 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**同文两立的王建半边**：本诗已有三本账在册（V018 存储四行=json[8] 断言/V018 句读式正文第二引第五十六例零重开/V107 页面+卷面两原面对逐字节全同断言）——本迁移只立第四本：带索引号题行面「卷301_23 《故行宮》王建」（归一化锚去空格——带号原面零域首引断言）+本体拆半==存储断言（生成段）；**卷即人（判例）**：122 题面全署王建（题数==署名数断言）而卷头 author 空欄（恰 23 卷闭域断言）——作者由署名行自己扛；**评级两制**：卷首 25% 恰 30 卷闭域断言对页级 75% 恰 162 页在册对照——存疑打在卷上还是页上；底本在册恰一行不断链断言——对 V107 卷410 无行断链态，**两立的两半连底本一有一无**；**两世行宮（判例）**：通鑑行宮恰 12 卷 12 面全活设施断言（犯行宮+夜射行宮两面入引·window 貞觀·各恰一·只立该段纪年；作行宮千餘間面零年头不可 window——只登账不引断言）；故行宮 qts恰一/古行宮 qts1/ws1——「古」只随诗在册通鑑史部全零断言；坐标对照不坐实；系年第八十三次判决·零铸造不变量；**卷内一作九枚闭域（署名存疑卷面制）**：专卷九处一作注断言——存疑是常态非孤例；只引《山店（一作盧綸詩）》恰一断言——被疑者盧綸有传（V093 已立零重开断言）对 V107 诗人王建无传——两案并立；署名 PENDING 照登零重开；**零枚新建源（第十一例）**（两源复用——回滚零删源断言）；KNOWN 零如实记录第六十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-009-scene' AS id, 'bg-009-scene' AS subject_id, 'context' AS property_key, '同文两立王建半边：三本账在册断言（V018 存储四行=json[8] 两段/V018 句读式正文第二引第五十六例零重开/V107 两原面对逐字节全同）；本迁移只立第四本——带索引号题行面「卷301_23 《故行宮》王建」（归一化锚去空格——带号原面零域首引断言）；本体拆半==存储断言在生成段；四句绝句 **1/1/1/1**' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-009-city' AS id, 'bg-009-city' AS subject_id, 'context' AS property_key, '卷即人判例：vol301 题数==署名数=122 机器断言+卷头 author 空欄（恰 23 卷闭域断言）；评级两制：卷首 25% 恰 30 卷闭域断言对页级 75% 恰 162 页在册对照；卷头 section/前后卷锚/空 notes 同入引断言；底本在册恰一行不断链断言（对 V107 卷410 无行态——两立底本一有一无）；零枚新建源（第十一例）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-009-world' AS id, 'bg-009-world' AS subject_id, 'context' AS property_key, '两世行宮判例：通鑑行宮恰 12 卷 12 面全活设施断言；犯行宮+夜射行宮两面入引（window 貞觀·各恰一·只立该段纪年）；作行宮千餘間面 tj-214 零年头不可 window 断言——只登账不引；故行宮 qts恰一/tj0/hist0/ws0+古行宮 qts1/tj0/hist0/ws1——「古」只随诗在册断言；坐标对照不坐实；系年第八十三次判决·零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-009-person' AS id, 'bg-009-person' AS subject_id, 'context' AS property_key, '卷内一作九枚闭域断言（专卷九处存疑是常态）；《山店（一作盧綸詩）》恰一入引断言；被疑者有传对照：盧綸传面 V093 已立零重开+大暦十 hist 恰一只登账断言——对 V107 撞名谱系（诗人王建无传）两案并立；署名 PENDING 照登零重开断言；KNOWN 零如实记录第六十四例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-009-scene' AS subject_id, 'context' AS property_key, 'claim-bg-009-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-009-city' AS subject_id, 'context' AS property_key, 'claim-bg-009-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-009-world' AS subject_id, 'context' AS property_key, 'claim-bg-009-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-009-person' AS subject_id, 'context' AS property_key, 'claim-bg-009-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-009-scene' AS id, 'work-t300-009' AS work_id, 'SCENE' AS layer, '**同文两立的王建半边**：本诗在库里已有**三本账**——V018 存储四行（选本 json[8] 两段两两相连断言）、V018 句读式（正文第二引第五十六例零重开）、V107 两原面对（页面 <poem> 面+vol301 无号块面逐字节全同断言）——**本迁移零重开正文**，只立第四本：带索引号的题行面「卷301_23 《故行宮》王建」（V018 的锚是去空格归一化写法——索引号+空格+书名号的卷面原样至今零域断言）。本体拆半==009 存储四行逐字节全同断言（生成段）——卷面与存储互为镜像，两立各对 json 断言在册不重做' AS body_text, 'PRIMARY' AS audience, 'claim-bg-009-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-009-city' AS id, 'work-t300-009' AS work_id, 'CITY' AS layer, '**卷即人（判例）**：vol301 是王建专卷——122 个题面行全署王建（题数==署名数=122 机器断言），而卷头 author 字段**空欄**（「|author =」恰 23 卷闭域断言）——选本的卷不声明作者，作者由每首诗的署名行自己扛。**评级两制**：卷首 {{Textquality|25%}} 恰 30 卷闭域断言——对 V106/V107 的页级 75%（恰 162 页在册只对照）：同一种存疑，选本打在卷上，文库打在页上。卷头前后卷锚（卷300/卷302）与 |notes= 空注面同入引断言；底本不断链：fetch 卷301 在册恰一行断言——对 V107 卷410 的无行断链态，**两立的两半连底本都一有一无**。**零枚新建源（第十一例）**：quantangshi-301/tongjian 复用（回滚零删源断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-009-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-009-world' AS id, 'work-t300-009' AS work_id, 'WORLD' AS layer, '**两世行宮（判例）**：通鑑「行宮」恰 12 卷 12 面断言全是**活设施**——結社率「遂犯行宮，逾四重幕」+卫士「乃夜射行宮，矢及寢庭者五」（両面 window 貞觀断言·各恰一断言·只立该段纪年）：行被冲进、墙被射中、千餘間新建（tj-214 作行宮面——该卷零年头不可 window 机器断言——只登账不引）。诗里的行宮带「故」「古」二字：**故行宮 qts 恰一（只在本诗题面）、古行宮 qts1/ws1（只在诗里）断言**——「古」这个字在快照里只随诗在册，通鑑史部全零断言。同名两世：史里的行宮有皇帝、有卫士、有弓箭；诗里的行宮只有白頭宮女。坐标对照不坐实。系年第八十三次判决：本诗零窗口立年——**零铸造不变量**（通鑑面自有年，诗不借）' AS body_text, 'SENIOR' AS audience, 'claim-bg-009-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-009-person' AS id, 'work-t300-009' AS work_id, 'PERSON' AS layer, '**卷内一作九枚闭域（署名存疑的卷面制）**：vol301 题内（一作…）注恰九枚断言——专卷自己就带九处存疑（華清宮/盧綸/司空圖/胡曾…）——署名之乱在王建卷里是常态不是孤例。本次只引一枚：《山店（一作盧綸詩）》恰一断言——撞向的盧綸**有传面**（xts203 传 V093 已立「盧綸字允言」域在册零重开断言+大暦十 hist 恰一只登账不引断言）——对 V107 的撞名谱系（诗人王建两唐书无传）：**被疑者有没有传记，两案并立**。署名面 person-tang-wang-jian V018 已立 PENDING 照登零重开断言——V107 已判：归属之争不由本迁移系列判决。KNOWN 零如实记录第六十四例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-009-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 带索引号题行面；CITY 卷头面；WORLD 貞觀两面；PERSON 山店一作面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-009-scene' AS claim_id, 'source-quantangshi-301' AS source_id, 'vol301 带索引号题行面（索引号+书名号+署名——V018 归一化锚去空格在先零重开、V107 无号块面在先零重开，带号原面首引断言在生成段；诗文本体零重开——三本账在册；本源 V018 立——复用零新建）' AS locator, '卷301_23 《故行宮》王建' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-009-city' AS claim_id, 'source-quantangshi-301' AS source_id, 'vol301 卷头面（25% 评级恰 30 卷闭域断言+author 空欄恰 23 卷闭域断言在生成段；section/前后卷锚/空notes 同面入引；页级 75% 162 页在册只对照不重开）' AS locator, '{{Textquality|25%}}
{{Collection header
|title=[[../]]
|section=卷三百〇一
|author =
|previous=[[../卷300|卷三百]]
|next=[[../卷302|卷三百〇二]]
|notes=}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-009-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑貞觀两面：結社率「遂犯行宮，逾四重幕」……卫士「乃夜射行宮，矢及寢庭者五」（window 貞觀断言·只立该段纪年；tj-214 作行宮千餘間面零年头不引断言见生成段；与诗的空宫只作坐标对照不坐实断言；本源 V015 已立——复用零新建）' AS locator, '結社率恐曉，遂犯行宮，逾四重幕……乃夜射行宮，矢及寢庭者五' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-009-person' AS claim_id, 'source-quantangshi-301' AS source_id, 'vol301 《山店（一作盧綸詩）》题行面（卷内一作九枚闭域只引其一断言在生成段；盧綸传面 V093 已立零重开断言见生成段——只引题面不引传面）' AS locator, '卷301_78 《山店（一作盧綸詩）》王建' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（四句绝句 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-009-scene' AS background_id, 'text-work-t300-009-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-009-city' AS background_id, 'text-work-t300-009-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-009-world' AS background_id, 'text-work-t300-009-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-009-person' AS background_id, 'text-work-t300-009-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 108, 'The "Former Traveling Palace" (work-t300-009, Wang Jian) background layers (stage-D poem 89; quatrain, bgline 1/1/1/1) — the other half of the double enthronement, with the poem body ZERO-reopened (three ledgers already on file: V018 stored lines, V018 phrased excerpt, V107 verbatim pair). This migration enthrones only the fourth ledger: the indexed title-line 卷301_23 exactly as the volume prints it (V018''s anchor was the de-spaced normalized form — the raw indexed face had zero domain). THE VOLUME IS THE PERSON: vol301 is a Wang Jian volume — all 122 title-lines signed, while the header''s author field is blank (exactly 23 such volumes); authorship is carried by each poems signature line. TWO GRADING SYSTEMS: the volume-head 25% quality flag (exactly 30 volumes) versus the page-level 75% (162 pages on file) — the same doubt, stamped on the volume or on the page. And the broken-link contrast: vol301 IS in the fetch log (one line) — the two halves of the double enthronement have opposite fates in the acquisition ledger. TWO WORLDS NAMED 行宮: all twelve Tongjian faces are live facilities (a rebel storming the traveling palace, a guardsman shooting arrows into it at night — both 貞觀-windowed, each exactly one; the thousand-palace construction note sits in a volume with no year-heads, registered but not cited), while the poems palace carries the word 古/故 — a word that exists in this snapshot only inside poems. Nine 一作 notes inside the single volume (closed set) — signature doubt is the norm in Wang Jians volume; the one cited aims at Lu Lun, who DOES have a biography (V093, zero-reopen) — against V107s poet Wang Jian who has none: two cases side by side. The person node stands PENDING since V018. ZERO NEW SOURCES (eleventh instance). KNOWN zero honestly recorded (sixty-fourth instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 108);
COMMIT;
