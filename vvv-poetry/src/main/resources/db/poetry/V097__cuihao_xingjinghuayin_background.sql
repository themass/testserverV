-- V097：崔顥《行經華陰》(work-t300-153) 四层背景（阶段 D 第 78 首·采集失败只登账与本传锚在面）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052、V053、V055–V096 已执行
--       （work-t300-153 与其 text-work-t300-153-ws 八行（version_code=ws-raw——V018 立此诗正文走
--       **选本页路**：维基文库页面 行經華陰，底本 全唐詩；存储八行=选本 json 四联=**剥主文后的页面
--       诗面**逐字全同（生成断言——校记两枚异形：页面句 {{另|}} 恰一枚「漢{{另|畤|時}}平」+ title 行
--       {{*|一作山}} 恰一枚——V093 单枚最小形态第三枚+一作变题域空首引）；claim-t300-153-text 之 KNOWN
--       句读式「岧嶤太華俯咸京，……無如此處學長生。」在册零重开不碰；source-ws-t300-153（V018 立）、
--       source-zizhi-tongjian-events（V015 立）、source-jiutangshu-wenyuan（V016 立——本传娶妻面之本）、
--       source-xintangshu-wenyi（V016 立——附伝娶妻面之本）都是既有行——**本迁移恰零枚新建 source
--       （V083 同型第八枚）**——audit 断言本文件零 poetry_source INSERT、回滚零 source 删除；
--       person-tang-cui-hao（V018 挂名 LIKELY）；判例在册句（V018 诸首句读式、V016 崔顥传首诸面、
--       V024 西川不救面、V029 宋之問诸面、V031/V038 名位圈两面、V033「文章李益」辨面、V090–V096
--       岑面/寒食窗/卢纶传面/张九齡窗/泊秦淮窗/高適寄面——只对照不重开）。
--
-- 数据源（可复现）：emit_v097.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/行經華陰.txt（<poem> 联名面存原样·句校 {{另|}} 恰一枚+一作题校 {{*|}} 恰一枚；剥主文后
--   与存储/json 逐字全同；异读「漢時平」「行經華山」全快照四域全零；页头无「| times」行断言（异形制
--   ——times 101 页闭域不含此页）；notes 行 {{Textquality|75%}}+↑ 回指卷130；category 两行——两行块
--   32 页闭域/七言律詩 38 页闭域）；**《全唐詩》快照无卷130**（vol130.txt 缺面断言——**采集失败只登账
--   判例第一枚**：fetch.log「全唐詩/卷130: 全唐詩/卷130」×2+「卷130: FAILED both name forms」×1 在册
--   断言只登记；题面簇 qts=0 断言——底本卷面不存在即引无可引）+选本 json（第 153 首——題/作者面；
--   四联=存储拆联断言）+V018 存储面重建（八行=json=剥记页面诗面断言）+通鑑 75 卷（**两通鉴窗口**：
--   tj-195 貞觀「出元方為華陰令」全快照恰一·域空首引·窗口断言；tj-215 天寶「發馮翊、華陰民夫築會昌城」
--   全快照恰一·域空首引·窗口断言；華陰其余十面只登拆账；太華一面只登；「華陰」tj12/hist6/qts14/ws2
--   拆账断言；「崔顥」tj=0 零名断言）+史部 14 文件（**本传锚在面断言**：jts-卷190下「=崔顥=」恰一——
--   高適「自有傳」在别卷的 V096 对偶面；传首「崔顥者，登進士第。」等 V016 已引只对照；**娶妻行为面
--   入引**：jts「及遊京師，娶妻擇有貎者，稍不惬意即去之，前後數四。」全hist恰一·域空首引；xts-卷203
--   附伝锚「===附 崔顥===」+娶妻面「娶妻惟擇美者，俄又棄之，凡四五娶。」各全hist恰一·域空首引——
--   两史异辞并登不裁决；名位圈 jts V031/V038 面+xts「同知名者…皆位不顯。」V038 面只对照不重开；
--   xts-166 門下面/qss-03 鎻子甲面只登不引）+全唐詩负证（净句八针全零；异读全零）+既有迁移引文域逐句
--   查重——在册零重开、复用源在册前提全部生成时断言。**系年第七十二次判决**：两通鉴窗口只立该段纪年
--   （县它事与诗人无一字相连）——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（PERSON 双源行为面：本传娶妻+附伝娶妻）+
--   4 background_line（七律八行 **2/2/2/2**：scene→1,2 city→3,4 world→5,6 person→7,8，
--   绑 text-work-t300-153-ws 的 8 行）+ 恰零枚新建 source（复用四枚）+ 不碰 poetry_text_line。
-- 不做：**不新建任何 source**（audit 断言零枚、回滚零 source 删除）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「底本卷面采集失败、通鑑无其人、两史娶妻异辞」）：
--   * **采集失败只登账**：卷130 不在快照——底本面引无可引，只登 fetch.log 凭证；notes↑ 回指链照登
--     （页面声称的底本与本地可得性之间的裂缝照实记账，不假装底本在）；
--   * **校记两枚只登两式**：主文入存储（V018 已择「畤」）、一作题只入题面（存储题面仍是「行經華陰」）、
--     两异读全快照零面——不裁决谁「更对」；
--   * **类目即类目**：两行块/七言律詩闭域是整理者动作——不升格（V048）；
--   * **两通鉴窗口只立该段纪年**：貞觀出令/天寶築城——该县它事，与诗人经县无一字相连；崔顥通鑑零名
--     ——不假装史书有此人此事；
--   * **本传锚在面**：锚恰一、传首 V016 已占——本迁移只取两行为面；两史娶妻记载异辞并登不裁决；
--     名位圈面只对照；xts-166/qss-03 无源即不引；
--   * 「通鑑无名/净句全零/异读全零」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第五十三例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V042/V047–V049/V052/V053/V055–V096
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 96，不含 97
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-153-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-153','source-zizhi-tongjian-events',
--          'source-jiutangshu-wenyuan','source-xintangshu-wenyi');      -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-153-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-153-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-153';                                  -- 4（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-153-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id IN ('source-jiutangshu-wenyuan',
--          'source-xintangshu-wenyi');                                  -- 各恰 1（V016 立——未增）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-153'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-153';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-153-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V097_rollback.sql（按 id 全枚举删除；**零 source 删除**——本迁移零新建；
--   ws-t300-153 系 V018 所立、tongjian-events 系 V015 所立、jiutangshu-wenyuan/xintangshu-wenyi
--   系 V016 所立——绝不删；work-t300-153 本体与其 text_line 8 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-153-scene' AS id, 'BACKGROUND' AS entity_type, '153-scene' AS slug, '眼前：八行经县与两枚校记' AS title, '四层处境背景（阶段 D 第 78 首·七律八行 **2/2/2/2**——V090/V093/V094/V096 同形制谱系）；史实句均有逐字引证；系年第七十二次判决（两通鉴窗口只立该段纪年——貞觀出令/天寶築城——皆该县它事与诗人经县无一字相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第八枚）**——复用四枚（ws-t300-153 V018 立/tongjian-events V015 立/jiutangshu-wenyuan V016 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记两枚异形（V093 单枚最小形态第三枚）**（句 {{另|畤|時}} 恰一枚·title {{*|一作山}} 恰一枚一作变体域空首引·剥主文后页面诗面=存储=json 四联逐字全同·异读「漢時平」「行經華山」全快照四域全零）；**净句八针三库全零**（全零制——卷面缺席更无句面）；**采集失败只登账（判例第一枚）**（vol130 不在快照·fetch.log 尝试行×2+失败行×1 在册断言·notes↑ 回指底本卷面不存在——题面簇 qts0/ws2/tj0/hist0 拆账）；页头无 times 行断言（header 异形制·101 页闭域不含此页）；category 两行块 32 页/七律 38 页闭域（整理者动作不升格 V048）；**两通鉴窗口**（tj-195 貞觀「出元方為華陰令」+tj-215 天寶「發馮翊、華陰民夫築會昌城」——各恰一·域空首引·華陰 tj12/hist6/qts14/ws2 拆账·其余十面只登·太華一面只登·**崔顥通鑑零名**（tj=0·与 V096 高適 tj5 对照））；**本传锚在面（V096 零锚对偶面）**（jts-190下「=崔顥=」锚恰一断言·传首 V016 已占只对照·入引 jts 娶妻面+xts-203 附伝锚+娶妻面（两史异辞并登不裁决）·名位圈两面 V031/V038 已引只对照·xts-166/qss-03 只登不引·V018 署名 LIKELY 零重开）；正文第二引第四十五例零重开；KNOWN 零如实记录第五十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-153-city' AS id, 'BACKGROUND' AS entity_type, '153-city' AS slug, '这座城：底本卷面采集失败' AS title, '四层处境背景（阶段 D 第 78 首·七律八行 **2/2/2/2**——V090/V093/V094/V096 同形制谱系）；史实句均有逐字引证；系年第七十二次判决（两通鉴窗口只立该段纪年——貞觀出令/天寶築城——皆该县它事与诗人经县无一字相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第八枚）**——复用四枚（ws-t300-153 V018 立/tongjian-events V015 立/jiutangshu-wenyuan V016 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记两枚异形（V093 单枚最小形态第三枚）**（句 {{另|畤|時}} 恰一枚·title {{*|一作山}} 恰一枚一作变体域空首引·剥主文后页面诗面=存储=json 四联逐字全同·异读「漢時平」「行經華山」全快照四域全零）；**净句八针三库全零**（全零制——卷面缺席更无句面）；**采集失败只登账（判例第一枚）**（vol130 不在快照·fetch.log 尝试行×2+失败行×1 在册断言·notes↑ 回指底本卷面不存在——题面簇 qts0/ws2/tj0/hist0 拆账）；页头无 times 行断言（header 异形制·101 页闭域不含此页）；category 两行块 32 页/七律 38 页闭域（整理者动作不升格 V048）；**两通鉴窗口**（tj-195 貞觀「出元方為華陰令」+tj-215 天寶「發馮翊、華陰民夫築會昌城」——各恰一·域空首引·華陰 tj12/hist6/qts14/ws2 拆账·其余十面只登·太華一面只登·**崔顥通鑑零名**（tj=0·与 V096 高適 tj5 对照））；**本传锚在面（V096 零锚对偶面）**（jts-190下「=崔顥=」锚恰一断言·传首 V016 已占只对照·入引 jts 娶妻面+xts-203 附伝锚+娶妻面（两史异辞并登不裁决）·名位圈两面 V031/V038 已引只对照·xts-166/qss-03 只登不引·V018 署名 LIKELY 零重开）；正文第二引第四十五例零重开；KNOWN 零如实记录第五十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-153-world' AS id, 'BACKGROUND' AS entity_type, '153-world' AS slug, '这个天下：华阴县两朝面' AS title, '四层处境背景（阶段 D 第 78 首·七律八行 **2/2/2/2**——V090/V093/V094/V096 同形制谱系）；史实句均有逐字引证；系年第七十二次判决（两通鉴窗口只立该段纪年——貞觀出令/天寶築城——皆该县它事与诗人经县无一字相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第八枚）**——复用四枚（ws-t300-153 V018 立/tongjian-events V015 立/jiutangshu-wenyuan V016 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记两枚异形（V093 单枚最小形态第三枚）**（句 {{另|畤|時}} 恰一枚·title {{*|一作山}} 恰一枚一作变体域空首引·剥主文后页面诗面=存储=json 四联逐字全同·异读「漢時平」「行經華山」全快照四域全零）；**净句八针三库全零**（全零制——卷面缺席更无句面）；**采集失败只登账（判例第一枚）**（vol130 不在快照·fetch.log 尝试行×2+失败行×1 在册断言·notes↑ 回指底本卷面不存在——题面簇 qts0/ws2/tj0/hist0 拆账）；页头无 times 行断言（header 异形制·101 页闭域不含此页）；category 两行块 32 页/七律 38 页闭域（整理者动作不升格 V048）；**两通鉴窗口**（tj-195 貞觀「出元方為華陰令」+tj-215 天寶「發馮翊、華陰民夫築會昌城」——各恰一·域空首引·華陰 tj12/hist6/qts14/ws2 拆账·其余十面只登·太華一面只登·**崔顥通鑑零名**（tj=0·与 V096 高適 tj5 对照））；**本传锚在面（V096 零锚对偶面）**（jts-190下「=崔顥=」锚恰一断言·传首 V016 已占只对照·入引 jts 娶妻面+xts-203 附伝锚+娶妻面（两史异辞并登不裁决）·名位圈两面 V031/V038 已引只对照·xts-166/qss-03 只登不引·V018 署名 LIKELY 零重开）；正文第二引第四十五例零重开；KNOWN 零如实记录第五十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-153-person' AS id, 'BACKGROUND' AS entity_type, '153-person' AS slug, '这个人：有本传锚的行为面' AS title, '四层处境背景（阶段 D 第 78 首·七律八行 **2/2/2/2**——V090/V093/V094/V096 同形制谱系）；史实句均有逐字引证；系年第七十二次判决（两通鉴窗口只立该段纪年——貞觀出令/天寶築城——皆该县它事与诗人经县无一字相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第八枚）**——复用四枚（ws-t300-153 V018 立/tongjian-events V015 立/jiutangshu-wenyuan V016 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记两枚异形（V093 单枚最小形态第三枚）**（句 {{另|畤|時}} 恰一枚·title {{*|一作山}} 恰一枚一作变体域空首引·剥主文后页面诗面=存储=json 四联逐字全同·异读「漢時平」「行經華山」全快照四域全零）；**净句八针三库全零**（全零制——卷面缺席更无句面）；**采集失败只登账（判例第一枚）**（vol130 不在快照·fetch.log 尝试行×2+失败行×1 在册断言·notes↑ 回指底本卷面不存在——题面簇 qts0/ws2/tj0/hist0 拆账）；页头无 times 行断言（header 异形制·101 页闭域不含此页）；category 两行块 32 页/七律 38 页闭域（整理者动作不升格 V048）；**两通鉴窗口**（tj-195 貞觀「出元方為華陰令」+tj-215 天寶「發馮翊、華陰民夫築會昌城」——各恰一·域空首引·華陰 tj12/hist6/qts14/ws2 拆账·其余十面只登·太華一面只登·**崔顥通鑑零名**（tj=0·与 V096 高適 tj5 对照））；**本传锚在面（V096 零锚对偶面）**（jts-190下「=崔顥=」锚恰一断言·传首 V016 已占只对照·入引 jts 娶妻面+xts-203 附伝锚+娶妻面（两史异辞并登不裁决）·名位圈两面 V031/V038 已引只对照·xts-166/qss-03 只登不引·V018 署名 LIKELY 零重开）；正文第二引第四十五例零重开；KNOWN 零如实记录第五十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-153-scene' AS id, 'bg-153-scene' AS subject_id, 'context' AS property_key, '校记两枚异形（V093 单枚最小形态第三枚）：页面 {{另|}} 恰一枚断言（三联「驛樹西連漢{{另|畤|時}}平」）+title 行 {{*|一作山}} 恰一枚断言（一作变题域空首引）；剥主文后页面诗面=存储八行=选本 json 四联逐字全同断言（生成段）；异读「漢時平」「行經華山」全快照四域全零断言；净句八针三库全零断言（全零制）；正文第二引第四十五例零重开（V018 句读式不重开断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-153-city' AS id, 'bg-153-city' AS subject_id, 'context' AS property_key, '采集失败只登账（判例第一枚）：vol130.txt 不在快照断言+fetch.log 尝试行×2/失败行×1 在册断言（只登记不入引）；notes↑ 回指底本卷面不存在于快照——题面簇 qts0/ws2/tj0/hist0 拆账断言；页头无 times 行断言（header 异形制——101 页闭域不含此页）；notes 行 Textquality|75%（162 页闭域）；category 两行（32 页/38 页闭域断言——整理者动作不升格 V048）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-153-world' AS id, 'bg-153-world' AS subject_id, 'context' AS property_key, '**两通鉴窗口**：W1 tj-195 貞觀韋元方出令華陰面（全快照恰一·域空首引·窗口断言）+ W2 tj-215 天寶發馮翊華陰民夫築會昌城（全快照恰一·域空首引·窗口断言）；「華陰」tj12/hist6/qts14/ws2 拆账断言（其余十面只登不引）+「太華」tj1 面只登断言；「崔顥」通鑑零名断言（tj=0——高適对照面）；系年第七十二次判决两窗口只立该段纪年（县它事与诗人无一字相连）——零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-153-person' AS id, 'bg-153-person' AS subject_id, 'context' AS property_key, '**本传锚在面（V096 零锚对偶面）**：jts-190下「=崔顥=」锚恰一断言（崔顥传即在文苑下集群面内）；传首诸面 V016 已引只对照不重开（域占）；入引两行为面：jts 本传娶妻面（全hist恰一·域空首引）+ xts-203 附伝锚+娶妻面（各全hist恰一·域空首引——两史异辞并登不裁决）；名位圈两面 V031/V038 已引只对照（域占）；xts-166/qss-03 面只登不引（无源即不引）；V018 署名 LIKELY 零重开；**恰零枚新建 source（V083 同型第八枚）**——复用 ws-t300-153/tongjian-events/jiutangshu-wenyuan/xintangshu-wenyi 四枚——audit 零 INSERT/回滚零 source 删除；KNOWN 零如实记录第五十三例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-153-scene' AS subject_id, 'context' AS property_key, 'claim-bg-153-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-153-city' AS subject_id, 'context' AS property_key, 'claim-bg-153-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-153-world' AS subject_id, 'context' AS property_key, 'claim-bg-153-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-153-person' AS subject_id, 'context' AS property_key, 'claim-bg-153-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-153-scene' AS id, 'work-t300-153' AS work_id, 'SCENE' AS layer, '**校记两枚异形（V093 单枚最小形态第三枚）**：页面 {{另|}} **恰一枚**断言——三联「驛樹西連漢{{另|畤|時}}平」；另 title 行 {{*|一作山}} **恰一枚**断言（一作变题——题面变体异形·域空首引）；剥主文（「畤」）后页面诗面=V018 存储八行=选本 json 四联**逐字全同**断言（生成段）；异读「漢時平」「行經華山」全快照四域**全零**断言。净句八针通鑑/史部/全唐詩**全零**断言——连底本卷面都不在快照，更无句面（全零制）。**正文第二引第四十五例**：V018 句读式「岧嶤太華俯咸京，……無如此處學長生。」一引在先零重开硬断言——本迁移引存原样面（两枚校记原样在面内），句读式不再入引。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-153-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-153-city' AS id, 'work-t300-153' AS work_id, 'CITY' AS layer, '**采集失败只登账（判例第一枚）**：《全唐詩》卷130 **不在快照**断言——vol130.txt 缺面；fetch.log 两次尝试行「全唐詩/卷130: 全唐詩/卷130」×2+失败行「卷130: FAILED both name forms」×1在册断言（只登记不入引）。页面 notes↑「全唐詩·卷130」回指的底本卷面在快照不存在——题面簇 qts=0/ws=2（title 行+notes 回指链）/tj=hist=0 拆账断言（与 V096 卷面在而只转录不成对照）。页头无「| times」行断言（header 异形制面——含 section/previous/next 字段；times 101 页闭域不含此页）；notes 行 {{Textquality|75%}}（162 页闭域）；category 两行（两行块 32 页/七言律詩 38 页闭域断言——整理者动作不升格 V048）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-153-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-153-world' AS id, 'work-t300-153' AS work_id, 'WORLD' AS layer, '**两通鉴窗口（该县两朝面）**：W1 tj-195 貞觀「出元方為華陰令」（韋元方出令面——全快照恰一·域空首引·窗口断言）；W2 tj-215 天寶「發馮翊、華陰民夫築會昌城」（築城面——全快照恰一·域空首引·窗口断言）。「華陰」tj12/hist6/qts14/ws2 拆账断言——其余十面（潼關敗後棄郡走/勿取華陰之議/克華陰/楊綰選才疏/晚唐四縣面）只登不引；「太華」tj1 面（冊太華公主）只登不引。**「崔顥」通鑑零名**断言（tj=0——与 V096 高適 tj5 成对照：诗行经其县，通鑑不载其人）。**系年第七十二次判决**：两窗口只立该段纪年（貞觀出令/天寶築城——皆该县它事，与诗人经县无一字相连）——**零铸造不变量**——不主张本诗作于任何年。' AS body_text, 'SENIOR' AS audience, 'claim-bg-153-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-153-person' AS id, 'work-t300-153' AS work_id, 'PERSON' AS layer, '**本传锚在面（V096 零锚对偶面）**：jts-190下「=崔顥=」锚**恰一**断言——崔顥是快照里有本传锚的人（高適「自有傳」在别卷，崔顥传即在文苑下卷集群面内）；传首「崔顥者，登進士第。」「有俊才無士行」等 V016 已引只对照不重开断言（域占）。入引两面皆**行为面**：①旧唐書本传娶妻面「及遊京師，娶妻擇有貎者，稍不惬意即去之，前後數四。」（全hist恰一·域空首引）；②新唐書卷203 附伝锚「===附 崔顥===」+娶妻面「娶妻惟擇美者，俄又棄之，凡四五娶。」（各全hist恰一·域空首引——两史娶妻记载异辞并登不裁决）。名位圈两面（jts「文士知名者」V031/V038、xts「同知名者…皆位不顯」V038）只对照不重开断言；xts-166 門下面/qss-03 鎻子甲面只登不引（无源即不引）。V018 署名 claim 挂 LIKELY 零重开。**恰零枚新建 source（V083 同型第八枚）**——复用四枚：source-ws-t300-153（V018 立）/source-zizhi-tongjian-events（V015 立）/source-jiutangshu-wenyuan（V016 立——本传娶妻面之本）/source-xintangshu-wenyi（V016 立——附伝娶妻面之本）；audit 断言本文件零 source INSERT、回滚零 source 删除。**KNOWN 零如实记录第五十三例**（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-153-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（PERSON 双源行为面：本传娶妻+附伝娶妻） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-153-scene' AS claim_id, 'source-ws-t300-153' AS source_id, '选本页 <poem> 联名面存原样（句校记一枚原样在面内——**单枚句校+一作题校两枚异形**记账在生成段；V018 句读式零重开不碰；此页源 V018 已立——复用零新建）' AS locator, '<poem>
岧嶤太華俯咸京，天外三峰削不成。
武帝祠前雲欲散，仙人掌上雨初晴。
河山北枕秦關險，驛樹西連漢{{另|畤|時}}平。
借問路傍名利客，無如此處學長生。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-153-city' AS claim_id, 'source-ws-t300-153' AS source_id, '页头（title 行含 {{*|一作山}} 一作变体整行域空首引/无 times 行断言/notes 行 {{Textquality|75%}}+↑ 回指卷130——该卷面采集失败不在快照——整行域空首引）+category 两行（两行块 32 页/七言律詩 38 页闭域断言——整理者动作非史料声明、不升格 V048；fetch.log 尝试/失败行在册拆账断言在生成段——采集失败只登账 ledgered not quoted）' AS locator, '{{header
| title    = 行經華陰{{*|一作山}}
| section  = 
| author   = 崔顥
| previous =
| next     =
| notes    = {{Textquality|75%}}↑ [[全唐詩/卷130#行經華陰|全唐詩·卷130]]……[[Category:唐詩]]
[[Category:七言律詩]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-153-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '两通鉴窗口：貞觀華陰令面（tj-195·全快照恰一·域空首引·窗口断言）……天寶築會昌城面（tj-215·全快照恰一·域空首引·窗口断言）；華陰十面只登拆账+太華一面只登；崔顥通鑑零名；零铸造不变量' AS locator, '出元方為華陰令……發馮翊、華陰民夫築會昌城' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-153-person' AS claim_id, 'source-jiutangshu-wenyuan' AS source_id, '旧唐書卷190下 崔顥本传娶妻行为面（本传锚「=崔顥=」恰一断言——V096 零锚对偶面+行为面全hist恰一·域空首引；传首诸面 V016 已占只对照不取）；本源 V016 已立——复用零新建' AS locator, '及遊京師，娶妻擇有貎者，稍不惬意即去之，前後數四。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-153-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, '新唐書卷203 孟浩然传下附崔顥锚+娶妻行为面（各全hist恰一·域空首引——与旧唐書娶妻记载异辞并登不裁决）；本源 V016 已立——复用零新建' AS locator, '===附 崔顥===……娶妻惟擇美者，俄又棄之，凡四五娶。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七律八行 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-153-scene' AS background_id, 'text-work-t300-153-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-153-scene' AS background_id, 'text-work-t300-153-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-153-city' AS background_id, 'text-work-t300-153-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-153-city' AS background_id, 'text-work-t300-153-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-153-world' AS background_id, 'text-work-t300-153-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-153-world' AS background_id, 'text-work-t300-153-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-153-person' AS background_id, 'text-work-t300-153-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-153-person' AS background_id, 'text-work-t300-153-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 97, 'Cui Hao''s "Passing Through Huayin" (work-t300-153) background layers (stage-D poem 78; seven-character regulated verse, eight lines, bgline mapping 2/2/2/2 — same lineage as V090/V093/V094/V096). Dating verdict seventy-second: the two Tongjian windows establish only their own segments'' chronology (Zhenguan — Wei Yuanfang demoted to be Huayin magistrate; Tianbao — conscripting Huayin laborers to build Huichang city) — the county''s other affairs, not one word connecting them to the poet passing through — zero minting, no claim about the poem''s date. NEW SOURCE, exactly ZERO: eighth zero-new-source migration of the V083 type — four reused: source-ws-t300-153 (V018), source-zizhi-tongjian-events (V015), source-jiutangshu-wenyuan (V016), source-xintangshu-wenyi (V016); audit asserts zero poetry_source INSERT / zero source deletions. TWO COLLATION MARKERS, TWO SHAPES (third instance of V093''s minimal form): exactly one line-marker {{另|}} ("漢{{另|畤|時}}平") plus exactly one title-marker {{*|}} ("一作山", an alternative title — quoted for the first time in domain); stripped to the main reading, the page poem face = V018 stored lines = selection-json couplets byte-identical; both variant readings ("漢時平", "行經華山") appear zero times snapshot-wide. FETCH FAILURE, LEDGERED (first instance of a new precedent): the Quanshi volume 130 face is NOT in the snapshot — fetch.log''s two attempt lines and one "FAILED both name forms" line are asserted and registered only; the base-edition face the page''s notes-pointing refers to does not exist locally (title cluster qts=0/ws=2/tj=0/hist=0). The 8 net-sentence needles are zero across all three corpora. PERSON: Gao Shi in V096 had no biography anchor in the snapshot — Cui Hao DOES ("=崔顥=" exactly once, in JTS 190 lower); the biography''s opening faces are V016''s (ledgered, compared, not reopened), and what this migration quotes are two conduct faces: the Old Tang Book marriage anecdote and the New Tang Book 附傳 anchor + its own marriage anecdote — the two histories disagree, both registered, no adjudication. The literary-reputation circle faces (V031/V038) and the Guangde-era Tongjian face stay ledgered; "崔顥" appears zero times in the Tongjian (contrast Gao Shi''s five). KNOWN zero honestly recorded (fifty-third instance); body use-ceiling forty-fifth instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 97);
COMMIT;
