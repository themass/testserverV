-- V119：《初發揚子寄元大校書》(work-t300-334·韋應物) 四层背景（阶段 D 第 100 首·底本断链第一例·零枚新建源第十五例）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V118 已执行
--       （work-t300-334 与其 text-work-t300-334-ws 八行（version_code=ws-raw——V018 立此诗走**页面路**：
--       页源 source-ws-t300-334 已 V018 立（复用——两面复用：POEM/↑锚）；
--       claim-t300-334-text 之 KNOWN 句读式「悽悽去親愛，……沿洄安得住。」在册零重开不碰——
--       本迁移引零框原面不引句读式；
--       source-zizhi-tongjian-events（V015 立——复用長壽元年试官序列面）；
--       person-tang-wei-yingwu（V018 立——PENDING 照登零重开——韋應物谱系 V112–V116 五枚在前）；
--       **讥语面「碗脫校書郎/補闕連車載」已 V090 引在册零重开**（域[V090]——切片止语即边界）；
--       **元大校書名面题锚 V018 已引在册零重开**（excerpt 域[V018]——名面只此一处）；
--       **本迁移零枚新建 source（第十五例）**——卷187 不在快照，无物可立无凭可立（三层断链断言见下）；
--       判例在册句（V018 诸句读式、V090 讥语面、V092 十才子面、V097/V111–V118 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v119.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/初發揚子寄元大校書.txt（<poem> 零框八行面+↑卷187 锚面——两面对入引）
--   +通鑑 tj-205（長壽元年 试官序列面——window 長壽断言·切片止于試官自此始）
--   +fetch.log（**断链三层**：全 167 行无卷187 一行·16 行 FAILED 无 187·邻卷 186/188 各在册恰一行）
--   +选本 json（第 334 首）+V018 存储面重建（拆行==存储八行——零框直取断言）
--   +负证（初發揚子寄元大校書 ws2/余全零·元大校書 ws2/余全零·tj元大7见逐面皆他词正则断言·
--   校書 3/110/9/15·廣陵 5/28/63/7·揚子 2/10/5/7·殘鐘/沿洄 1/0/0/0·試官自此始 tj恰一）
--   +既有迁移引文域逐句查重——在册零重开、复用源在册前提、讥语域[V090]前提全部生成时断言。
--   **系年第九十四次判决**：本诗零窗口立年——试官面只立该段纪年，诗不借——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 3 组逐字引用（SCENE 零框八行面；CITY ↑卷187 锚面[链在]；
--   WORLD 試官序列面）+ 4 background_line（五律 **2/2/2/2**：scene→1,2 city→3,4 world→5,6 person→7,8，
--   绑 text-work-t300-334-ws 的 8 行）+ **零枚新建 source**（第十五例——断链故无源可立）+ 不碰 poetry_text_line。
-- 不做：**不补采卷187**（快照即基线——断链如实登账不修复）；**不猜元大校書身份**（全库零网络不挪面）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下；
--   **不重开 V090 讥语面**（切片止语即边界）；**不重开 V018 元大校書名面**（互指不引）。
--
-- 诚实边界（这首的边界是「底本指向一张不存在的纸，收诗的人查无此人」）：
--   * **断链三层各归各**：链在（页上有锚）≠卷在（快照无卷）≠凭证在（fetch 无行）——三层各自断言，
--     不作「快照漏采」之因断（16 行 FAILED 是另一种账——尝试过而失败；187 连尝试记录都没有）；
--   * **无源即无源**：不为断链造占位源——poetry_source 零新行；
--   * **零网络即零网络**：元大校書只在标题——排行「大」+官称「校書」不合成人物；tj 元大 7 面逐面皆他词；
--   * **官阶坐标不坐实**：试官序列不是元大的注脚——则天朝的试与中唐的寄各归各年各人；
--   * KNOWN 零如实记录（第七十五例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V118
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 118，不含 119
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-334-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-334',
--     'source-zizhi-tongjian-events');                                  -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-334-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-334-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-334';                                  -- 8（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-334-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-334-%';  -- 3
--   SELECT COUNT(*) FROM poetry_source;                                 -- 与执行前相同（零枚新建）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-334'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-334';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-334-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V119_rollback.sql（按 id 全枚举删除；**零 source DELETE——本迁移未立任何源**；
--   ws-t300-334/tongjian-events 系 V018/V015 所立——绝不删；
--   work-t300-334 本体及其 text_line 是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：零枚新建（第十五例——断链故无源可立；凭证断言见文件头与生成段） ----------

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-334-scene' AS id, 'BACKGROUND' AS entity_type, '334-scene' AS slug, '眼前：无一处异文，只有一枚质量标记' AS title, '四层处境背景（阶段 D 第 100 首·五律 **2/2/2/2**——n=8）；史实句均有逐字引证；**零校记框页断言续枚**：框恰零枚+一作注恰零枚（拆行==存储八行逐字全同机器断言——V105/V118 先例续）+{{Textquality|75%}} 标记面（162 页只登账）；殘鐘/沿洄 ws恰一余全零诗语零史面断言；**底本断链判例第一例（链在·卷缺·凭证缺）**：页 ↑卷187 锚恰一入引（链还在页上）+vol187 不在 qts 118 卷（键缺断言）+fetch.log 167 行连一行卷187 都没有（16 行 FAILED 无 187 逐行断言·邻卷 186/188 各在册恰一行——孤缺非乱账）——回环九例皆链在卷在，此独断链；不新建源（无物可立无凭可立）不补采（快照即基线）——**零枚新建源第十五例**·回滚零 source DELETE 断言；**校書郎官阶坐标判例**：通鑑長壽元年试官序列「次試員外郎、侍御史、補闕、拾遺、校書郎。試官自此始。」入引（window 長壽·恰一·切片止于試官自此始——讥语碗脫校書郎 V090 已引域[V090]零重开止语断言）——试官末阶与诗称呼坐标对照不坐实（校書 3/110/9/15·廣陵 5/28/63/7·揚子 2/10/5/7 满库登账）；系年第九十四次判决·零铸造不变量；**无处可查反面判例**：元大校書 ws2/qts0/tj0/hist0 全库只在标题+tj元大7见逐面皆他词正则断言——与 V114 馮著网络/V116 李儋元錫成反面（全库零网络）不猜身份不挪面；署名 PENDING 照登（韋應物谱系 V112–V116 在前）；正文第二引第六十七例零重开；KNOWN 零如实记录第七十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-334-city' AS id, 'BACKGROUND' AS entity_type, '334-city' AS slug, '这条链：底本指着一张不存在的纸' AS title, '四层处境背景（阶段 D 第 100 首·五律 **2/2/2/2**——n=8）；史实句均有逐字引证；**零校记框页断言续枚**：框恰零枚+一作注恰零枚（拆行==存储八行逐字全同机器断言——V105/V118 先例续）+{{Textquality|75%}} 标记面（162 页只登账）；殘鐘/沿洄 ws恰一余全零诗语零史面断言；**底本断链判例第一例（链在·卷缺·凭证缺）**：页 ↑卷187 锚恰一入引（链还在页上）+vol187 不在 qts 118 卷（键缺断言）+fetch.log 167 行连一行卷187 都没有（16 行 FAILED 无 187 逐行断言·邻卷 186/188 各在册恰一行——孤缺非乱账）——回环九例皆链在卷在，此独断链；不新建源（无物可立无凭可立）不补采（快照即基线）——**零枚新建源第十五例**·回滚零 source DELETE 断言；**校書郎官阶坐标判例**：通鑑長壽元年试官序列「次試員外郎、侍御史、補闕、拾遺、校書郎。試官自此始。」入引（window 長壽·恰一·切片止于試官自此始——讥语碗脫校書郎 V090 已引域[V090]零重开止语断言）——试官末阶与诗称呼坐标对照不坐实（校書 3/110/9/15·廣陵 5/28/63/7·揚子 2/10/5/7 满库登账）；系年第九十四次判决·零铸造不变量；**无处可查反面判例**：元大校書 ws2/qts0/tj0/hist0 全库只在标题+tj元大7见逐面皆他词正则断言——与 V114 馮著网络/V116 李儋元錫成反面（全库零网络）不猜身份不挪面；署名 PENDING 照登（韋應物谱系 V112–V116 在前）；正文第二引第六十七例零重开；KNOWN 零如实记录第七十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-334-world' AS id, 'BACKGROUND' AS entity_type, '334-world' AS slug, '这朝代：校書是试官序列的末阶' AS title, '四层处境背景（阶段 D 第 100 首·五律 **2/2/2/2**——n=8）；史实句均有逐字引证；**零校记框页断言续枚**：框恰零枚+一作注恰零枚（拆行==存储八行逐字全同机器断言——V105/V118 先例续）+{{Textquality|75%}} 标记面（162 页只登账）；殘鐘/沿洄 ws恰一余全零诗语零史面断言；**底本断链判例第一例（链在·卷缺·凭证缺）**：页 ↑卷187 锚恰一入引（链还在页上）+vol187 不在 qts 118 卷（键缺断言）+fetch.log 167 行连一行卷187 都没有（16 行 FAILED 无 187 逐行断言·邻卷 186/188 各在册恰一行——孤缺非乱账）——回环九例皆链在卷在，此独断链；不新建源（无物可立无凭可立）不补采（快照即基线）——**零枚新建源第十五例**·回滚零 source DELETE 断言；**校書郎官阶坐标判例**：通鑑長壽元年试官序列「次試員外郎、侍御史、補闕、拾遺、校書郎。試官自此始。」入引（window 長壽·恰一·切片止于試官自此始——讥语碗脫校書郎 V090 已引域[V090]零重开止语断言）——试官末阶与诗称呼坐标对照不坐实（校書 3/110/9/15·廣陵 5/28/63/7·揚子 2/10/5/7 满库登账）；系年第九十四次判决·零铸造不变量；**无处可查反面判例**：元大校書 ws2/qts0/tj0/hist0 全库只在标题+tj元大7见逐面皆他词正则断言——与 V114 馮著网络/V116 李儋元錫成反面（全库零网络）不猜身份不挪面；署名 PENDING 照登（韋應物谱系 V112–V116 在前）；正文第二引第六十七例零重开；KNOWN 零如实记录第七十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-334-person' AS id, 'BACKGROUND' AS entity_type, '334-person' AS slug, '这个人：全库只有他的称呼，没有他' AS title, '四层处境背景（阶段 D 第 100 首·五律 **2/2/2/2**——n=8）；史实句均有逐字引证；**零校记框页断言续枚**：框恰零枚+一作注恰零枚（拆行==存储八行逐字全同机器断言——V105/V118 先例续）+{{Textquality|75%}} 标记面（162 页只登账）；殘鐘/沿洄 ws恰一余全零诗语零史面断言；**底本断链判例第一例（链在·卷缺·凭证缺）**：页 ↑卷187 锚恰一入引（链还在页上）+vol187 不在 qts 118 卷（键缺断言）+fetch.log 167 行连一行卷187 都没有（16 行 FAILED 无 187 逐行断言·邻卷 186/188 各在册恰一行——孤缺非乱账）——回环九例皆链在卷在，此独断链；不新建源（无物可立无凭可立）不补采（快照即基线）——**零枚新建源第十五例**·回滚零 source DELETE 断言；**校書郎官阶坐标判例**：通鑑長壽元年试官序列「次試員外郎、侍御史、補闕、拾遺、校書郎。試官自此始。」入引（window 長壽·恰一·切片止于試官自此始——讥语碗脫校書郎 V090 已引域[V090]零重开止语断言）——试官末阶与诗称呼坐标对照不坐实（校書 3/110/9/15·廣陵 5/28/63/7·揚子 2/10/5/7 满库登账）；系年第九十四次判决·零铸造不变量；**无处可查反面判例**：元大校書 ws2/qts0/tj0/hist0 全库只在标题+tj元大7见逐面皆他词正则断言——与 V114 馮著网络/V116 李儋元錫成反面（全库零网络）不猜身份不挪面；署名 PENDING 照登（韋應物谱系 V112–V116 在前）；正文第二引第六十七例零重开；KNOWN 零如实记录第七十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-334-scene' AS id, 'bg-334-scene' AS subject_id, 'context' AS property_key, '零框直取续枚：{{另|}} 框恰零枚+一作注恰零枚断言（拆行==存储八行逐字全同——V105/V118 先例续）；75% 质量标记面 162 页登账；殘鐘/沿洄 ws恰一余全零诗语断言；V018 句读式零重开——正文第二引第六十七例；五律 2/2/2/2' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-334-city' AS id, 'bg-334-city' AS subject_id, 'context' AS property_key, '底本断链判例第一例：页 ↑卷187 锚恰一入引（链在）+vol187 不在 qts 118 卷（键缺断言）+fetch.log 167 行无卷187 一行（16 行 FAILED 无 187 逐行断言·邻卷 186/188 各恰在册——孤缺非乱账）——链在/卷缺/凭证缺三层如实登账；不新建源不补采——零枚新建源第十五例·回滚零 source DELETE' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-334-world' AS id, 'bg-334-world' AS subject_id, 'context' AS property_key, '校書郎官阶坐标判例：通鑑長壽元年试官序列面入引（window 長壽·太后引見存撫使所舉人/試官自此始恰一·切片止于試官自此始——讥语碗脫校書郎 V090 已引域[V090]零重开止语断言）；试官末阶与诗称呼坐标对照不坐实；校書 3/110/9/15·廣陵 5/28/63/7·揚子 2/10/5/7 满库登账；系年第九十四次判决·零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-334-person' AS id, 'bg-334-person' AS subject_id, 'context' AS property_key, '无处可查反面判例：元大校書 ws2/qts0/tj0/hist0 全库只在标题断言+tj元大7见逐面皆他词正则断言（无一元大校）——与 V114 馮著网络/V116 李儋元錫成反面（全库零网络）；不猜身份不挪面；署名 PENDING 照登零重开（韋應物谱系 V112–V116 五枚在前）；KNOWN 零如实记录第七十五例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-334-scene' AS subject_id, 'context' AS property_key, 'claim-bg-334-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-334-city' AS subject_id, 'context' AS property_key, 'claim-bg-334-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-334-world' AS subject_id, 'context' AS property_key, 'claim-bg-334-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-334-person' AS subject_id, 'context' AS property_key, 'claim-bg-334-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-334-scene' AS id, 'work-t300-334' AS work_id, 'SCENE' AS layer, '**零校记框页断言（续枚）**：本页 <poem> {{另|}} 框**恰零枚**+一作注恰零枚断言——拆行==存储八行逐字全同（无枝可择——V105/V118 先例续枚）；页注带 {{Textquality|75%}} 质量标记面（快照162 页有此标记——只登账）；「殘鐘/沿洄」ws 恰一/余域全零断言——诗语零史面；V018 句读式在册零重开不碰——**正文第二引第六十七例**。五律形制 **2/2/2/2**' AS body_text, 'PRIMARY' AS audience, 'claim-bg-334-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-334-city' AS id, 'work-t300-334' AS work_id, 'CITY' AS layer, '**底本断链判例（链在·卷缺·凭证缺——第一例）**：页注自书 ↑[[全唐詩/卷187#初發揚子寄元大校書|全唐詩·卷187]] 恰一入引断言（链还在页上）——但 **卷187 不在快照**：qts 118 卷无此卷（键缺断言）+fetch.log 全 167 行连一行卷187 都没有（16 行 FAILED 无 187——逐行断言；邻卷 186/188 各在册恰一行——孤缺非乱账断言）：链指着一张快照里不存在的纸。回环九例皆「链在且卷在」（骨架页），此为**断链第一例**——不新建源（无物可立、无凭可立）、不补采（快照即基线），只把「链在/卷缺/凭证缺」三层如实登账；**零枚新建源第十五例**——回滚零 source DELETE 断言' AS body_text, 'JUNIOR' AS audience, 'claim-bg-334-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-334-world' AS id, 'work-t300-334' AS work_id, 'WORLD' AS layer, '**校書郎官阶坐标判例**：寄「元大校書」——通鑑長壽元年「太后引見存撫使所舉人，無問賢愚，悉加擢用，高者試鳳閣舍人、給事中，次試員外郎、侍御史、補闕、拾遺、校書郎。試官自此始。」入引断言（window 長壽断言·恰一断言·切片**止于「試官自此始。」**——讥语「碗脫校書郎」V090 已引域[V090]零重开，止语即边界断言）；校書在史书里是**试官序列的末阶**（则天朝试官自此始），与诗的称呼坐标对照不坐实；「校書」ws3/qts110/tj9/hist15、「廣陵」5/28/63/7、「揚子」2/10/5/7 断言（官称地名满库各归各人不挪）。系年第九十四次判决：本诗零窗口立年——试官面只立该段纪年，诗不借——**零铸造不变量**' AS body_text, 'SENIOR' AS audience, 'claim-bg-334-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-334-person' AS id, 'work-t300-334' AS work_id, 'PERSON' AS layer, '**无处可查的一个人（名面网络反面判例）**：「元大校書」ws2/qts0/tj0/hist0 断言——全库只在标题里存在（ws 2 见皆本页：题面+页锚）；tj「元大」7 见**逐面皆他词**（改元大足/開元大衍歷/尊號…——正则逐面断言无一「元大校」）——与 V114 馮著四卷名面网络/V116 李儋元錫成**反面**：那边是网络密而不可坐实，这边是**全库零网络**；名字（排行「大」）+官称（校書）在史书与诗库合起来仍给不出这个人——不猜身份不挪面；署名 person-tang-wei-yingwu V018 已立 PENDING 照登零重开断言（韋應物谱系 V112–V116 五枚在前）。KNOWN 零如实记录第七十五例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-334-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 零框八行面；CITY ↑卷187 锚面[链在]；WORLD 試官序列面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-334-scene' AS claim_id, 'source-ws-t300-334' AS source_id, '选本页 <poem> 八行零框面（{{另|}} 框恰零枚+一作注恰零枚断言——零框页续枚硬卡；拆行==存储八行机器断言在生成段；75% 质量标记面 162 页登账；页源 V018 已立——复用零新建）' AS locator, '<poem>
悽悽去親愛，泛泛入煙霧。
歸棹洛陽人，殘鐘廣陵樹。
今朝此爲別，何處還相遇。
世事波上舟，沿洄安得住。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-334-city' AS claim_id, 'source-ws-t300-334' AS source_id, '页注 ↑底本锚面（↑[[全唐詩/卷187#初發揚子寄元大校書|全唐詩·卷187]]——链在页上恰一入引；**卷缺+凭证缺**断言在生成段：qts 118 卷无 vol187+fetch.log 167 行无卷187 一行（16 行 FAILED 无 187·邻卷 186/188 各在册）——断链第一例三层登账）' AS locator, '↑ [[全唐詩/卷187#初發揚子寄元大校書|全唐詩·卷187]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-334-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑長壽元年 试官序列面（「太后引見存撫使所舉人」+次試序列至校書郎+「試官自此始。」——各恰一断言；window 長壽断言·只立该段纪年；切片**止于試官自此始**——讥语碗脫校書郎 V090 已引零重开断言在生成段；与诗寄元大校書只作官阶坐标对照不坐实断言；本源 V015 已立——复用零新建）' AS locator, '太后引見存撫使所舉人，無問賢愚，悉加擢用，高者試鳳閣舍人、給事中，次試員外郎、侍御史、補闕、拾遺、校書郎。試官自此始。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（五律 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-334-scene' AS background_id, 'text-work-t300-334-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-334-scene' AS background_id, 'text-work-t300-334-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-334-city' AS background_id, 'text-work-t300-334-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-334-city' AS background_id, 'text-work-t300-334-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-334-world' AS background_id, 'text-work-t300-334-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-334-world' AS background_id, 'text-work-t300-334-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-334-person' AS background_id, 'text-work-t300-334-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-334-person' AS background_id, 'text-work-t300-334-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 119, 'The "Setting Out from Yangzi, Sent to Reviewer Yuan the Elder" (work-t300-334, Wei Yingwu) background layers (stage-D poem 100; five-character regulated verse, bgline 2/2/2/2). Dating verdict ninety-fourth: zero windows — the examination-official face carries only its own segment-year, the poem borrows none — zero minting. ZERO-FRAME PAGE (continuing): exactly zero frames and zero variant notes (asserted); splitting equals all eight stored lines byte for byte — V105/V118 precedents; a 75% Textquality note (162 such pages, ledgered); 殘鐘/沿洕 exist only inside poetry. THE BROKEN CIRCLE, FIRST OF ITS KIND: the page points up to juan-187, quoted once (the chain survives on the page) — but juan-187 is not in the snapshot: no vol187 among the 118 juan files (key-absence asserted) and the fetch log, all 167 lines, carries no line for 187 at all — not even one of its 16 FAILED lines (line-by-line asserted), while the neighbors 186 and 188 each sit on record exactly once (an isolated gap, not ledger chaos). The chain points at a sheet that does not exist here. No new source is enthroned (nothing to enthronize, nothing to evidence it with) and nothing is re-fetched (the snapshot is the baseline); the three layers — chain-present / volume-absent / evidence-absent — are simply ledgered. Fifteenth zero-new-source instance; rollback contains zero source DELETEs. THE RANK COORDINATE: the addressee is a xiaoshu (collator); the Tongjian under 長壽 1 records the Empress testing the presented candidates down the sequence to 校書郎 — "testing-officials begins here" (window, quoted, only that segment dated; the slice STOPS at that sentence — the mocking verse about collators was already quoted by V090, domain [V090], not reopened: the slice-edge is the boundary). In the histories the rank is the bottom rung of the testing sequence; coordinates, never glued. THE UNFINDABLE MAN (counter-precedent): 元大校書 2/0/0/0 — the name exists only inside this title; all 7 tongjian hits on 元大 are other words (era-rename, the calendar — regex-asserted one by one). Where V114''s Feng Zhu and V116''s Li Dan have dense name-networks that still cannot pin a person, here there is no network at all: surname + seniority + office yield nobody. No identity guessed, no face moved. Person node PENDING since V018 (Wei Yingwu line already five entries deep). Body use-ceiling sixty-seventh. KNOWN zero honestly recorded (seventy-fifth instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 119);
COMMIT;
