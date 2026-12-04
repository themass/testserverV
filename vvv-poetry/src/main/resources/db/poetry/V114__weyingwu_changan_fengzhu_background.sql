-- V114：《長安遇馮著》(work-t300-289·韋應物) 四层背景（阶段 D 第 95 首·整语倒序框第一例·回环第五例·多源补立第四例）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V113 已执行
--       （work-t300-289 与其 text-work-t300-289-ws 八行（version_code=ws-raw——V018 立此诗走**页面路**：
--       页源 source-ws-t300-289 已 V018 立（复用）；
--       claim-t300-289-text 之 KNOWN 句读式「客從東方來，……鬢絲生幾縷。」在册零重开不碰——
--       本迁移引带框原面不引句读式；
--       source-zizhi-tongjian-events（V015 立——复用建中四年假消息面）；
--       person-tang-wei-yingwu（V018 立——PENDING 照登零重开）；
--       **V112 传面（稱陶韋云/三衛郎事明皇）在册零重开**（域[V112]——互指不引）；
--       **V113 书志面（集十卷今編詩十卷）在册零重开**（域[V113]——互指不引）；
--       **V110 自白面「若韋應物…史家逸其行事」在册零重开**（域[V110]——互指不引）；
--       **本迁移补立两枚 source-quantangshi-190+189（多源补立第四例）**；
--       判例在册句（V018 诸句读式、V093/V097/V111/V112/V113 校记诸面、V101–V113 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v114.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/長安遇馮著.txt（<poem> 双框面+↑卷190 锚面——两面对入引）
--   +全唐詩 vol190（题锚/收录锚对——回环另一头+67/69 骨架+本体五针全零断言）
--   +全唐詩 vol189（韋集相邻卷送别题锚对——馮著名面补立第二枚）
--   +全唐詩 vol278/vol286（寄/贈两锚——只登账断言；286 唯一带正文名面——不引）
--   +通鑑 tj-229（建中四年 朱泚長安假消息面——window 建中断言）
--   +选本 json（第 289 首）+V018 存储面重建（双框剥枝拆半==存储八行）
--   +fetch.log（vol190/vol189 在册恰一行——链在凭证）
--   +负证（長安遇馮著 ws2/qts2/tj0/hist0·馮著 2/7/0/0·灞陵 1/9/0/0·采山因買斧/鬢絲生幾縷 ws1 余全零·
--   朱泚至長安 tj恰一/hist0·奉天破矣 tj恰一·朱泚 tj86/229 内 9 大词登账）
--   +既有迁移引文域逐句查重——在册零重开、复用源在册前提、新源 id 未立前提全部生成时断言。
--   **系年第八十九次判决**：本诗零窗口立年——假消息面只立该段纪年，诗不借——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（SCENE 双框八行面；CITY ↑锚面+卷190 锚对；
--   WORLD 假消息面；PERSON 卷189 送别锚对）+ 4 background_line（八行律诗 **2/2/2/2**：scene→1,2
--   city→3,4 world→5,6 person→7,8，绑 text-work-t300-289-ws 的 8 行）+ **两枚新建 source**
--   （quantangshi-190+189——多源补立第四例）+ 不碰 poetry_text_line。
-- 不做：**不裁决两读**（何爲來/來何爲、開/滿——照登 V018 取第一枝）；**不坐实四卷同人名**（名面各归
--   各卷）；**不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下；
--   **不重开 V112 传面/V113 书志面/V110 自白面**（互指不引）；**不引 vol286 正文名面**（引用预算——只登账）。
--
-- 诚实边界（这首的边界是「问句本身留着倒序两读，长安的史脸是围城假消息，朋友的名字在四卷题上各归各卷」）：
--   * **框不裁决**：整语倒序也是读法——V018 取了第一枝，本迁移照登其选择；不判哪个对；
--   * **骨架不对称不猜因**：67 标题锚/69 收录锚——差两枚是文库收录方式，只登账；
--   * **名面不并传**：遇/送/寄/贈四题不并成一个人的传记——四卷各归各卷；
--   * **异域不挪**：灞陵四域各归各事——围城不是遇故人的注脚；
--   * KNOWN 零如实记录（第七十例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V113
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 113，不含 114
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-289-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-190','source-quantangshi-189');  -- 空（本迁移补立）
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-289',
--     'source-zizhi-tongjian-events');                                  -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-289-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-289-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-289';                                  -- 8（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-289-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-289-%';  -- 5
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-289'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-289';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-289-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V114_rollback.sql（按 id 全枚举删除；**恰删两枚 source（quantangshi-190+189——本迁移补立）**；
--   ws-t300-289/tongjian-events 系 V018/V015 所立——绝不删；work-t300-289 本体及其 text_line 是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：两枚新建（quantangshi-190 回环页+189 名面卷——多源补立第四例） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-quantangshi-190' AS id, '全唐詩·卷190（維基文庫卷页——快照内为 transclusion 骨架）' AS title, NULL AS author, '全唐詩卷一百九十（维基文库卷页；快照 vol190.txt 2602 chars——67 个==[[标题锚+69 个{{: 收录锚（不对称——只登账不猜因），诗文本体零枚——正文各在独立页上；此卷无卷首小传（韋應物传在 vol186 卷首——见 source-quantangshi-186））' AS edition, 'https://zh.wikisource.org/wiki/全唐詩/卷190' AS url, '御定全唐詩为公有领域古籍；维基文库卷页为整理层（骨架），录入本本身可能需据扫描版校对，核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'POETRY_COLLECTION_VOL' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-quantangshi-189' AS id, '全唐詩·卷189（維基文庫卷页——快照内为 transclusion 骨架）' AS title, NULL AS author, '全唐詩卷一百八十九（维基文库卷页；快照 vol189.txt 2362 chars——69 个==[[标题锚+69 个{{: 收录锚，诗文本体零枚——正文各在独立页上；本迁移只取其送别题锚对一枚（馮著名面——韋集相邻卷）；此卷出爲滁州刺史题面已见 V112 断言（vol189 同名题只登账））' AS edition, 'https://zh.wikisource.org/wiki/全唐詩/卷189' AS url, '御定全唐詩为公有领域古籍；维基文库卷页为整理层（骨架），录入本本身可能需据扫描版校对，核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'POETRY_COLLECTION_VOL' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-289-scene' AS id, 'BACKGROUND' AS entity_type, '289-scene' AS slug, '眼前：问句本身留着倒序两读' AS title, '四层处境背景（阶段 D 第 95 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**整语倒序框第一例**：本页框恰两枚（問客{{另|何爲來|來何爲}}——问句三字整体倒置+單字框{{另|開|滿}}）——剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决——V111/V112/V113 谱系续枚·此页框形最富）；采山因買斧/鬢絲生幾縷 ws恰一余全零诗语零史面断言；**底本回环第五例**：页 ↑卷190 锚入引+fetch 在册恰一行（2602 chars）+67/69 骨架（不对称如实登账不猜因）+本体五针全零断言（V109/V111/V112/V113 后第五张回环纸）；**补立双源 source-quantangshi-190+189（多源补立第四例）**——回滚恰删两枚；**長安两世**：通鑑建中四年朱泚長安假消息面入引（window 建中·只立该段纪年·奉天破矣恰一）·朱泚 tj86/229 内 9 大词登账——围城史脸与遇故人坐标对照不坐实（灞陵 1/9/0/0 异域账）；系年第八十九次判决·零铸造不变量；**馮著名面四卷**：ws2/qts7/tj0/hist0——vol189 送别锚对入引（韋集相邻卷）·vol278 寄锚·vol286 唯一带正文名面（旅行雖別路恰一）只登账不引——四卷名面各归各卷不坐实同人；**互指零重开**：V112 传面域[V112]/V113 书志面域[V113]/V110 自白面域[V110]；署名 PENDING 照登；正文第二引第六十二例零重开；KNOWN 零如实记录第七十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-289-city' AS id, 'BACKGROUND' AS entity_type, '289-city' AS slug, '这条链：底本已是第五张回环纸' AS title, '四层处境背景（阶段 D 第 95 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**整语倒序框第一例**：本页框恰两枚（問客{{另|何爲來|來何爲}}——问句三字整体倒置+單字框{{另|開|滿}}）——剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决——V111/V112/V113 谱系续枚·此页框形最富）；采山因買斧/鬢絲生幾縷 ws恰一余全零诗语零史面断言；**底本回环第五例**：页 ↑卷190 锚入引+fetch 在册恰一行（2602 chars）+67/69 骨架（不对称如实登账不猜因）+本体五针全零断言（V109/V111/V112/V113 后第五张回环纸）；**补立双源 source-quantangshi-190+189（多源补立第四例）**——回滚恰删两枚；**長安两世**：通鑑建中四年朱泚長安假消息面入引（window 建中·只立该段纪年·奉天破矣恰一）·朱泚 tj86/229 内 9 大词登账——围城史脸与遇故人坐标对照不坐实（灞陵 1/9/0/0 异域账）；系年第八十九次判决·零铸造不变量；**馮著名面四卷**：ws2/qts7/tj0/hist0——vol189 送别锚对入引（韋集相邻卷）·vol278 寄锚·vol286 唯一带正文名面（旅行雖別路恰一）只登账不引——四卷名面各归各卷不坐实同人；**互指零重开**：V112 传面域[V112]/V113 书志面域[V113]/V110 自白面域[V110]；署名 PENDING 照登；正文第二引第六十二例零重开；KNOWN 零如实记录第七十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-289-world' AS id, 'BACKGROUND' AS entity_type, '289-world' AS slug, '这座城：围城里有喊假消息的人' AS title, '四层处境背景（阶段 D 第 95 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**整语倒序框第一例**：本页框恰两枚（問客{{另|何爲來|來何爲}}——问句三字整体倒置+單字框{{另|開|滿}}）——剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决——V111/V112/V113 谱系续枚·此页框形最富）；采山因買斧/鬢絲生幾縷 ws恰一余全零诗语零史面断言；**底本回环第五例**：页 ↑卷190 锚入引+fetch 在册恰一行（2602 chars）+67/69 骨架（不对称如实登账不猜因）+本体五针全零断言（V109/V111/V112/V113 后第五张回环纸）；**补立双源 source-quantangshi-190+189（多源补立第四例）**——回滚恰删两枚；**長安两世**：通鑑建中四年朱泚長安假消息面入引（window 建中·只立该段纪年·奉天破矣恰一）·朱泚 tj86/229 内 9 大词登账——围城史脸与遇故人坐标对照不坐实（灞陵 1/9/0/0 异域账）；系年第八十九次判决·零铸造不变量；**馮著名面四卷**：ws2/qts7/tj0/hist0——vol189 送别锚对入引（韋集相邻卷）·vol278 寄锚·vol286 唯一带正文名面（旅行雖別路恰一）只登账不引——四卷名面各归各卷不坐实同人；**互指零重开**：V112 传面域[V112]/V113 书志面域[V113]/V110 自白面域[V110]；署名 PENDING 照登；正文第二引第六十二例零重开；KNOWN 零如实记录第七十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-289-person' AS id, 'BACKGROUND' AS entity_type, '289-person' AS slug, '这个人：名字在四卷题上，各归各卷' AS title, '四层处境背景（阶段 D 第 95 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**整语倒序框第一例**：本页框恰两枚（問客{{另|何爲來|來何爲}}——问句三字整体倒置+單字框{{另|開|滿}}）——剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决——V111/V112/V113 谱系续枚·此页框形最富）；采山因買斧/鬢絲生幾縷 ws恰一余全零诗语零史面断言；**底本回环第五例**：页 ↑卷190 锚入引+fetch 在册恰一行（2602 chars）+67/69 骨架（不对称如实登账不猜因）+本体五针全零断言（V109/V111/V112/V113 后第五张回环纸）；**补立双源 source-quantangshi-190+189（多源补立第四例）**——回滚恰删两枚；**長安两世**：通鑑建中四年朱泚長安假消息面入引（window 建中·只立该段纪年·奉天破矣恰一）·朱泚 tj86/229 内 9 大词登账——围城史脸与遇故人坐标对照不坐实（灞陵 1/9/0/0 异域账）；系年第八十九次判决·零铸造不变量；**馮著名面四卷**：ws2/qts7/tj0/hist0——vol189 送别锚对入引（韋集相邻卷）·vol278 寄锚·vol286 唯一带正文名面（旅行雖別路恰一）只登账不引——四卷名面各归各卷不坐实同人；**互指零重开**：V112 传面域[V112]/V113 书志面域[V113]/V110 自白面域[V110]；署名 PENDING 照登；正文第二引第六十二例零重开；KNOWN 零如实记录第七十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-289-scene' AS id, 'bg-289-scene' AS subject_id, 'context' AS property_key, '双框择枝：框恰两枚（整语倒序「何爲來/來何爲」+单字「開/滿」）+剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决——倒序也是读法）；采山因買斧/鬢絲生幾縷 ws恰一余全零诗语断言；V018 句读式零重开——正文第二引第六十二例；八行律诗 2/2/2/2' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-289-city' AS id, 'bg-289-city' AS subject_id, 'context' AS property_key, '底本回环第五例：页 ↑卷190 锚恰一入引+fetch 在册恰一行+卷190 67/69 骨架（不对称如实登账）+本体五针全零断言（{{:指回选本页——V109/V111/V112/V113 后第五张）；补立双源 source-quantangshi-190+189（多源补立第四例）——回滚恰删两枚其余零删除' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-289-world' AS id, 'bg-289-world' AS subject_id, 'context' AS property_key, '長安两世坐标判例：通鑑建中四年朱泚長安假消息面入引（window 建中·只立该段纪年——奉天破矣喊话恰一）；朱泚 tj86/229 内 9 大词登账；坐标对照不坐实；灞陵 1/9/0/0 异域账；系年第八十九次判决·零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-289-person' AS id, 'bg-289-person' AS subject_id, 'context' AS property_key, '馮著名面四卷人名网络判例：馮著 ws2/qts7/tj0/hist0 断言——vol189 送别锚对恰一入引（韋集相邻卷）·vol278 寄锚恰一·vol286 贈面唯一带正文（==[[×1/{{:×0+旅行雖別路恰一）只登账不引；四卷名面各归各卷不坐实同人；署名 PENDING 照登；互指零重开（V112[V112]/V113[V113]/V110[V110]）；KNOWN 零如实记录第七十例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-289-scene' AS subject_id, 'context' AS property_key, 'claim-bg-289-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-289-city' AS subject_id, 'context' AS property_key, 'claim-bg-289-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-289-world' AS subject_id, 'context' AS property_key, 'claim-bg-289-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-289-person' AS subject_id, 'context' AS property_key, 'claim-bg-289-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-289-scene' AS id, 'work-t300-289' AS work_id, 'SCENE' AS layer, '**整语倒序框第一例**：本页 <poem> 校记框**恰两枚**断言——「問客{{另|何爲來|來何爲}}」是**整语倒序**两读（问句三字整体倒置——V111 单框/V112 三框/V113 首行框之后第四框页，此页框形最富）+「{{另|開|滿}}」单字框；V018 存储「問客何爲來」「花正開」——剥框取第一枝后拆半==存储八行逐字全同断言（照登不裁决——倒序也是读法）；「采山因買斧」「鬢絲生幾縷」ws 恰一/余域全零断言——诗语零史面；V018 句读式在册零重开不碰——**正文第二引第六十二例**。八行律诗形制 **2/2/2/2**' AS body_text, 'PRIMARY' AS audience, 'claim-bg-289-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-289-city' AS id, 'work-t300-289' AS work_id, 'CITY' AS layer, '**底本回环第五例**：页注自书 ↑[[全唐詩/卷190#長安遇馮著|全唐詩·卷190]] 恰一入引断言；卷190 在册（fetch 恰一行 2602 chars——链在且卷在）但为 67/69 骨架断言（不对称——如实登账不猜因）+本体五针（客從東方來/衣上灞陵雨/采山因買斧/鬢絲生幾縷/冥冥花正）全零断言：{{:長安遇馮著}} 指回的就是选本页指上去的那张纸（V109 115/V111 147/V112 193/V113 191 之后**第五张回环纸**——题锚+收录锚对入引）；**补立双源 source-quantangshi-190+189（多源补立第四例）**——回滚恰删这两枚，其余复用源零删除断言' AS body_text, 'JUNIOR' AS audience, 'claim-bg-289-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-289-world' AS id, 'work-t300-289' AS work_id, 'WORLD' AS layer, '**長安两世（坐标判例）**：诗题写在長安——遇故人于客中。通鑑建中四年「朱泚至長安，但為城守之計，時遣人自城外來，周走呼曰：「奉天破矣！」」入引断言（window 建中断言·各恰一断言·只立该段纪年——長安的史脸是**围城里的假消息**）；大词只登账：朱泚 tj86/tj-229 内 9 见断言；**坐标对照不坐实**：朱泚的長安不是遇故人的注脚——灞陵 ws1/qts9/tj0/hist0 断言（雨中的灞陵只活在诗集里，四域各归各事不挪不并）。系年第八十九次判决：本诗零窗口立年——假消息面只立该段纪年，诗不借——**零铸造不变量**' AS body_text, 'SENIOR' AS audience, 'claim-bg-289-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-289-person' AS id, 'work-t300-289' AS work_id, 'PERSON' AS layer, '**馮著名面四卷（人名网络判例）+不坐实同人**：馮著三字全库 ws2/qts7/tj0/hist0 断言——qts 四卷题锚：vol189《送馮著受李廣州署爲錄事》（**韋集相邻卷的送别题**——锚对恰一入引断言）、vol190（本诗所入卷）、vol278《秋夜寄馮著作》锚对恰一、vol286《客行贈馮著》**唯一带正文的名面**（==[[×1/{{:×0+正文首句旅行雖別路恰一断言——只登账不引，引用预算）；**四卷名面各归各卷不坐实同人**——遇、送、寄、贈四个题目不并成一个人的传记；署名 person-tang-wei-yingwu V018 已立 PENDING 照登零重开断言；**互指零重开**：V112 传面域[V112]/V113 书志面域[V113]/V110 自白面域[V110] 各零重开断言。KNOWN 零如实记录第七十例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-289-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 双框八行面；CITY ↑锚面+卷190 锚对；WORLD 假消息面；PERSON 卷189 送别锚对） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-289-scene' AS claim_id, 'source-ws-t300-289' AS source_id, '选本页 <poem> 八行标点面（双框——「問客{{另|何爲來|來何爲}}」整语倒序框+「{{另|開|滿}}」单字框——双框判例硬卡；剥框拆半==存储八行断言在生成段；页源 V018 已立——复用零新建）' AS locator, '<poem>
客從東方來，衣上灞陵雨。
問客{{另|何爲來|來何爲}}，采山因買斧。
冥冥花正{{另|開|滿}}，颺颺燕新乳。
昨別今已春，鬢絲生幾縷。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-289-city' AS claim_id, 'source-ws-t300-289' AS source_id, '页注 ↑底本锚面（↑[[全唐詩/卷190#長安遇馮著|全唐詩·卷190]]——链在且卷在自证恰一；fetch 恰一行与67/69 骨架+本体零枚账在生成段）' AS locator, '↑ [[全唐詩/卷190#長安遇馮著|全唐詩·卷190]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-289-city' AS claim_id, 'source-quantangshi-190' AS source_id, '卷190 题锚+收录锚对（==[[長安遇馮著]]==+{{:長安遇馮著}}——回环另一头恰一；骨架 67/69 不对称断言在生成段；本源本迁移补立——多源补立第四例之一）' AS locator, '==[[長安遇馮著]]==
{{:長安遇馮著}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-289-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑建中四年 朱泚長安假消息面（「朱泚至長安」+周走呼「奉天破矣！」——围城史脸恰一；window 建中断言·只立该段纪年；朱泚 tj86 大词只登账断言在生成段；与诗的遇故人只作坐标对照不坐实断言；本源 V015 已立——复用零新建）' AS locator, '朱泚至長安，但為城守之計，時遣人自城外來，周走呼曰：「奉天破矣！」' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-289-person' AS claim_id, 'source-quantangshi-189' AS source_id, '卷189 送别题锚对（==[[送馮著受李廣州署爲錄事]]==+收录锚——韋集相邻卷的馮著名面恰一；馮著四卷名面账（189/190/278/286）断言在生成段；278/286 两面只登账不引——引用预算；本源本迁移补立——多源补立第四例之二）' AS locator, '==[[送馮著受李廣州署爲錄事]]==
{{:送馮著受李廣州署爲錄事}}' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（八行律诗 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-289-scene' AS background_id, 'text-work-t300-289-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-289-scene' AS background_id, 'text-work-t300-289-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-289-city' AS background_id, 'text-work-t300-289-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-289-city' AS background_id, 'text-work-t300-289-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-289-world' AS background_id, 'text-work-t300-289-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-289-world' AS background_id, 'text-work-t300-289-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-289-person' AS background_id, 'text-work-t300-289-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-289-person' AS background_id, 'text-work-t300-289-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 114, 'The "Meeting Feng Zhu in Changan" (work-t300-289, Wei Yingwu) background layers (stage-D poem 95; eight-line regulated verse, bgline 2/2/2/2). Dating verdict eighty-ninth: zero windows for the poem — the siege face carries only its own segment-year, the poem borrows none — zero minting. FIRST INVERTED-PHRASE FRAME: this page has exactly two collation frames (asserted) — the question itself offered reversed as a whole (何爲來/來何爲) plus one single-character frame (開/滿); V018 stored the first branch of each and strip-and-split is byte-identical to all eight stored lines; registered, not adjudicated: the inversion is a reading too. THE CIRCLE, FIFTH TIME: the page points up to juan-190, present in the snapshot (one fetch line, 2602 chars) yet a 67/69 transclusion skeleton — asymmetry ledgered as-is, cause unguessed — with zero body tokens (five needles asserted); {{:長安遇馮著}} points back at the page that points up. Two new sources enthroned (fourth multi-source instance); rollback deletes exactly both. CHANGAN, TWO WORLDS: in 建中 4 Zhu Ci holds the city and sends men shouting outside the walls that Fengtian has fallen (window, quoted, only that segment dated — the capital''s historical face is disinformation under siege; Zhu Ci 86 times in the Tongjian, 9 within this scroll, ledgered only); coordinates side by side, never glued; 灞陵 1/9/0/0 stays a poem-word. FENG ZHU, FOUR VOLUMES (name-network precedent): the name appears 2/7/0/0 across four volume title-anchors — a farewell in Wei''s own adjacent juan-189 (anchor pair quoted), a night-thought in juan-278, and a gift-poem in juan-286 that is the only name-face carrying body text (exactly once, ledgered, not quoted — citation budget); four titles are never merged into one biography. Cross-pointed, never reopened: V112 [V112], V113 colophon [V113], V110 self-confession [V110]. Person node PENDING since V018. Body use-ceiling sixty-second. KNOWN zero honestly recorded (seventieth instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 114);
COMMIT;
