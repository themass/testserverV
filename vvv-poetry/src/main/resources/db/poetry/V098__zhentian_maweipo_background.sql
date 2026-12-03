-- V098：鄭畋《馬嵬坡》(work-t300-041) 四层背景（阶段 D 第 79 首·页面零校记实读异与页源新立）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052、V053、V055–V097 已执行
--       （work-t300-041 与其 text-work-t300-041-ws 四行（version_code=ws-raw——V018 立此诗正文走
--       **《全唐詩》卷面路**：source-quantangshi-557（V018 立·锚点「===馬嵬坡===」）；存储四行=选本
--       json 两联逐字全同（含首行 [玄] 括记原样——V018 括记仅两例）；vol557 卷面剥括记后即存储面
--       （生成断言）；claim-t300-153 同类——claim-t300-041-text 之 KNOWN 括记句读式
--       「[玄]宗回馬楊妃死，……景陽宮井又何人。」在册零重开不碰；source-zizhi-tongjian-events
--       （V015 立）既有——复用；**source-ws-t300-041 本迁移恰新建一枚（V095 对偶面第二枚）**——
--       此页此前无源（V018 走卷面路），audit 断言恰一 source INSERT、回滚恰删此枚；
--       person-tang-zheng-tian（V018 挂名 LIKELY——卷面锚不含署名断言照 V018）；判例在册句（V018
--       诸首句读式含本诗括记句读式、V015 本紀馬嵬段「丙辰，次馬嵬驛」、V016 崔顥传首诸面、V024
--       西川不救面、V029 宋之問诸面、V031/V038 名位圈两面、V033 辨面、V090–V097 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v098.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/馬嵬坡__鄭畋_.txt（<poem> 联名面存原样·{{另|}} 零枚而正文实读「雲雨難忘日月新」异于
--   存储/卷面「雲雨雖亡日月新」——判例面；末句「？」异形照登；页头无 times/edition 行；notes 行
--   {{Textquality|50%}}+三百首内嵌（92 页闭域）；category 三行——三行块 5 页闭域/七言絕句 42 页闭域/
--   懷古詩 10 页闭域）；全唐詩快照卷557（===馬嵬坡=== 锚+两行卷面（正读「雖亡」）+==鄭畋== 编者小传面
--   「拒黃巢有功」——各面恰一断言）+卷511（張祜同名诗「荔枝猶到馬嵬坡」面——**題同詩異**只登拆账：
--   锚 qts-wide 恰二断言）+选本 json（第 41 首——題/作者/两联含括记断言）+V018 存储面重建（四行含
--   [玄]=json=剥括记卷面断言）+fetch.log（卷557 4405 chars 在册凭证只断言不入引）+通鑑 75 卷
--   （**两通鉴窗口**：tj-218 至德元「丙申，至馬嵬驛」+「丁酉，上將發馬嵬」各全快照恰一·域空首引·
--   窗口断言；**宰辅面**：tj-254 廣明「鳳翔節度使鄭畋謁上於道次」+中和「丙申，加鄭畋同平章事」各恰一·
--   域空首引·窗口断言；馬嵬 tj7/hist9/qts21/ws2 拆账断言；景陽宮 tj0/hist0/qts3/ws1；叔寶 tj3 皆
--   秦叔寶/陳叔寶零面；鄭畋 tj22/hist0/qts5/ws1 拆账断言）+史部 14 文件（**鄭畋零面断言**——新唐書
--   有传不在快照；V015 本紀馬嵬段旧唐書路在册只对照）+全唐詩负证（两读面拆账）+既有迁移引文域逐句
--   查重——在册零重开、复用源在册前提全部生成时断言。**系年第七十三次判决**：两通鉴窗口只立该段纪年
--   （咏史之作）——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 6 组逐字引用（SCENE 双源：页面面+卷面面；PERSON 双源：
--   小传面+宰辅面）+ 4 background_line（七绝四行 **1/1/1/1**：scene→1 city→2 world→3 person→4，
--   绑 text-work-t300-041-ws 的 4 行）+ 恰一枚新建 source（source-ws-t300-041）+ 不碰 poetry_text_line。
-- 不做：**不新建其余 source**（audit 断言恰一枚、回滚恰删此一枚；quantangshi-557/tongjian-events 绝不删）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「页面零校记却实读异、同名卷面异诗、有名无传」）：
--   * **实读异照登不裁决**：页面 50% 未标校记——「難忘/雖亡」两读各照其面登记，不判谁「更对」；
--     存储读=卷面读是 V018 的选择，页面读是页面面——三面账对齐断言；
--   * **同名卷面只登不引**：vol511 張祜《馬嵬坡》是快照事实——非本诗——只拆账；
--   * **类目即类目**：三行块/七绝/怀古闭域是整理者动作——不升格（V048）；
--   * **两通鉴窗口只立该段纪年**：至德元两段时刻——咏史之作与本诗写作年代无一字可系；
--   * **无传零面**：新唐書有郑畋传而不在快照——不假装史部有其人；vol557 小传面是 qts 编者汇编非正史
--     本传——只登其说；宰辅面是通鑑其人事——与本诗（咏马嵬）不并读；
--   * 「通鑑无名面/井典零面」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第五十四例——V018 text claim 的 KNOWN 括记句读式在册零重开不碰，audit 反向
--     断言本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V042/V047–V049/V052/V053/V055–V097
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 97，不含 98
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-041-%';             -- 空
--   SELECT id FROM poetry_source WHERE id='source-ws-t300-041';         -- 空（本枚新建）
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-557','source-zizhi-tongjian-events');
--                                                                        -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-041-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-041-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-041';                                  -- 4（1/1/1/1 绑四行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-041-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id IN ('source-quantangshi-557',
--          'source-ws-t300-041');                                        -- 各恰 1（557 未增——041 新立）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-041'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-041';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-041-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V098_rollback.sql（按 id 全枚举删除；**恰删 source-ws-t300-041 一枚**——本迁移
--   唯一新建；quantangshi-557 系 V018 所立、tongjian-events 系 V015 所立——绝不删；
--   work-t300-041 本体与其 text_line 4 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：恰新建一枚 source-ws-t300-041（V095 对偶面第二枚） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-ws-t300-041' AS id, '维基文库《唐詩三百首》页面：馬嵬坡' AS title, NULL AS author, '全唐詩' AS edition, 'https://zh.wikisource.org/wiki/馬嵬坡__鄭畋_.txt' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v098.py 对 /tmp/src-dl 快照逐字定位。此诗 V018 立正文用的是《御定全唐詩》卷557（source-quantangshi-557，version_code vol-raw，锚点「===馬嵬坡===」）——三面账：存储面（=选本 json 两联·含 [玄] 括记）与 vol557 卷面剥括记后**逐字全同**断言；选本页 <poem> 面是**实读异面**（「雲雨難忘日月新」vs 存储「雲雨雖亡日月新」——页面 {{另|}} 零枚未标校记·判例第一枚）。页头 notes 行 {{Textquality|50%}}+三百首内嵌标记（92 页闭域）、category 三行块（5 页闭域）——整理者动作只登记。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-041-scene' AS id, 'BACKGROUND' AS entity_type, '041-scene' AS slug, '眼前：四行与一面未标异读' AS title, '四层处境背景（阶段 D 第 79 首·七绝四行 **1/1/1/1**——V088/V095 同形制谱系）；史实句均有逐字引证；系年第七十三次判决（两通鉴窗口只立该段纪年——至德元至馬嵬/發馬嵬——咏史之作零铸造不变量——不主张本诗作于任何年）；**恰新建 source-ws-t300-041 一枚（V095 对偶面第二枚）**——此诗 V018 走卷面路（source-quantangshi-557 V018 立复用）页源本迁移新立·audit 恰一 INSERT/回滚恰删一枚；**三面异读（判例第一枚：页面零校记而正文实读异）**（页面 {{另|}} 零枚断言·页面读「雲雨難忘日月新」只此页 qts/tj/hist 全零·正读「雲雨雖亡日月新」只 vol557·存储=json 两联逐字全同含 [玄] 括记·vol557 剥括记=存储断言）；**題同詩異只登拆账**（===馬嵬坡=== 锚 qts-wide 恰二：vol557 鄭畋/vol511 張祜同名诗只登不引）；notes 行 {{Textquality|50%}}+三百首内嵌标记（92 页闭域）·页头无 times/edition 行断言·category 三行 5 页/七绝 42 页/懷古 10 页闭域（整理者动作不升格 V048）；**两通鉴窗口**（tj-218 至德元「丙申，至馬嵬驛」+「丁酉，上將發馬嵬」——各恰一·域空首引·V015 本紀馬嵬段异源只对照不重开·馬嵬 tj7/hist9/qts21/ws2 拆账·景陽宮 tj0/hist0/qts3/ws1 拆账·叔寶 tj3 皆秦叔寶（陳叔寶零面））；**无传零面+小传面+宰辅面**（鄭畋 hist 零面断言——新唐書传不在快照·vol557 编者小传面入引·通鑑廣明謁見面+中和加平章面入引——作者通鑑有名 tj22而史部无传面与高適/崔顥成三制·拆账 tj22/hist0/qts5/ws1·V018 署名 LIKELY 零重开）；正文第二引第四十六例零重开；KNOWN 零如实记录第五十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-041-city' AS id, 'BACKGROUND' AS entity_type, '041-city' AS slug, '这座城：页源新立与同名卷面' AS title, '四层处境背景（阶段 D 第 79 首·七绝四行 **1/1/1/1**——V088/V095 同形制谱系）；史实句均有逐字引证；系年第七十三次判决（两通鉴窗口只立该段纪年——至德元至馬嵬/發馬嵬——咏史之作零铸造不变量——不主张本诗作于任何年）；**恰新建 source-ws-t300-041 一枚（V095 对偶面第二枚）**——此诗 V018 走卷面路（source-quantangshi-557 V018 立复用）页源本迁移新立·audit 恰一 INSERT/回滚恰删一枚；**三面异读（判例第一枚：页面零校记而正文实读异）**（页面 {{另|}} 零枚断言·页面读「雲雨難忘日月新」只此页 qts/tj/hist 全零·正读「雲雨雖亡日月新」只 vol557·存储=json 两联逐字全同含 [玄] 括记·vol557 剥括记=存储断言）；**題同詩異只登拆账**（===馬嵬坡=== 锚 qts-wide 恰二：vol557 鄭畋/vol511 張祜同名诗只登不引）；notes 行 {{Textquality|50%}}+三百首内嵌标记（92 页闭域）·页头无 times/edition 行断言·category 三行 5 页/七绝 42 页/懷古 10 页闭域（整理者动作不升格 V048）；**两通鉴窗口**（tj-218 至德元「丙申，至馬嵬驛」+「丁酉，上將發馬嵬」——各恰一·域空首引·V015 本紀馬嵬段异源只对照不重开·馬嵬 tj7/hist9/qts21/ws2 拆账·景陽宮 tj0/hist0/qts3/ws1 拆账·叔寶 tj3 皆秦叔寶（陳叔寶零面））；**无传零面+小传面+宰辅面**（鄭畋 hist 零面断言——新唐書传不在快照·vol557 编者小传面入引·通鑑廣明謁見面+中和加平章面入引——作者通鑑有名 tj22而史部无传面与高適/崔顥成三制·拆账 tj22/hist0/qts5/ws1·V018 署名 LIKELY 零重开）；正文第二引第四十六例零重开；KNOWN 零如实记录第五十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-041-world' AS id, 'BACKGROUND' AS entity_type, '041-world' AS slug, '这个天下：马嵬两段时刻' AS title, '四层处境背景（阶段 D 第 79 首·七绝四行 **1/1/1/1**——V088/V095 同形制谱系）；史实句均有逐字引证；系年第七十三次判决（两通鉴窗口只立该段纪年——至德元至馬嵬/發馬嵬——咏史之作零铸造不变量——不主张本诗作于任何年）；**恰新建 source-ws-t300-041 一枚（V095 对偶面第二枚）**——此诗 V018 走卷面路（source-quantangshi-557 V018 立复用）页源本迁移新立·audit 恰一 INSERT/回滚恰删一枚；**三面异读（判例第一枚：页面零校记而正文实读异）**（页面 {{另|}} 零枚断言·页面读「雲雨難忘日月新」只此页 qts/tj/hist 全零·正读「雲雨雖亡日月新」只 vol557·存储=json 两联逐字全同含 [玄] 括记·vol557 剥括记=存储断言）；**題同詩異只登拆账**（===馬嵬坡=== 锚 qts-wide 恰二：vol557 鄭畋/vol511 張祜同名诗只登不引）；notes 行 {{Textquality|50%}}+三百首内嵌标记（92 页闭域）·页头无 times/edition 行断言·category 三行 5 页/七绝 42 页/懷古 10 页闭域（整理者动作不升格 V048）；**两通鉴窗口**（tj-218 至德元「丙申，至馬嵬驛」+「丁酉，上將發馬嵬」——各恰一·域空首引·V015 本紀馬嵬段异源只对照不重开·馬嵬 tj7/hist9/qts21/ws2 拆账·景陽宮 tj0/hist0/qts3/ws1 拆账·叔寶 tj3 皆秦叔寶（陳叔寶零面））；**无传零面+小传面+宰辅面**（鄭畋 hist 零面断言——新唐書传不在快照·vol557 编者小传面入引·通鑑廣明謁見面+中和加平章面入引——作者通鑑有名 tj22而史部无传面与高適/崔顥成三制·拆账 tj22/hist0/qts5/ws1·V018 署名 LIKELY 零重开）；正文第二引第四十六例零重开；KNOWN 零如实记录第五十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-041-person' AS id, 'BACKGROUND' AS entity_type, '041-person' AS slug, '这个人：有名无传的小传面' AS title, '四层处境背景（阶段 D 第 79 首·七绝四行 **1/1/1/1**——V088/V095 同形制谱系）；史实句均有逐字引证；系年第七十三次判决（两通鉴窗口只立该段纪年——至德元至馬嵬/發馬嵬——咏史之作零铸造不变量——不主张本诗作于任何年）；**恰新建 source-ws-t300-041 一枚（V095 对偶面第二枚）**——此诗 V018 走卷面路（source-quantangshi-557 V018 立复用）页源本迁移新立·audit 恰一 INSERT/回滚恰删一枚；**三面异读（判例第一枚：页面零校记而正文实读异）**（页面 {{另|}} 零枚断言·页面读「雲雨難忘日月新」只此页 qts/tj/hist 全零·正读「雲雨雖亡日月新」只 vol557·存储=json 两联逐字全同含 [玄] 括记·vol557 剥括记=存储断言）；**題同詩異只登拆账**（===馬嵬坡=== 锚 qts-wide 恰二：vol557 鄭畋/vol511 張祜同名诗只登不引）；notes 行 {{Textquality|50%}}+三百首内嵌标记（92 页闭域）·页头无 times/edition 行断言·category 三行 5 页/七绝 42 页/懷古 10 页闭域（整理者动作不升格 V048）；**两通鉴窗口**（tj-218 至德元「丙申，至馬嵬驛」+「丁酉，上將發馬嵬」——各恰一·域空首引·V015 本紀馬嵬段异源只对照不重开·馬嵬 tj7/hist9/qts21/ws2 拆账·景陽宮 tj0/hist0/qts3/ws1 拆账·叔寶 tj3 皆秦叔寶（陳叔寶零面））；**无传零面+小传面+宰辅面**（鄭畋 hist 零面断言——新唐書传不在快照·vol557 编者小传面入引·通鑑廣明謁見面+中和加平章面入引——作者通鑑有名 tj22而史部无传面与高適/崔顥成三制·拆账 tj22/hist0/qts5/ws1·V018 署名 LIKELY 零重开）；正文第二引第四十六例零重开；KNOWN 零如实记录第五十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-041-scene' AS id, 'bg-041-scene' AS subject_id, 'context' AS property_key, '三面异读（判例第一枚：页面零校记而正文实读异）：页面 {{另|}} 零枚断言+页面读「雲雨難忘日月新」qts/tj/hist 全零断言（只此页）、正读「雲雨雖亡日月新」qts 恰一（只 vol557）断言；存储=选本 json 两联逐字全同断言（含 [玄] 括记原样）；vol557 卷面剥括记后与存储全同断言；正文第二引第四十六例零重开（V018 括记句读式不重开断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-041-city' AS id, 'bg-041-city' AS subject_id, 'context' AS property_key, '恰新建 source-ws-t300-041 一枚（V095 对偶面第二枚）：source-quantangshi-557（V018 立）复用断言+页源新立断言（audit 恰一 INSERT/回滚恰删一枚）；題同詩異只登拆账（===馬嵬坡=== 锚 qts-wide 恰二断言·vol511 張祜同名诗只登不引）；页头无 times/edition 行断言；notes 行 50%+三百首内嵌断言（92 页闭域）；category 三行（5 页/42 页/10 页闭域断言——整理者动作不升格 V048）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-041-world' AS id, 'bg-041-world' AS subject_id, 'context' AS property_key, '**两通鉴窗口**：W1 tj-218 至德元至馬嵬面+W2 tj-218 至德元發馬嵬面（各全快照恰一·域空首引·窗口断言）；V015 旧唐書本紀馬嵬段异源同地只对照不重开断言；馬嵬 tj7/hist9/qts21/ws2 拆账+景陽宮 tj0/hist0/qts3/ws1 拆账+叔寶 tj3 皆秦叔寶（陳叔寶零面）断言；系年第七十三次判决两窗口只立该段纪年——零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-041-person' AS id, 'bg-041-person' AS subject_id, 'context' AS property_key, '**无传零面+小传面+宰辅面**：「鄭畋」hist 零面断言（新唐書传不在快照）；vol557 编者小传面入引（qts 域·复用 quantangshi-557·域空首引）+通鑑謁見面（廣明）+加平章面（中和）入引（各恰一·域空首引·复用 tongjian-events）；作者通鑑有名而史部无传面——与高適/崔顥成三制断言；鄭畋 tj22/hist0/qts5/ws1 拆账；V018 署名 LIKELY 零重开；KNOWN 零如实记录第五十四例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-041-scene' AS subject_id, 'context' AS property_key, 'claim-bg-041-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-041-city' AS subject_id, 'context' AS property_key, 'claim-bg-041-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-041-world' AS subject_id, 'context' AS property_key, 'claim-bg-041-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-041-person' AS subject_id, 'context' AS property_key, 'claim-bg-041-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-041-scene' AS id, 'work-t300-041' AS work_id, 'SCENE' AS layer, '**三面异读（判例第一枚：页面零校记而正文实读异）**：页面 {{另|}} **零枚**断言——但页面正文「雲雨**難忘**日月新」与存储/vol557 卷面「雲雨**雖亡**日月新」**实读不同**（50% 页面未标校记——异读照登不裁决）；拆账：页面读面「雲雨難忘日月新」qts/tj/hist 全零断言（只此页），正读「雲雨雖亡日月新」qts 恰一（只 vol557）/ws/tj/hist 全零断言。存储四行=选本 json 两联**逐字全同**断言（含首行 [玄] 括记原样在册——V018 括记只此诗与「直[上]三十里」两例）；vol557 卷面**剥括记后**与存储全同断言。**正文第二引第四十六例**：V018 括记句读式「[玄]宗回馬楊妃死，……景陽宮井又何人。」一引在先零重开硬断言——本迁移引存原样两面（页面面+卷面面），括记句读式不再入引。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-041-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-041-city' AS id, 'work-t300-041' AS work_id, 'CITY' AS layer, '**恰新建 source-ws-t300-041 一枚（V095 对偶面第二枚）**：此诗 V018 走《全唐詩》卷面路——source-quantangshi-557（V018 立）复用断言、选本页此前无源——本迁移立页源（audit 断言恰一枚 source INSERT、回滚恰删此一枚）；两面源账自此成对。**題同詩異只登拆账**：「===馬嵬坡===」锚qts-wide 恰二断言（vol557 鄭畋/vol511 張祜「荔枝猶到馬嵬坡」——同名异诗只登不引）。页头无 times/edition 行断言；notes 行 {{Textquality|50%}}+三百首**内嵌**标记（50% 92 页闭域/notes 行内嵌面断言）；category 三行（三行块 5 页闭域/七言絕句 42 页闭域/懷古詩 10 页闭域断言——整理者动作不升格 V048）。「馬嵬」qts21（两同名卷面+它面）拆账。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-041-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-041-world' AS id, 'work-t300-041' AS work_id, 'WORLD' AS layer, '**两通鉴窗口（马嵬两面）**：W1 tj-218 至德元「丙申，至馬嵬驛」（至馬嵬面——全快照恰一·域空首引·窗口断言）；W2 tj-218 至德元「丁酉，上將發馬嵬」（發馬嵬面——全快照恰一·域空首引·窗口断言）。V015 已引旧唐書本紀馬嵬段「丙辰，次馬嵬驛」**异源同地只对照不重开**断言。「馬嵬」tj7/hist9/qts21/ws2 拆账断言；「景陽宮」tj0/hist0/qts3/ws1 拆账断言（本诗第四句之典——景陽宮井在通鑑史部零面）；「叔寶」tj3 皆秦叔寶断言（陳叔寶零面——本诗所喻之亡國面在通鑑不存）。**系年第七十三次判决**：两窗口只立该段纪年（天寶十五變至德元——该行幸之地的两段时刻）——**零铸造不变量**——不主张本诗作于任何年（咏史之作不论）。' AS body_text, 'SENIOR' AS audience, 'claim-bg-041-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-041-person' AS id, 'work-t300-041' AS work_id, 'PERSON' AS layer, '**无传零面+小传面+宰辅面**：「鄭畋」史部十四文件**零面**断言（「=鄭畋=」锚零——新唐書有传不在本快照；无锚即无锚）。入引两面：①vol557 **编者小传面**「==鄭畋==…拒黃巢有功，授檢校尚書左僕射。」（籍第仕履——qts 域整理者汇编面·复用 source-quantangshi-557 断言·域空首引）；②通鑑**宰辅面**「鳳翔節度使鄭畋謁上於道次」（廣明·全快照恰一）+「丙申，加鄭畋同平章事」（中和·全快照恰一）——窗口断言。作者其人通鑑有名（tj22）而史部无传面——与 V096 高適（tj5 寄面）/V097 崔顥（锚在面）成三制。小传面即 qts 编者所辑——非正史本传，只登其说；「鄭畋」tj22/hist0/qts5/ws1 拆账断言。V018 署名 claim 挂 LIKELY 零重开（卷面锚不含署名断言照 V018）。KNOWN 零如实记录第五十四例（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-041-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 双源页面面+卷面面；PERSON 双源小传面+宰辅面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-041-scene' AS claim_id, 'source-ws-t300-041' AS source_id, '选本页 <poem> 联名面存原样（实读「難忘」+末句「？」原样在面内——**页面零校记而正文实读异**判例面在生成段；V018 括记句读式零重开不碰；此页源本迁移新立——恰一枚新建）' AS locator, '<poem>
玄宗回馬楊妃死，
雲雨難忘日月新。
終是聖明天子事，
景陽宮井又何人？
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-041-scene' AS claim_id, 'source-quantangshi-557' AS source_id, 'vol557 卷面两行面（正读「雖亡」——剥括记后即存储面断言在生成段；V018 立正文即取此卷面——复用零新建；括记句读式在册零重开）' AS locator, '玄宗回馬楊妃死，雲雨雖亡日月新。
終是聖明天子事，景陽宮井又何人。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-041-city' AS claim_id, 'source-ws-t300-041' AS source_id, '页头（title/author 行域空首引/notes 行 {{Textquality|50%}}+三百首内嵌标记——50% 92 页闭域断言）+category 三行（三行块 5 页/七言絕句 42 页/懷古詩 10 页闭域断言——整理者动作非史料声明、不升格 V048；題同詩異锚 qts-wide 恰二拆账断言在生成段——只登不引）' AS locator, '{{header
| title    = 馬嵬坡
| section  =
| author   = 鄭畋
| previous = 
| next     =
| notes    ={{Textquality|50%}} {{唐詩三百首}}……[[Category:唐詩]]
[[Category:七言絕句]]
[[Category:懷古詩]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-041-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '两通鉴窗口：至德元至馬嵬面（tj-218·全快照恰一·域空首引·窗口断言）……至德元發馬嵬面（tj-218·全快照恰一·域空首引·窗口断言）；V015 本紀馬嵬段异源只对照；馬嵬/景陽宮/叔寶拆账；零铸造不变量' AS locator, '丙申，至馬嵬驛……丁酉，上將發馬嵬' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-041-person' AS claim_id, 'source-quantangshi-557' AS source_id, 'vol557 编者小传面（==鄭畋== 锚+籍第仕履「拒黃巢有功」——qts 域整理者汇编面非正史本传·域空首引；本源 V018 已立——复用零新建）' AS locator, '==鄭畋==
[[Author: 鄭畋|鄭畋]]，字台文。滎陽人。會昌進士第，劉瞻鎮北辟為從事。瞻作相，薦為翰林學士，遷中書舍人。乾符中，以兵部侍郎同平章事，尋出為鳳翔節度使。拒黃巢有功，授檢校尚書左僕射。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-041-person' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑宰辅面：廣明謁見面（全快照恰一·域空首引·窗口断言）……中和加平章面（全快照恰一·域空首引·窗口断言）；hist 零面断言（无传零面）在生成段；本源 V015 已立——复用零新建' AS locator, '鳳翔節度使鄭畋謁上於道次……丙申，加鄭畋同平章事' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七绝四行 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-041-scene' AS background_id, 'text-work-t300-041-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-041-city' AS background_id, 'text-work-t300-041-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-041-world' AS background_id, 'text-work-t300-041-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-041-person' AS background_id, 'text-work-t300-041-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 98, 'Zheng Tian''s "Ma Wei Slope" (work-t300-041) background layers (stage-D poem 79; seven-character quatrain, four lines, bgline mapping 1/1/1/1 — same lineage as V088/V095). Dating verdict seventy-third: the two Tongjian windows establish only their own segments'' chronology (Zhide 1 — arriving at the Mawei post; the next day setting out from it) — a poem of historical reflection, zero minting, no claim about its date. NEW SOURCE, exactly ONE: source-ws-t300-041 established here — the second mirror-image of V095 (V018 established this poem via the Quanshi volume face, source-quantangshi-557 — reused; the anthology page had no source until now). THREE-FACED READING VARIANTS (first instance of a new precedent — the page has ZERO collation markers yet its body text differs from the stored/volume reading): the page reads "雲雨難忘日月新" while stored lines and vol557 read "雲雨雖亡日月新"; the page reading appears once (this page) and zero times in qts/tj/hist; the volume reading once (vol557) only. Stored lines = selection-json couplets byte-identical including the bracketed [玄] in line one (only two bracketed rows exist in V018); vol557, after bracket-stripping, equals the stored face. SAME TITLE, DIFFERENT POEM, LEDGERED: the anchor "===馬嵬坡===" occurs exactly twice qts-wide (Zheng Tian in vol557; Zhang Hu in vol511) — only registered, not quoted. Tongjian windows: arriving at Mawei and departing from it (each exactly once, domain-empty first quotes); V015''s Old Book annals Mawei passage is a different source, ledgered comparison only. "景陽宮" (the poem''s allusion) is zero in Tongjian and the histories; all three "叔寶" hits in Tongjian are Qin Shubao, none Chen Shubao. PERSON: Zheng Tian has zero faces in the 14 history files (his New Tang Book biography is outside the snapshot) — but the Tongjian names him 22 times: quoted are the vol557 editor''s mini-biography face (qts domain) plus two chancellor faces (audience with the emperor at Guangming; adding 同平章事 at Zhonghe) — three person regimes across V096 (Gao Shi, borrowed faces), V097 (Cui Hao, anchor present) and here (name in chronicle, no biography). KNOWN zero honestly recorded (fifty-fourth instance); body use-ceiling forty-sixth instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 98);
COMMIT;
