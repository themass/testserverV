-- V096：高適《送李少府貶峽中王少府貶長沙》(work-t300-240) 四层背景（阶段 D 第 77 首·单枚校记与本传零锚）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052、V053、V055–V095 已执行
--       （work-t300-240 与其 text-work-t300-240-ws 八行（version_code=ws-raw——V018 立此诗正文走
--       **选本页路**：维基文库页面 送李少府貶峽中王少府貶長沙，底本 全唐詩；存储八行=选本 json 四联
--       =**剥主文后的页面诗面**逐字全同（生成断言——单枚校记账：页面 {{另|}} 恰一枚，末联
--       「聖代{{另|即|祗}}今多雨露」——V093 单枚最小形态第二枚）；claim-t300-240-text 之 KNOWN
--       句读式「嗟君此別意何如，……暫時分手莫躊躇。」在册零重开不碰；source-ws-t300-240（V018 立）、
--       source-zizhi-tongjian-events（V015 立）、source-jiutangshu-wenyuan（V016 立——適卒寄面之本）、
--       source-xintangshu-wenyi（V016 立——吹台寄面之本）都是既有行——**本迁移恰零枚新建 source
--       （V083 同型第七枚）**——audit 断言本文件零 poetry_source INSERT、回滚零 source 删除；
--       person-tang-gao-shi（V018 挂名 LIKELY）；判例在册句（V018 诸首句读式、V024 西川不救面、
--       V029 宋之問诸面、V033「文章李益」辨面、V090–V095 岑面/寒食窗/卢纶传面/张九齡窗/泊秦淮窗——
--       只对照不重开）。
--
-- 数据源（可复现）：emit_v096.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/送李少府貶峽中王少府貶長沙.txt（<poem> 联名面存原样·{{另|}} 恰一枚；剥主文后与存储/json
--   逐字全同；异读「聖代祗今多雨露」全快照四域全零；页头八行含「| times    = 唐」域空首引；notes 行
--   {{Textquality|75%}}+↑ 回指卷214 转录面；category 两行——两行块 32 页闭域/七言律詩 38 页闭域）；
--   全唐詩快照卷214（锚「==[[送李少府貶峽中王少府貶長沙]]==」紧排形+指针「{{:…}}」各 qts-wide 恰一——
--   **转录面只登账**：诗体在卷面零面·净句八针全零断言——source-quantangshi-214 未立 ledgered not
--   quoted）+选本 json（第 240 首——題/作者面；四联=存储拆联断言）+V018 存储面重建（八行=json=剥记
--   页面诗面断言）+fetch.log（卷214 3162 chars 在册凭证只断言不入引）+通鑑 75 卷（**两通鉴窗口**：
--   tj-217 天寶十三「前封丘尉高適為掌書記」全快照恰一·域空首引·窗口断言；tj-219 至德元「諫議大夫高適
--   諫，以為不可」全快照恰一·域空首引·窗口断言；tj-223 廣德面 V024 已引只对照断言；tj-219 余两面只登
--   拆账；「高適」tj5/hist8/ws3 拆账断言）+史部 14 文件（**本传零锚断言**：快照无「=高適=」锚——旧唐書
--   文苑下「唯高適官逹，自有傳」本传在别卷；快照里高適只寄在杜甫两传——**適卒寄面入引**：jts-卷190下
--   「乃遊東蜀依高適。旣至而適卒。」全hist恰一·域空首引；**吹台寄面入引**：xts-卷201「嘗從白及高適過
--   汴州，酒酣登吹台」全hist恰一·域空首引；開元天寳文士名位圈面 V031/V038 已引只对照不重开（域占）；
--   注家三面（虜酒千鍾/饑鷹側翅/麓堂詩話）只登不引）+全唐詩负证（净句八针全零；题面簇 qts=2）+既有迁移引文域逐句查重——在册零重开、复用源
--   在册前提全部生成时断言。**系年第七十一次判决**：两通鉴窗口只立该段纪年（际遇面与本诗送貶语境不
--   相连）——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（PERSON 双寄面：適卒面+吹台面）+
--   4 background_line（七律八行 **2/2/2/2**：scene→1,2 city→3,4 world→5,6 person→7,8，
--   绑 text-work-t300-240-ws 的 8 行）+ 恰零枚新建 source（复用四枚）+ 不碰 poetry_text_line。
-- 不做：**不新建任何 source**（audit 断言零枚、回滚零 source 删除）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「本传在快照外、异读全零、幕职与谏诤只是际遇面」）：
--   * **单枚校记只登两式**：主文入存储（V018 已择「即」）、异读全快照零面——两式账对齐断言，不裁决
--     谁「更对」；
--   * **转录面只登账不引**：vol214 锚+指针是快照事实，source-quantangshi-214 未立——不引卷面（诗体
--     在卷面零面——引无可引）；
--   * **类目即类目**：两行块/七言律詩闭域是整理者动作——不升格（V048）；
--   * **两通鉴窗口只立该段纪年**：天寶十三幕职/至德元谏诤——人物际遇面与本诗送貶语境不相连；
--     「封丘尉」与《封丘作》只登不并读；tj-223 面 V024 已引只对照不重开；
--   * **本传零锚**：旧唐書自注「自有傳」而传不在快照——不假装有人物传；快照里高適只寄在杜甫两传，
--     兩入引面（適卒面/吹台面）都是甫传行旅叙事里的侧面不是本传——零并读甫本事；名位圈面 V031/V038
--     已引只对照不重开（域占）；注家三面只登不引；
--   * 「通鉴无名/净句全零」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第五十二例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014–V018/V020–V027/V029/V032/V033/V035/V039/V042/V047–V049/V052/V053/V055–V095
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 95，不含 96
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-240-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-240','source-zizhi-tongjian-events',
--          'source-jiutangshu-wenyuan','source-xintangshu-wenyi');      -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-240-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-240-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-240';                                  -- 4（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-240-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id IN ('source-jiutangshu-wenyuan',
--          'source-xintangshu-wenyi');                                  -- 各恰 1（V016 立——未增）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-240'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-240';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-240-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V096_rollback.sql（按 id 全枚举删除；**零 source 删除**——本迁移零新建；
--   ws-t300-240 系 V018 所立、tongjian-events 系 V015 所立、jiutangshu-wenyuan/xintangshu-wenyi
--   系 V016 所立——绝不删；work-t300-240 本体与其 text_line 8 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-240-scene' AS id, 'BACKGROUND' AS entity_type, '240-scene' AS slug, '眼前：八行送貶与一枚校记' AS title, '四层处境背景（阶段 D 第 77 首·七律八行 **2/2/2/2**——V090/V093/V094 同形制谱系）；史实句均有逐字引证；系年第七十一次判决（两通鉴窗口只立该段纪年——天寶十三幕职/至德元谏诤——皆人物际遇面与本诗送貶语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第七枚）**——复用四枚（ws-t300-240 V018 立/tongjian-events V015 立/jiutangshu-wenyuan V016 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记入面单枚（V093 单枚最小形态第二枚）**（全页 {{另|}} 恰一枚·末联「聖代{{另|即|祗}}今多雨露」·剥主文后页面诗面=存储=json 四联逐字全同·异读「聖代祗今多雨露」全快照四域全零）；**净句八针三库全零**（全零制——连卷面也无句面·与 V095 卷面恰一成两制）；**转录面只登账（V090 判例第五枚）**（vol214 紧排形锚+指针各恰一·source-quantangshi-214 未立 ledgered not quoted·题面簇 qts2/ws2/tj0/hist0 拆账）；category 两行块 32 页/七律 38 页闭域（整理者动作不升格 V048）；**两通鉴窗口**（tj-217 天寶十三「前封丘尉高適為掌書記」幕职面+tj-219 至德元「諫議大夫高適諫」谏诤面——各恰一·域空首引·tj-223 面 V024 已引只对照·tj-219 余两面只登拆账·高適 tj5/hist8/ws3 拆账）；**本传零锚+两寄面入引**（快照无「=高適=」锚断言——旧唐書「自有傳」在别卷·快照里高適只寄在杜甫两传·jts-190下 甫传適卒寄面入引·xts-201 甫传吹台寄面入引（皆零并读甫本事）·名位圈面 V031/V038 已引只对照不重开（域占）·注家三面只登不引·V018 署名 LIKELY 零重开）；正文第二引第四十四例零重开；KNOWN 零如实记录第五十二例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-240-city' AS id, 'BACKGROUND' AS entity_type, '240-city' AS slug, '这座城：选本页路与卷面转录' AS title, '四层处境背景（阶段 D 第 77 首·七律八行 **2/2/2/2**——V090/V093/V094 同形制谱系）；史实句均有逐字引证；系年第七十一次判决（两通鉴窗口只立该段纪年——天寶十三幕职/至德元谏诤——皆人物际遇面与本诗送貶语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第七枚）**——复用四枚（ws-t300-240 V018 立/tongjian-events V015 立/jiutangshu-wenyuan V016 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记入面单枚（V093 单枚最小形态第二枚）**（全页 {{另|}} 恰一枚·末联「聖代{{另|即|祗}}今多雨露」·剥主文后页面诗面=存储=json 四联逐字全同·异读「聖代祗今多雨露」全快照四域全零）；**净句八针三库全零**（全零制——连卷面也无句面·与 V095 卷面恰一成两制）；**转录面只登账（V090 判例第五枚）**（vol214 紧排形锚+指针各恰一·source-quantangshi-214 未立 ledgered not quoted·题面簇 qts2/ws2/tj0/hist0 拆账）；category 两行块 32 页/七律 38 页闭域（整理者动作不升格 V048）；**两通鉴窗口**（tj-217 天寶十三「前封丘尉高適為掌書記」幕职面+tj-219 至德元「諫議大夫高適諫」谏诤面——各恰一·域空首引·tj-223 面 V024 已引只对照·tj-219 余两面只登拆账·高適 tj5/hist8/ws3 拆账）；**本传零锚+两寄面入引**（快照无「=高適=」锚断言——旧唐書「自有傳」在别卷·快照里高適只寄在杜甫两传·jts-190下 甫传適卒寄面入引·xts-201 甫传吹台寄面入引（皆零并读甫本事）·名位圈面 V031/V038 已引只对照不重开（域占）·注家三面只登不引·V018 署名 LIKELY 零重开）；正文第二引第四十四例零重开；KNOWN 零如实记录第五十二例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-240-world' AS id, 'BACKGROUND' AS entity_type, '240-world' AS slug, '这个天下：幕职与谏诤两窗口' AS title, '四层处境背景（阶段 D 第 77 首·七律八行 **2/2/2/2**——V090/V093/V094 同形制谱系）；史实句均有逐字引证；系年第七十一次判决（两通鉴窗口只立该段纪年——天寶十三幕职/至德元谏诤——皆人物际遇面与本诗送貶语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第七枚）**——复用四枚（ws-t300-240 V018 立/tongjian-events V015 立/jiutangshu-wenyuan V016 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记入面单枚（V093 单枚最小形态第二枚）**（全页 {{另|}} 恰一枚·末联「聖代{{另|即|祗}}今多雨露」·剥主文后页面诗面=存储=json 四联逐字全同·异读「聖代祗今多雨露」全快照四域全零）；**净句八针三库全零**（全零制——连卷面也无句面·与 V095 卷面恰一成两制）；**转录面只登账（V090 判例第五枚）**（vol214 紧排形锚+指针各恰一·source-quantangshi-214 未立 ledgered not quoted·题面簇 qts2/ws2/tj0/hist0 拆账）；category 两行块 32 页/七律 38 页闭域（整理者动作不升格 V048）；**两通鉴窗口**（tj-217 天寶十三「前封丘尉高適為掌書記」幕职面+tj-219 至德元「諫議大夫高適諫」谏诤面——各恰一·域空首引·tj-223 面 V024 已引只对照·tj-219 余两面只登拆账·高適 tj5/hist8/ws3 拆账）；**本传零锚+两寄面入引**（快照无「=高適=」锚断言——旧唐書「自有傳」在别卷·快照里高適只寄在杜甫两传·jts-190下 甫传適卒寄面入引·xts-201 甫传吹台寄面入引（皆零并读甫本事）·名位圈面 V031/V038 已引只对照不重开（域占）·注家三面只登不引·V018 署名 LIKELY 零重开）；正文第二引第四十四例零重开；KNOWN 零如实记录第五十二例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-240-person' AS id, 'BACKGROUND' AS entity_type, '240-person' AS slug, '这个人：两寄面与本传零锚' AS title, '四层处境背景（阶段 D 第 77 首·七律八行 **2/2/2/2**——V090/V093/V094 同形制谱系）；史实句均有逐字引证；系年第七十一次判决（两通鉴窗口只立该段纪年——天寶十三幕职/至德元谏诤——皆人物际遇面与本诗送貶语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第七枚）**——复用四枚（ws-t300-240 V018 立/tongjian-events V015 立/jiutangshu-wenyuan V016 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记入面单枚（V093 单枚最小形态第二枚）**（全页 {{另|}} 恰一枚·末联「聖代{{另|即|祗}}今多雨露」·剥主文后页面诗面=存储=json 四联逐字全同·异读「聖代祗今多雨露」全快照四域全零）；**净句八针三库全零**（全零制——连卷面也无句面·与 V095 卷面恰一成两制）；**转录面只登账（V090 判例第五枚）**（vol214 紧排形锚+指针各恰一·source-quantangshi-214 未立 ledgered not quoted·题面簇 qts2/ws2/tj0/hist0 拆账）；category 两行块 32 页/七律 38 页闭域（整理者动作不升格 V048）；**两通鉴窗口**（tj-217 天寶十三「前封丘尉高適為掌書記」幕职面+tj-219 至德元「諫議大夫高適諫」谏诤面——各恰一·域空首引·tj-223 面 V024 已引只对照·tj-219 余两面只登拆账·高適 tj5/hist8/ws3 拆账）；**本传零锚+两寄面入引**（快照无「=高適=」锚断言——旧唐書「自有傳」在别卷·快照里高適只寄在杜甫两传·jts-190下 甫传適卒寄面入引·xts-201 甫传吹台寄面入引（皆零并读甫本事）·名位圈面 V031/V038 已引只对照不重开（域占）·注家三面只登不引·V018 署名 LIKELY 零重开）；正文第二引第四十四例零重开；KNOWN 零如实记录第五十二例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-240-scene' AS id, 'bg-240-scene' AS subject_id, 'context' AS property_key, '校记入面单枚（V093 单枚最小形态第二枚）：全页 {{另|}} 恰一枚断言（末联「聖代{{另|即|祗}}今多雨露」）；剥主文后页面诗面=存储八行=选本 json 四联逐字全同断言（生成段）；异读「聖代祗今多雨露」全快照四域全零断言；净句八针通鑑/史部/全唐詩全零断言（全零制——与 V095 卷面恰一成两制）；正文第二引第四十四例零重开（V018 句读式不重开断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-240-city' AS id, 'bg-240-city' AS subject_id, 'context' AS property_key, 'ws 路复用+转录面只登账（V090 判例第五枚）：source-ws-t300-240（V018 立）复用断言；vol214 紧排形锚+转录指针 qts-wide 各恰一断言（逐字节登记）·source-quantangshi-214 未立（ledgered not quoted）；题面簇 qts2/ws2/tj0/hist0 拆账；页头八行 times 行域空首引+notes 行 Textquality|75%+↑ 回指（162 页闭域断言）；category 两行（32 页/38 页闭域断言——整理者动作不升格 V048）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-240-world' AS id, 'bg-240-world' AS subject_id, 'context' AS property_key, '**两通鉴窗口**：W1 tj-217 天寶十三哥舒翰幕职面「前封丘尉高適為掌書記」（全快照恰一·域空首引·窗口断言·封丘尉只登不并读）+ W2 tj-219 至德元永王璘谏诤面（全快照恰一·域空首引·窗口断言）；tj-223 廣德面 V024 已引只对照断言；tj-219 余两面只登拆账；「高適」tj5/hist8/ws3 拆账断言；净句八针三库全零；系年第七十一次判决两窗口只立该段纪年（际遇面与本诗送貶语境不相连）——零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-240-person' AS id, 'bg-240-person' AS subject_id, 'context' AS property_key, '**本传零锚+两寄面入引**：快照无高適本传锚断言（=高適==0——旧唐書「自有傳」在别卷不在快照）；jts-190下 甫传内適卒寄面「乃遊東蜀依高適。旣至而適卒。」入引（全hist恰一·域空首引·零并读甫本事）+xts-201 甫传吹台寄面入引（全hist恰一·域空首引·零并读甫本事）；名位圈面 V031/V038 已引只对照不重开（域占）；注家三面只登不引；V018 署名 LIKELY 零重开；**恰零枚新建 source（V083 同型第七枚）**——复用 ws-t300-240/tongjian-events/jiutangshu-wenyuan/xintangshu-wenyi 四枚——audit 零 INSERT/回滚零 source 删除；KNOWN 零如实记录第五十二例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-240-scene' AS subject_id, 'context' AS property_key, 'claim-bg-240-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-240-city' AS subject_id, 'context' AS property_key, 'claim-bg-240-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-240-world' AS subject_id, 'context' AS property_key, 'claim-bg-240-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-240-person' AS subject_id, 'context' AS property_key, 'claim-bg-240-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-240-scene' AS id, 'work-t300-240' AS work_id, 'SCENE' AS layer, '**校记入面单枚（V093 单枚最小形态第二枚）**：全页 {{另|}} **恰一枚**断言——末联「聖代{{另|即|祗}}今多雨露」；剥主文（「即」）后页面诗面=V018 存储八行=选本 json 四联**逐字全同**断言（生成段）；异读「聖代祗今多雨露」全快照四域**全零**断言。净句八针通鑑/史部/全唐詩**全零**断言——此诗连《全唐詩》卷面都没有句面（全零制——与 V095 卷面恰一成两制）。**正文第二引第四十四例**：V018 句读式「嗟君此別意何如，……暫時分手莫躊躇。」一引在先零重开硬断言——本迁移引存原样面（校记原样在面内），句读式不再入引。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-240-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-240-city' AS id, 'work-t300-240' AS work_id, 'CITY' AS layer, '**ws 路复用+转录面只登账（V090 判例第五枚）**：此诗 V018 走选本页路——source-ws-t300-240（V018 立）复用断言；《全唐詩》卷面只转录不存诗体：vol214 锚「==[[送李少府貶峽中王少府貶長沙]]==」+转录指针「{{:送李少府貶峽中王少府貶長沙}}」（qts-wide 各恰一断言·逐字节登记）——**source-quantangshi-214 未立（ledgered not quoted）**。题面簇 qts=2（锚+指针）/ws=2（title 行+notes 回指链）/tj=hist=0 拆账。页头八行含「| times    = 唐」域空首引；notes 行 {{Textquality|75%}}+↑ 回指卷214（75% 162 页闭域断言）；category 两行（两行块 32 页/七言律詩 38 页闭域断言）——类目是整理者动作（非史料声明、不升格 V048）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-240-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-240-world' AS id, 'work-t300-240' AS work_id, 'WORLD' AS layer, '**两通鉴窗口（幕职面与谏诤面）**：W1 tj-217 天寶十三年「前封丘尉高適為掌書記」（哥舒翰幕职面——全快照恰一·域空首引·窗口断言；「封丘尉」即高適《封丘作》之职——只登不并读本诗）；W2 tj-219 至德元年「諫議大夫高適諫，以為不可」（永王璘分鎮谏诤面——全快照恰一·域空首引·窗口断言）。tj-223 廣德「西川節度使高適不能救」面 **V024 已引只对照不重开**断言；tj-219 余两面（召謀江東/安陸會盟）只登拆账；「高適」tj5/hist8/ws3 拆账。净句八针三库全零。**系年第七十一次判决**：两窗口只立该段纪年（天寶十三幕职/至德元谏诤——皆人物际遇面，与本诗送貶语境不相连）——**零铸造不变量**——不主张本诗作于任何年。' AS body_text, 'SENIOR' AS audience, 'claim-bg-240-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-240-person' AS id, 'work-t300-240' AS work_id, 'PERSON' AS layer, '**本传零锚+两寄面入引**：快照十四史文件**无高適本传锚**断言（「=高適=」=0——旧唐書文苑下卷明言「唯高適官逹，自有傳」，其本传在别卷不在本快照；无锚即无锚）。快照里高適只寄在杜甫两传，入引两面**皆寄面**：①旧唐書卷190下 甫传内適卒寄面「乃遊東蜀依高適。旣至而適卒。」（甫入蜀依適而適已卒——高適卒面寄在甫传行旅叙事——全hist恰一·域空首引·零并读甫本事）；②新唐書卷201 甫传吹台面「嘗從白及高適過汴州，酒酣登吹台，慷慨懷古」（全hist恰一·域空首引·零并读甫本事）。開元天寳文士名位圈面（崔顥/王昌齡/高適/孟浩然「皆名位不振」）**V031/V038 已引只对照不重开**断言（域占只登不引第三因）；注家三面（虜酒千鍾/饑鷹側翅/麓堂詩話）只登不引。V018 署名 claim 挂 LIKELY 零重开。**恰零枚新建 source（V083 同型第七枚）**——复用四枚：source-ws-t300-240（V018 立）/source-zizhi-tongjian-events（V015 立）/source-jiutangshu-wenyuan（V016 立——適卒寄面之本）/source-xintangshu-wenyi（V016 立——吹台面之本）；audit 断言本文件零 source INSERT、回滚零 source 删除。**KNOWN 零如实记录第五十二例**（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-240-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（PERSON 双源：名位面+吹台寄面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-240-scene' AS claim_id, 'source-ws-t300-240' AS source_id, '选本页 <poem> 联名面存原样（校记一枚原样在面内——**单枚校记账**在生成段；V018 句读式零重开不碰；此页源 V018 已立——复用零新建）' AS locator, '<poem>
嗟君此別意何如，駐馬銜桮問謫居。
巫峽啼猿數行淚，衡陽歸雁幾封書。
青楓江上秋天遠，白帝城邊古木疎。
聖代{{另|即|祗}}今多雨露，暫時分手莫躊躇。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-240-city' AS claim_id, 'source-ws-t300-240' AS source_id, '页头 header 八行（times 行域空首引/notes 行 {{Textquality|75%}}+↑ 回指卷214——整行域空首引）+category 两行（两行块 32 页/七言律詩 38 页闭域断言——整理者动作非史料声明、不升格 V048；转录面锚/指针各恰一拆账断言在生成段——source-quantangshi-214 未立 ledgered not quoted）' AS locator, '{{header
| title    = 送李少府貶峽中王少府貶長沙
| section  = 
| author   = 高適
| times    = 唐
| previous = 
| next     = 
| notes    = {{Textquality|75%}}↑ [[全唐詩/卷214#送李少府貶峽中王少府貶長沙|全唐詩·卷214]]……[[Category:唐詩]]
[[Category:七言律詩]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-240-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '两通鉴窗口：天寶十三哥舒翰幕职（tj-217·全快照恰一·域空首引·窗口断言）……至德元永王璘谏诤（tj-219·全快照恰一·域空首引·窗口断言）；tj-223 面 V024 已引只对照；tj-219 余两面只登拆账；高適 tj5/hist8/ws3 拆账；零铸造不变量' AS locator, '前封丘尉高適為掌書記……諫議大夫高適諫，以為不可' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-240-person' AS claim_id, 'source-jiutangshu-wenyuan' AS source_id, '旧唐書卷190下 甫传内適卒寄面「乃遊東蜀依高適。旣至而適卒。」（高適卒面寄在甫传行旅叙事——全hist恰一·域空首引·零并读甫本事）；本传零锚断言（「自有傳」在别卷不在快照）+名位圈面 V031/V038 已占只对照断言在生成段；本源 V016 已立——复用零新建' AS locator, '乃遊東蜀依高適。旣至而適卒。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-240-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, '新唐書卷201 杜甫传内高適寄面「嘗從白及高適過汴州，酒酣登吹台」（寄面——全hist恰一·域空首引·零并读杜甫本事）；本源 V016 已立——复用零新建' AS locator, '嘗從白及高適過汴州，酒酣登吹台，慷慨懷古，人莫測也。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七律八行 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-240-scene' AS background_id, 'text-work-t300-240-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-240-scene' AS background_id, 'text-work-t300-240-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-240-city' AS background_id, 'text-work-t300-240-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-240-city' AS background_id, 'text-work-t300-240-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-240-world' AS background_id, 'text-work-t300-240-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-240-world' AS background_id, 'text-work-t300-240-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-240-person' AS background_id, 'text-work-t300-240-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-240-person' AS background_id, 'text-work-t300-240-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 96, 'Gao Shi''s "Seeing Off Vice-Prefect Li, Demoted to the Gorges, and Vice-Prefect Wang, Demoted to Changsha" (work-t300-240) background layers (stage-D poem 77; seven-character regulated verse, eight lines, bgline mapping 2/2/2/2 — same lineage as V090/V093/V094). Dating verdict seventy-first: the two Tongjian windows establish only their own segments'' chronology (Tianbao 13 — Gao Shi serving on Geshu Han''s staff as a former commandant of Fengqiu; Zhide 1st year — his remonstrance against Prince Yong''s regional command) — career faces, unconnected to the poem''s farewell-to-demotion context — zero minting, no claim about the poem''s date. NEW SOURCE, exactly ZERO: seventh zero-new-source migration of the V083 type — four reused: source-ws-t300-240 (V018), source-zizhi-tongjian-events (V015), source-jiutangshu-wenyuan (V016), source-xintangshu-wenyi (V016); audit asserts zero poetry_source INSERT / zero source deletions. SINGLE-MARKER collation face (second instance of V093''s minimal form): exactly one {{另|}} on the page ("聖代{{另|即|祗}}今多雨露"); after stripping to the main reading, the page poem face = V018 stored lines = selection-json couplets byte-identical; the variant reading appears zero times across the whole snapshot. The 8 net-sentence needles are zero across all three corpora — this poem has no sentence face even in the Quanshi volume face (the all-zero regime, contrasted with V095''s exactly-once). TRANSCLUSION FACE, LEDGERED (fifth instance of the V090 precedent): vol214 carries the tight anchor + pointer (each exactly once qts-wide); source-quantangshi-214 NOT established. PERSON: NO own-biography anchor in the snapshot (asserted — the Old Tang Book itself says "only Gao Shi reached high office; he has his own biography", but that biography is outside these 14 files); inside the snapshot Gao Shi exists only borrowed inside Du Fu''s two biographies — two quoted borrowed faces: JTS 190 lower, inside Du Fu''s travel narrative ("he travelled to East Shu to rely on Gao Shi; by the time he arrived, Gao Shi had died") and XTS 201 (climbing the Blowing Terrace drunk with Li Bai and Gao Shi) — both with zero merging into Du Fu''s story. The Kaiyuan/Tianbao literary-reputation circle face is ledgered but NOT quoted (V031/V038 already cited it — occupied domain, comparison only); the Guangde face likewise (V024); the commentator faces stay ledgered. KNOWN zero honestly recorded (fifty-second instance); body use-ceiling forty-fourth instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 96);
COMMIT;
