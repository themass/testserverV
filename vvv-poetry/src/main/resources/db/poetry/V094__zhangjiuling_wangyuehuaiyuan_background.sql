-- V094：張九齡《望月懷遠》(work-t300-233) 四层背景（阶段 D 第 75 首·零校记与本传零锚）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052、V053、V055–V093 已执行
--       （work-t300-233 与其 text-work-t300-233-ws 八行（version_code=ws-raw——V018 立此诗正文
--       走选本页路：维基文库页面 望月懷遠，底本 全唐詩；存储八行=选本 json 四联=**页面诗面**
--       逐字全同（生成断言——零校记账：页面 {{另|}} 零枚，无剥记可剥——V090/V091 同型）；
--       claim-t300-233-text 之 KNOWN 句读式「海上生明月，……還寢夢佳期。」在册零重开不碰；
--       source-ws-t300-233（V018 立）、source-zizhi-tongjian-events（V015 立）、
--       source-jiutangshu-wenyuan（V016 立——评文面之本）、source-dushi-xiangzhu（V017 立——
--       注家面之本）都是既有行——**本迁移恰零枚新建 source（V083 同型第六枚）**——audit 断言
--       本文件零 poetry_source INSERT、回滚零 source 删除；person-tang-zhang-jiuling 挂 PENDING
--       署名（V018）；判例在册句（V018 233/131/283/296/298/300 句读式、V029 宋之問诸面、
--       V033「文章李益」辨面、V090–V093 岑面/寒食窗/卢纶传面——只对照不重开）。
--
-- 数据源（可复现）：emit_v094.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/望月懷遠.txt（<poem> 四联名面·{{另|}} 零枚；诗面与存储/json 逐字全同；页头八行
--   含「| times    = 唐」域空首引；notes 行 {{Textquality|100%}}（29 页闭域）+↑ 回指 vol048；
--   category 三行——**中秋单页闭域**含本页/五言律詩 76 页闭域）；全唐詩快照卷048（锚「== [[望月
--   懷遠]] ==」**空格形锚**+指针「{{:望月懷遠}}」各 qts-wide 恰一——**转录面只登账**：诗体在卷面
--   零面·净句八针全零断言——source-quantangshi-048 未立 ledgered not quoted）+选本 json（第 233
--   首——題/作者面；四联=存储拆联断言）+V018 存储面重建（八行=选本 json=页面诗面断言）+fetch.log
--   （卷048 3263 chars 在册凭证只断言不入引）+通鑑 75 卷（**两通鉴窗口**：tj-213 開元二十年「前
--   中書侍郎張九齡時居母喪，起復中書侍郎，並同平章事。」全快照恰一·域空首引·窗口断言；tj-219
--   至德二年「上皇思張九齡之先見，為之流涕，遣中使至曲江祭之，厚恤其家。」全快照恰一·域空首引·
--   窗口断言；tj-214 罢相/风度/千秋金鏡録诸面只登不引（该卷年题结构不满足窗口断言——诚实记账）；
--   「張九齡」tj×20、「曲江」tj9/hist10 拆账断言）+史部 14 文件（**本传零锚断言**：快照无
--   「=張九齡=」锚——本传在快照外；**評文面入引**：jts-卷190上「張九齡之文，如輕縑素練，實濟時用，
--   而微窘邊幅。」全hist恰一·域空首引；**注家面入引**：qss-卷04「張九齡詩欲寄雙飛翼」全hist恰一·
--   域空首引——跨域消歧「欲寄雙飛翼」ws/qts=0）+全唐詩负证（净句八针全零；「望月懷遠」簇 qts=2）+
--   既有迁移引文域逐句查重——在册零重开、复用源在册前提全部生成时断言。**系年第六十九次判决**：
--   两通鉴窗口只立该段纪年（际遇面与本诗语境不相连）——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（PERSON 双源：評文面+注家面）+
--   4 background_line（五律八行 **2/2/2/2**：scene→1,2 city→3,4 world→5,6 person→7,8，
--   绑 text-work-t300-233-ws 的 8 行）+ 恰零枚新建 source（复用四枚）+ 不碰 poetry_text_line。
-- 不做：**不新建任何 source**（audit 断言零枚、回滚零 source 删除）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「名句在快照零面、卷面只转录、本传在快照外、窗口断言不满足即不引」）：
--   * **名句零面即零面**：「海上生明月」在本地三库无一处——不排除他书（无快照即不能说）；
--   * **转录面只登账不引**：vol048 空格形锚+指针是快照事实，source-quantangshi-048 未立——不引卷面
--     （诗体在卷面零面——引无可引）；空格形与紧排形的差异逐字节照登不解释；
--   * **类目即类目**：中秋单页闭域是整理者动作——不升格为节令史实（V048）；
--   * **两通鉴窗口只立该段纪年**：開元二〇起复/至德二追祭——人物际遇面与本诗语境不相连；
--     tj-214 罢相/风度诸面虽在通鑑，但该卷年题结构不满足窗口断言——宁登不引（诚实记账）；
--   * **本传零锚**：快照无张九龄本传——不假装有人物传；评文面（同时代张说）与注家面（引感遇句）
--     是侧面不是本传——不并读成本诗本事；
--   * 「通鉴无名/净句全零」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第五十例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014–V018/V020–V027/V029/V032/V033/V035/V039/V042/V047–V049/V052/V053/V055–V093
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 93，不含 94
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-233-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-233','source-zizhi-tongjian-events',
--          'source-jiutangshu-wenyuan','source-dushi-xiangzhu');        -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-233-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-233-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-233';                                  -- 4（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-233-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id IN ('source-jiutangshu-wenyuan',
--          'source-dushi-xiangzhu');                                    -- 各恰 1（V016/V017 立——未增）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-233'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-233';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-233-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V094_rollback.sql（按 id 全枚举删除；**零 source 删除**——本迁移零新建；
--   ws-t300-233/tongjian-events/jiutangshu-wenyuan/dushi-xiangzhu 系 V018/V015/V016/V017 所立——
--   绝不删；work-t300-233 本体与其 text_line 8 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-233-scene' AS id, 'BACKGROUND' AS entity_type, '233-scene' AS slug, '眼前：八行满月与零校记' AS title, '四层处境背景（阶段 D 第 75 首·五律八行 **2/2/2/2**——V090/V093 同形制谱系）；史实句均有逐字引证；系年第六十九次判决（两通鉴窗口只立该段纪年——開元二〇起复/至德二追祭——皆人物际遇面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第六枚）**——复用四枚（ws-t300-233 V018 立/tongjian-events V015 立/jiutangshu-wenyuan V016 立/dushi-xiangzhu V017 立）；audit 断言零 source INSERT/回滚零 source 删除；**零校记账**（全页 {{另|}} 零枚·存储=json=页面诗面逐字全同·净句八针 tj/hist/qts 全零——名句零面即零面）；**转录面只登账（V090 判例第四枚）**（vol048 **空格形锚**「== [[望月懷遠]] ==」+指针各恰一·source-quantangshi-048 未立 ledgered not quoted·题面簇 qts2/ws2/tj0/hist0 拆账）；**中秋单页闭域**（全快照唯一挂中秋类目的选本页——整理者动作不升格 V048）+Textquality|100% 29 页闭域；**两通鉴窗口**（開元二〇夺情起复+至德二追祭曲江——各恰一·域空首引·tj-214 罢相/风度诸面只登不引——窗口断言不满足诚实记账·張九齡 tj20/曲江 tj9/hist10 拆账）；**本传零锚+两张侧面**（快照无=張九齡= 本传锚断言——本传在快照外·旧唐書190上 張說評文面入引·杜詩詳註注家引感遇句「欲寄雙飛翼」入引（跨域消歧零并读）·tj-210 曲江面只登·V018 署名 PENDING 零重开）；正文第二引第四十二例零重开；KNOWN 零如实记录第五十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-233-city' AS id, 'BACKGROUND' AS entity_type, '233-city' AS slug, '这座城：转录面与中秋单页' AS title, '四层处境背景（阶段 D 第 75 首·五律八行 **2/2/2/2**——V090/V093 同形制谱系）；史实句均有逐字引证；系年第六十九次判决（两通鉴窗口只立该段纪年——開元二〇起复/至德二追祭——皆人物际遇面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第六枚）**——复用四枚（ws-t300-233 V018 立/tongjian-events V015 立/jiutangshu-wenyuan V016 立/dushi-xiangzhu V017 立）；audit 断言零 source INSERT/回滚零 source 删除；**零校记账**（全页 {{另|}} 零枚·存储=json=页面诗面逐字全同·净句八针 tj/hist/qts 全零——名句零面即零面）；**转录面只登账（V090 判例第四枚）**（vol048 **空格形锚**「== [[望月懷遠]] ==」+指针各恰一·source-quantangshi-048 未立 ledgered not quoted·题面簇 qts2/ws2/tj0/hist0 拆账）；**中秋单页闭域**（全快照唯一挂中秋类目的选本页——整理者动作不升格 V048）+Textquality|100% 29 页闭域；**两通鉴窗口**（開元二〇夺情起复+至德二追祭曲江——各恰一·域空首引·tj-214 罢相/风度诸面只登不引——窗口断言不满足诚实记账·張九齡 tj20/曲江 tj9/hist10 拆账）；**本传零锚+两张侧面**（快照无=張九齡= 本传锚断言——本传在快照外·旧唐書190上 張說評文面入引·杜詩詳註注家引感遇句「欲寄雙飛翼」入引（跨域消歧零并读）·tj-210 曲江面只登·V018 署名 PENDING 零重开）；正文第二引第四十二例零重开；KNOWN 零如实记录第五十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-233-world' AS id, 'BACKGROUND' AS entity_type, '233-world' AS slug, '这个天下：起复与追祭两窗口' AS title, '四层处境背景（阶段 D 第 75 首·五律八行 **2/2/2/2**——V090/V093 同形制谱系）；史实句均有逐字引证；系年第六十九次判决（两通鉴窗口只立该段纪年——開元二〇起复/至德二追祭——皆人物际遇面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第六枚）**——复用四枚（ws-t300-233 V018 立/tongjian-events V015 立/jiutangshu-wenyuan V016 立/dushi-xiangzhu V017 立）；audit 断言零 source INSERT/回滚零 source 删除；**零校记账**（全页 {{另|}} 零枚·存储=json=页面诗面逐字全同·净句八针 tj/hist/qts 全零——名句零面即零面）；**转录面只登账（V090 判例第四枚）**（vol048 **空格形锚**「== [[望月懷遠]] ==」+指针各恰一·source-quantangshi-048 未立 ledgered not quoted·题面簇 qts2/ws2/tj0/hist0 拆账）；**中秋单页闭域**（全快照唯一挂中秋类目的选本页——整理者动作不升格 V048）+Textquality|100% 29 页闭域；**两通鉴窗口**（開元二〇夺情起复+至德二追祭曲江——各恰一·域空首引·tj-214 罢相/风度诸面只登不引——窗口断言不满足诚实记账·張九齡 tj20/曲江 tj9/hist10 拆账）；**本传零锚+两张侧面**（快照无=張九齡= 本传锚断言——本传在快照外·旧唐書190上 張說評文面入引·杜詩詳註注家引感遇句「欲寄雙飛翼」入引（跨域消歧零并读）·tj-210 曲江面只登·V018 署名 PENDING 零重开）；正文第二引第四十二例零重开；KNOWN 零如实记录第五十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-233-person' AS id, 'BACKGROUND' AS entity_type, '233-person' AS slug, '这个人：文评与注家两面' AS title, '四层处境背景（阶段 D 第 75 首·五律八行 **2/2/2/2**——V090/V093 同形制谱系）；史实句均有逐字引证；系年第六十九次判决（两通鉴窗口只立该段纪年——開元二〇起复/至德二追祭——皆人物际遇面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第六枚）**——复用四枚（ws-t300-233 V018 立/tongjian-events V015 立/jiutangshu-wenyuan V016 立/dushi-xiangzhu V017 立）；audit 断言零 source INSERT/回滚零 source 删除；**零校记账**（全页 {{另|}} 零枚·存储=json=页面诗面逐字全同·净句八针 tj/hist/qts 全零——名句零面即零面）；**转录面只登账（V090 判例第四枚）**（vol048 **空格形锚**「== [[望月懷遠]] ==」+指针各恰一·source-quantangshi-048 未立 ledgered not quoted·题面簇 qts2/ws2/tj0/hist0 拆账）；**中秋单页闭域**（全快照唯一挂中秋类目的选本页——整理者动作不升格 V048）+Textquality|100% 29 页闭域；**两通鉴窗口**（開元二〇夺情起复+至德二追祭曲江——各恰一·域空首引·tj-214 罢相/风度诸面只登不引——窗口断言不满足诚实记账·張九齡 tj20/曲江 tj9/hist10 拆账）；**本传零锚+两张侧面**（快照无=張九齡= 本传锚断言——本传在快照外·旧唐書190上 張說評文面入引·杜詩詳註注家引感遇句「欲寄雙飛翼」入引（跨域消歧零并读）·tj-210 曲江面只登·V018 署名 PENDING 零重开）；正文第二引第四十二例零重开；KNOWN 零如实记录第五十例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-233-scene' AS id, 'bg-233-scene' AS subject_id, 'context' AS property_key, '零校记账（V090/V091 同型）：全页 {{另|}} 零枚断言；存储面（V018 八行）=选本 json 四联=页面诗面逐字全同断言（生成段）；净句八针 tj/hist/qts 全零断言（名句零面即零面）；正文第二引第四十二例零重开（V018 句读式不重开断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-233-city' AS id, 'bg-233-city' AS subject_id, 'context' AS property_key, '转录面只登账（V090 判例第四枚）：vol048 空格形锚+转录指针 qts-wide 各恰一断言；净句八针 118 卷全零断言（source-quantangshi-048 未立·ledgered not quoted）；「望月懷遠」题面簇 qts2/ws2/tj0/hist0 拆账；页头八行含 times 行域空首引+notes 行 Textquality|100%（29 页闭域断言）；category 三行（中秋单页闭域含本页/五言律詩 76 页闭域——整理者动作不升格 V048）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-233-world' AS id, 'bg-233-world' AS subject_id, 'context' AS property_key, '**两通鉴窗口**：W1 tj-213 開元二十年起复面（全快照恰一·域空首引·窗口断言）+ W2 tj-219 至德二年追祭曲江面（全快照恰一·域空首引·窗口断言）；tj-214 罢相/风度诸面只登不引（该卷年题结构不满足窗口断言——诚实记账）；「張九齡」tj×20+「曲江」tj9/hist10 拆账断言；净句八针通鑑/史部全零；系年第六十九次判决两窗口只立该段纪年（际遇面与本诗不相连）——零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-233-person' AS id, 'bg-233-person' AS subject_id, 'context' AS property_key, '**本传零锚+两张侧面入引**：快照无張九齡本传锚断言（=張九齡==0——本传在快照外）；旧唐書190上 張說評文面（全hist恰一·域空首引）+杜詩詳註卷四 注家引「張九齡詩欲寄雙飛翼」（注家流通面——引感遇句非本诗·跨域消歧断言·零并读）；tj-210 曲江面只登拆账；V018 署名 PENDING 零重开；**恰零枚新建 source（V083 同型第六枚）**——复用 ws-t300-233/tongjian-events/jiutangshu-wenyuan/dushi-xiangzhu 四枚——audit 零 INSERT/回滚零 source 删除；KNOWN 零如实记录第五十例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-233-scene' AS subject_id, 'context' AS property_key, 'claim-bg-233-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-233-city' AS subject_id, 'context' AS property_key, 'claim-bg-233-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-233-world' AS subject_id, 'context' AS property_key, 'claim-bg-233-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-233-person' AS subject_id, 'context' AS property_key, 'claim-bg-233-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-233-scene' AS id, 'work-t300-233' AS work_id, 'SCENE' AS layer, '**零校记账（V090/V091 同型）**：全页 {{另|}} **零枚**断言——存储面（V018 八行）=选本 json 四联=页面诗面逐字全同（生成断言，无剥记可剥）。诗名满天下而快照**净句八针 tj/hist/qts 全零**断言——**名句零面即零面**：「海上生明月」这样的句子在本地三库无一处（不排除他书——无快照即不能说）。**正文第二引第四十二例**：V018 句读式「海上生明月，……還寢夢佳期。」一引在先零重开硬断言。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-233-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-233-city' AS id, 'work-t300-233' AS work_id, 'CITY' AS layer, '**转录面只登账（V090 判例第四枚）**：此诗在《全唐詩》卷面**无正文**——vol048 只锚「== [[望月懷遠]] ==」（**空格形锚**——与卷245/279 紧排形不同，逐字节照登）+ 转录指针「{{:望月懷遠}}」（qts-wide 各恰一断言）；净句八针 118 卷**全零**断言——**source-quantangshi-048 未立（ledgered not quoted）**。「望月懷遠」题面簇 qts=2（锚+指针）/ws=2（title 行+notes 回指链）/tj=hist=0 拆账。页头八行含「| times    = 唐」域空首引；notes 行 {{Textquality|100%}}——全快照仅 29 页满分级（闭域断言）本页在列。category 三行（**中秋单页闭域**含本页——节令类目是本诗在后世语境中的位置，整理者动作：非史料声明、不升格 V048；五言律詩 76 页闭域）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-233-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-233-world' AS id, 'work-t300-233' AS work_id, 'WORLD' AS layer, '**两通鉴窗口（生平面与追祭面）**：W1 tj-213 開元二十年「前中書侍郎張九齡時居母喪，起復中書侍郎，並同平章事。」——夺情起复面（全快照恰一·域空首引·窗口断言）；W2 tj-219 至德二年「上皇思張九齡之先見，為之流涕，遣中使至曲江祭之，厚恤其家。」——身后追祭面（全快照恰一·域空首引·窗口断言）。tj-214 罢相/风度/千秋金鏡録诸面**只登不引**——该卷年题结构不满足窗口断言，宁登不引（诚实记账）；「張九齡」通鑑×20 拆账；「曲江」tj9/hist10 拆账（称地面）。净句八针通鑑/史部全零。**系年第六十九次判决**：两窗口只立该段纪年（開元二〇起复/至德二追祭——皆人物际遇面，与本诗语境不相连）——**零铸造不变量**——不主张本诗作于任何年。' AS body_text, 'SENIOR' AS audience, 'claim-bg-233-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-233-person' AS id, 'work-t300-233' AS work_id, 'PERSON' AS layer, '**本传零锚+两张侧面入引**：快照十四史文件**无張九齡本传锚**断言（「=張九齡=」=0——本传在本快照之外；宰相传在宰辅卷，不在文苑——无锚即无锚）——人物面由侧面构成：①旧唐書卷190上 張說評文面「張九齡之文，如輕縑素練，實濟時用，而微窘邊幅。」（同时代文评——全hist恰一·域空首引）；②杜詩詳註卷四 注家引「張九齡詩欲寄雙飛翼」（**注家流通面**——注家引的是感遇句不是本诗——跨域消歧断言：「欲寄雙飛翼」ws/qts=0，只在此注；零并读本诗）。tj-210「左拾遺曲江張九齡」只登拆账。V018 署名 claim 挂 PENDING 零重开。**恰零枚新建 source（V083 同型第六枚）**——复用四枚：source-ws-t300-233（V018 立）/source-zizhi-tongjian-events（V015 立）/source-jiutangshu-wenyuan（V016 立）/source-dushi-xiangzhu（V017 立）；audit 断言本文件零 source INSERT、回滚零 source 删除。**KNOWN 零如实记录第五十例**（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-233-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（PERSON 双源：評文面+注家面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-233-scene' AS claim_id, 'source-ws-t300-233' AS source_id, '选本页 <poem> 四联名面存原样（**零校记账**——全页 {{另|}} 零枚断言在生成段/V018 句读式零重开不碰；此页源 V018 已立——复用零新建）' AS locator, '<poem>
海上生明月，天涯共此時。
情人怨遙夜，竟夕起相思。
滅燭憐光滿，披衣覺露滋。
不堪盈手贈，還寢夢佳期。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-233-city' AS claim_id, 'source-ws-t300-233' AS source_id, '页头 header 八行（times 行域空首引/notes 行 Textquality|100%+↑ 回指 vol048 转录面——整行域空首引）+category 三行（**中秋单页闭域**含本页/五言律詩 76 页闭域——整理者动作：非史料声明、不升格 V048；转录面与题面簇拆账断言在生成段）' AS locator, '{{header
| title    = 望月懷遠
| section  =
| author   = 張九齡
| times    = 唐
| previous =
| next     =
| notes    = {{Textquality|100%}}↑ [[全唐詩/卷048#望月懷遠|全唐詩·卷048]]……[[Category:中秋]]
[[Category:唐詩]]
[[Category:五言律詩]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-233-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '两通鉴窗口：開元二十年夺情起复（tj-213·全快照恰一·域空首引·窗口断言）……至德二年追祭曲江（tj-219·全快照恰一·域空首引·窗口断言）；tj-214 罢相/风度诸面只登不引（窗口断言不满足——诚实记账）；張九齡 tj×20/曲江拆账；零铸造不变量' AS locator, '前中書侍郎張九齡時居母喪，起復中書侍郎，並同平章事。……上皇思張九齡之先見，為之流涕，遣中使至曲江祭之，厚恤其家。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-233-person' AS claim_id, 'source-jiutangshu-wenyuan' AS source_id, '旧唐書卷190上 張說評後進詞人文面之張九齡句（同时代文评——全hist恰一·域空首引）；本传零锚断言在生成段；本源 V016 已立——复用零新建' AS locator, '張九齡之文，如輕縑素練，實濟時用，而微窘邊幅。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-233-person' AS claim_id, 'source-dushi-xiangzhu' AS source_id, '杜詩詳註卷四 注家引「張九齡詩欲寄雙飛翼」（**注家流通面**——引感遇句非本诗·跨域消歧断言「欲寄雙飛翼」ws/qts=0 只在此注·零并读）；本源 V017 已立——复用零新建' AS locator, '張九齡詩欲寄雙飛翼' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（五律八行 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-233-scene' AS background_id, 'text-work-t300-233-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-233-scene' AS background_id, 'text-work-t300-233-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-233-city' AS background_id, 'text-work-t300-233-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-233-city' AS background_id, 'text-work-t300-233-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-233-world' AS background_id, 'text-work-t300-233-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-233-world' AS background_id, 'text-work-t300-233-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-233-person' AS background_id, 'text-work-t300-233-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-233-person' AS background_id, 'text-work-t300-233-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 94, 'Zhang Jiuling''s "Gazing at the Moon, Thinking of the Distant" (work-t300-233) background layers (stage-D poem 75; five-character regulated verse, eight lines, bgline mapping 2/2/2/2 — same lineage as V090/V093). Dating verdict sixty-ninth: the two Tongjian windows establish only their own segments'' chronology (Kaiyuan 20th year = recalled from mourning to the chancellorship; Zhide 2nd year = the retired emperor''s posthumous sacrifice at Qujiang in tears, remembering his foresight) — career-fortune faces, unconnected to the poem''s context — zero minting, no claim about the poem''s date. NEW SOURCE, exactly ZERO: sixth zero-new-source migration of the V083 type — four sources reused: source-ws-t300-233 (V018), source-zizhi-tongjian-events (V015), source-jiutangshu-wenyuan (V016), source-dushi-xiangzhu (V017); audit asserts zero poetry_source INSERT / zero source deletions in rollback. ZERO-COLLATION regime: no {{另|}} markers on the page (asserted); stored face = selection-json = page poem face verbatim. The 8 net-sentence needles are zero across Tongjian/histories/Quanshi — a line as famous as "海上生明月" has zero faces in the local snapshot (absence is snapshot-scoped). TRANSCLUSION FACE, LEDGERED (fourth instance of the V090 precedent): vol048 carries the SPACED anchor form "== [[望月懷遠]] ==" + pointer (each exactly once qts-wide — byte-registered, unlike the tight forms of vol245/279); source-quantangshi-048 NOT established. CATEGORY 中秋 occupies exactly one selection page (this one) — an editor''s act, not promoted (V048); Textquality|100% is a 29-page closed set including this page. PERSON: NO own-biography anchor exists in the 14 snapshot history files (asserted — his biography lives outside the snapshot) — the person is built from side faces: Zhang Shuo''s literary verdict in the Old Tang Book ("like light silk and white damask, genuinely useful for the age, a little narrow in hem") + the Du-poetry commentator quoting "張九齡詩欲寄雙飛翼" (a circulation face — the quoted line is from the Ganyu series, not this poem: cross-domain disambiguation asserted, zero merging) + tj-210 "左拾遺曲江張九齡" ledgered. The tj-214 dismissal/bearing faces are ledgered but NOT quoted — that volume''s year-head structure fails the window assertion (honest bookkeeping). KNOWN zero honestly recorded (fiftieth instance); body use-ceiling forty-second instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 94);
COMMIT;
