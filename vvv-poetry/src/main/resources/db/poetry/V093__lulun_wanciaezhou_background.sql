-- V093：盧綸《晚次鄂州》(work-t300-131) 四层背景（阶段 D 第 74 首·校记单枚与本传同名朝）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052、V053、V055–V092 已执行
--       （work-t300-131 与其 text-work-t300-131-ws 八行（version_code=ws-raw——V018 立此诗正文
--       走选本页路：维基文库页面 晚次鄂州，底本 全唐詩；存储八行=选本 json 四联=**页面剥记面**
--       逐字全同（生成断言——校记入面单枚：页面 {{另|}} 恰一处（三湘行 {{另|衰|愁}}），剥记后与
--       存储全同——V089/V092 同制最小形态）；claim-t300-131-text 之 KNOWN 句读式「雲開遠見漢陽城，
--       ……更堪江上鼓鼙聲。」在册零重开不碰；source-ws-t300-131（V018 立）、
--       source-zizhi-tongjian-events（V015 立）、source-xintangshu-wenyi（V016 立——本传面之本）
--       都是既有行——**本迁移恰零枚新建 source（V083 同型第五枚）**——audit 断言本文件零
--       poetry_source INSERT、回滚零 source 删除；person-tang-lu-lun 挂 PENDING 署名（V018）；
--       判例在册句（V018 131/283/296/298/300 句读式、V033「文章李益」辨面、V092 附韓翃诸面与
--       大暦十才子目、V089–V091 岑面与通鑑窗句——只对照不重开）。
--
-- 数据源（可复现）：emit_v093.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/晚次鄂州.txt（<poem> 四联名面·{{另|}} 恰一（三湘行）；剥记面与存储/json 逐字全同；
--   title/author 行域空；notes 行 ↑ 回指 vol279+尾缀系年注「至德中作」（ws 本页独有断言）；
--   category 两行——七言律詩 38 页闭域含本页）；全唐詩快照卷279（锚「==[[晚次鄂州]]==」+指针
--   「{{:晚次鄂州}}」各 qts-wide 恰一——**转录面只登账**：诗体在卷面零面·净句八针全零断言——
--   source-quantangshi-279 未立 ledgered not quoted）+选本 json（第 131 首——題/作者面；四联=
--   存储拆联断言）+V018 存储面重建（八行=选本 json 四联=页面剥记面断言）+fetch.log（卷279 2915
--   chars 在册凭证只断言不入引）+通鑑 75 卷（**两通鉴鄂州窗口**：tj-229 興元元年「使其驍將董侍
--   募死士七千人襲鄂州，刺史李兼偃旗臥鼓閉門以待之。」全快照恰一·域空首引·窗口断言；tj-253 乾符
--   四年「王仙芝陷鄂州。」全快照恰一·域空首引·窗口断言；「鄂州」tj×19/hist×5、「漢陽」tj×4 皆
--   封爵面/hist=0、「鼓鼙」tj=hist=0（qts=4 他诗面）拆账断言）+史部 14 文件（**新唐書本传面入引**：
--   xts-203 ==盧綸== 锚+「盧綸字允言，河中蒲人。避天寶亂，客鄱陽。」+「坐與王縉善，久不調。」+
--   「異日問渠牟：『盧綸、李益何在？』答曰：『綸從渾瑊在河中。』驛召之，會卒。」——各全hist恰一·
--   域空首引；**旧史零面**：「盧綸」jts 全零断言；xts-203 盧綸恰四断言（锚/起句/渠牟问/才子目））+
--   全唐詩负证（净句八针全零；异读「三湘愁鬢逢秋色」全快照含 ws 全零）+既有迁移引文域逐句查重——
--   在册零重开、复用源在册前提全部生成时断言。**系年第六十八次判决**：两通鉴窗口只立该段纪年+页面
--   系年注「至德中作」只登不铸——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 4 组逐字引用（(claim,source) 主键每对恰一行）+
--   4 background_line（七律八行 **2/2/2/2**：scene→1,2 city→3,4 world→5,6 person→7,8，
--   绑 text-work-t300-131-ws 的 8 行）+ 恰零枚新建 source（复用三枚）+ 不碰 poetry_text_line。
-- 不做：**不新建任何 source**（audit 断言零枚、回滚零 source 删除）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——
--   页面 notes 自带「至德中作」注记也不铸（只登不铸见上）——见下。
--
-- 诚实边界（这首的边界是「一校记不裁决、卷面只转录、页面注记不铸年、传面不并读」）：
--   * **校记即校记**：一枚 {{另|}} 照登；剥记面=存储=json 三面逐字全同是快照现状，只断言不解释；
--     异读「三湘愁鬢逢秋色」全快照零面即零面；
--   * **转录面只登账不引**：vol279 锚+指针是快照事实，source-quantangshi-279 未立——不引卷面
--     （诗体在卷面零面——引无可引）；
--   * **页面系年注只登不铸**：「至德中作」是整理者注记——不升格为 time.span、不与通鑑窗口拼年
--     （V048 之系年版——本库第一次遇页面自带年代注，边界照守）；
--   * **两通鉴窗口只立该段纪年**：興元一襲城/乾符四陷城——与诗末联「鼓鼙聲」是字面回声不是史实
--     关联（对照不并读）；窗口与本诗语境不相连（零铸造不变量）；
--   * **本传面照登不并读**：避亂/王縉案/驿召会卒都是传文记载——不引申为本诗本事；才子目 V092
--     已引不重开；「文章李益」面 V033 已引只对照；旧史零面即零面；
--   * 「通鉴无名/净句全零」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第四十九例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014–V018/V020–V027/V032/V033/V035/V039/V042/V047–V049/V052/V053/V055–V092
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 92，不含 93
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-131-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-131','source-zizhi-tongjian-events',
--                                             'source-xintangshu-wenyi');  -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-131-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-131-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-131';                                  -- 4（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-131-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id='source-xintangshu-wenyi';  -- 恰 1（V016 立——未增）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-131'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0——页面注记不铸）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-131';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-131-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V093_rollback.sql（按 id 全枚举删除；**零 source 删除**——本迁移零新建；
--   ws-t300-131/tongjian-events/xintangshu-wenyi 系 V018/V015/V016 所立——绝不删；
--   work-t300-131 本体与其 text_line 8 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-131-scene' AS id, 'BACKGROUND' AS entity_type, '131-scene' AS slug, '眼前：三湘一校记' AS title, '四层处境背景（阶段 D 第 74 首·七律八行 **2/2/2/2**——V090 同形制谱系）；史实句均有逐字引证；系年第六十八次判决（两通鉴鄂州窗口只立该段纪年——興元一襲城/乾符四陷城——页面自带系年注「至德中作」只登不铸——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第五枚）**——复用三枚（ws-t300-131 V018 立/tongjian-events V015 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记入面单枚（V089/V092 制第三枚·最小形态）**（全页 {{另|}} 恰一断言·三湘行 {{另|衰|愁}}·存储=选本 json=页面剥记面逐字全同·异读「三湘愁鬢逢秋色」全快照全零断言·只登记不裁决）；**转录面只登账（V090 判例第三枚）**（vol279 锚+指针各恰一·净句八针 118 卷全零——source-quantangshi-279 未立 ledgered not quoted·「晚次鄂州」qts2/ws2/tj0/hist0 拆账）；**页面自带系年注新面型**（notes 尾缀「至德中作」ws 本页独有/qts=tj=0——只登记不铸造）；**两通鉴鄂州窗口**（興元一偃旗臥鼓/乾符四陷城——各恰一·域空首引·与诗末联字面对照不并读——鄂州 tj19/hist5·漢陽 tj4 封爵面/hist0·鼓鼙 tj=hist=0 拆账）；**新唐書本传面入引**（盧綸本传锚+起句+王縉案+渠牟问答驿召会卒——各全hist恰一·域空首引·大暦十才子目 V092 已引不重开·「文章李益」面 V033 已引只对照·旧史 jts 零面断言·V018 署名 PENDING 零重开）；净句八针通鑑/史部/全唐詩全零；正文第二引第四十一例零重开；KNOWN 零如实记录第四十九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-131-city' AS id, 'BACKGROUND' AS entity_type, '131-city' AS slug, '这座城：转录面与至德中作' AS title, '四层处境背景（阶段 D 第 74 首·七律八行 **2/2/2/2**——V090 同形制谱系）；史实句均有逐字引证；系年第六十八次判决（两通鉴鄂州窗口只立该段纪年——興元一襲城/乾符四陷城——页面自带系年注「至德中作」只登不铸——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第五枚）**——复用三枚（ws-t300-131 V018 立/tongjian-events V015 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记入面单枚（V089/V092 制第三枚·最小形态）**（全页 {{另|}} 恰一断言·三湘行 {{另|衰|愁}}·存储=选本 json=页面剥记面逐字全同·异读「三湘愁鬢逢秋色」全快照全零断言·只登记不裁决）；**转录面只登账（V090 判例第三枚）**（vol279 锚+指针各恰一·净句八针 118 卷全零——source-quantangshi-279 未立 ledgered not quoted·「晚次鄂州」qts2/ws2/tj0/hist0 拆账）；**页面自带系年注新面型**（notes 尾缀「至德中作」ws 本页独有/qts=tj=0——只登记不铸造）；**两通鉴鄂州窗口**（興元一偃旗臥鼓/乾符四陷城——各恰一·域空首引·与诗末联字面对照不并读——鄂州 tj19/hist5·漢陽 tj4 封爵面/hist0·鼓鼙 tj=hist=0 拆账）；**新唐書本传面入引**（盧綸本传锚+起句+王縉案+渠牟问答驿召会卒——各全hist恰一·域空首引·大暦十才子目 V092 已引不重开·「文章李益」面 V033 已引只对照·旧史 jts 零面断言·V018 署名 PENDING 零重开）；净句八针通鑑/史部/全唐詩全零；正文第二引第四十一例零重开；KNOWN 零如实记录第四十九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-131-world' AS id, 'BACKGROUND' AS entity_type, '131-world' AS slug, '这个天下：鄂州两通鉴窗口' AS title, '四层处境背景（阶段 D 第 74 首·七律八行 **2/2/2/2**——V090 同形制谱系）；史实句均有逐字引证；系年第六十八次判决（两通鉴鄂州窗口只立该段纪年——興元一襲城/乾符四陷城——页面自带系年注「至德中作」只登不铸——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第五枚）**——复用三枚（ws-t300-131 V018 立/tongjian-events V015 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记入面单枚（V089/V092 制第三枚·最小形态）**（全页 {{另|}} 恰一断言·三湘行 {{另|衰|愁}}·存储=选本 json=页面剥记面逐字全同·异读「三湘愁鬢逢秋色」全快照全零断言·只登记不裁决）；**转录面只登账（V090 判例第三枚）**（vol279 锚+指针各恰一·净句八针 118 卷全零——source-quantangshi-279 未立 ledgered not quoted·「晚次鄂州」qts2/ws2/tj0/hist0 拆账）；**页面自带系年注新面型**（notes 尾缀「至德中作」ws 本页独有/qts=tj=0——只登记不铸造）；**两通鉴鄂州窗口**（興元一偃旗臥鼓/乾符四陷城——各恰一·域空首引·与诗末联字面对照不并读——鄂州 tj19/hist5·漢陽 tj4 封爵面/hist0·鼓鼙 tj=hist=0 拆账）；**新唐書本传面入引**（盧綸本传锚+起句+王縉案+渠牟问答驿召会卒——各全hist恰一·域空首引·大暦十才子目 V092 已引不重开·「文章李益」面 V033 已引只对照·旧史 jts 零面断言·V018 署名 PENDING 零重开）；净句八针通鑑/史部/全唐詩全零；正文第二引第四十一例零重开；KNOWN 零如实记录第四十九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-131-person' AS id, 'BACKGROUND' AS entity_type, '131-person' AS slug, '这个人：新唐书本传' AS title, '四层处境背景（阶段 D 第 74 首·七律八行 **2/2/2/2**——V090 同形制谱系）；史实句均有逐字引证；系年第六十八次判决（两通鉴鄂州窗口只立该段纪年——興元一襲城/乾符四陷城——页面自带系年注「至德中作」只登不铸——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第五枚）**——复用三枚（ws-t300-131 V018 立/tongjian-events V015 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记入面单枚（V089/V092 制第三枚·最小形态）**（全页 {{另|}} 恰一断言·三湘行 {{另|衰|愁}}·存储=选本 json=页面剥记面逐字全同·异读「三湘愁鬢逢秋色」全快照全零断言·只登记不裁决）；**转录面只登账（V090 判例第三枚）**（vol279 锚+指针各恰一·净句八针 118 卷全零——source-quantangshi-279 未立 ledgered not quoted·「晚次鄂州」qts2/ws2/tj0/hist0 拆账）；**页面自带系年注新面型**（notes 尾缀「至德中作」ws 本页独有/qts=tj=0——只登记不铸造）；**两通鉴鄂州窗口**（興元一偃旗臥鼓/乾符四陷城——各恰一·域空首引·与诗末联字面对照不并读——鄂州 tj19/hist5·漢陽 tj4 封爵面/hist0·鼓鼙 tj=hist=0 拆账）；**新唐書本传面入引**（盧綸本传锚+起句+王縉案+渠牟问答驿召会卒——各全hist恰一·域空首引·大暦十才子目 V092 已引不重开·「文章李益」面 V033 已引只对照·旧史 jts 零面断言·V018 署名 PENDING 零重开）；净句八针通鑑/史部/全唐詩全零；正文第二引第四十一例零重开；KNOWN 零如实记录第四十九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-131-scene' AS id, 'bg-131-scene' AS subject_id, 'context' AS property_key, '校记入面单枚（V089/V092 制第三枚）：全页 {{另|}} 恰一断言（三湘行 {{另|衰|愁}}）；存储面（V018 八行）取主读=剥记面逐字全同断言（生成段）；异读「三湘愁鬢逢秋色」全快照全零断言；正文第二引第四十一例零重开（V018 句读式不重开断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-131-city' AS id, 'bg-131-city' AS subject_id, 'context' AS property_key, '转录面只登账（V090 判例第三枚）：vol279 锚+转录指针 qts-wide 各恰一断言；净句八针 118 卷全零断言（source-quantangshi-279 未立·ledgered not quoted）；「晚次鄂州」题面簇 qts2/ws2/tj0/hist0 拆账；**页面自带系年注**：notes 行尾缀「至德中作」全快照本页独有断言（ws1/qts0/tj0）——只登记不铸造（不挂 time.span·V048 系年版）；ws 页头 header 七行整块域空首引；category 两行（七言律詩38 页闭域含本页——整理者动作不升格）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-131-world' AS id, 'bg-131-world' AS subject_id, 'context' AS property_key, '**两通鉴鄂州窗口对照面**：W1 tj-229 興元元年袭鄂州/偃旗臥鼓面（全快照恰一·域空首引·窗口断言）+ W2 tj-253 乾符四年王仙芝陷鄂州面（全快照恰一·域空首引·窗口断言）；诗末联鼓鼙聲与 W1 字面对照不并读；「鼓鼙」tj0/hist0（qts4 他诗面）+「鄂州」tj19/hist5+「漢陽」tj4 皆封爵面/hist0 拆账断言；净句八针通鑑/史部全零；系年第六十八次判决两窗口只立该段纪年+页面注记只登不铸——零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-131-person' AS id, 'bg-131-person' AS subject_id, 'context' AS property_key, '**新唐書本传面入引**：xts-203 盧綸本传锚+起句（避亂客鄱陽）+王縉案面+渠牟问答面（驿召会卒）——各全hist恰一·域空首引；大暦十才子目 V092 已引只登不重开；「文章李益」辨面 V033 已引只对照；旧史零面 jts 全零断言；V018 署名 PENDING 零重开；**恰零枚新建 source（V083 同型第五枚）**——复用 ws-t300-131/tongjian-events/xintangshu-wenyi（V016）——audit 零 INSERT/回滚零 source 删除；KNOWN 零如实记录第四十九例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-131-scene' AS subject_id, 'context' AS property_key, 'claim-bg-131-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-131-city' AS subject_id, 'context' AS property_key, 'claim-bg-131-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-131-world' AS subject_id, 'context' AS property_key, 'claim-bg-131-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-131-person' AS subject_id, 'context' AS property_key, 'claim-bg-131-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-131-scene' AS id, 'work-t300-131' AS work_id, 'SCENE' AS layer, '**校记入面单枚（V089/V092 制第三枚·最小形态）**：全页 {{另|}} **恰一**断言——只在第三联「三湘{{另|衰|愁}}鬢逢秋色」；存储面（V018 八行）取主读「三湘衰鬢逢秋色」，剥记面与存储逐字全同（生成断言）；异读「三湘愁鬢逢秋色」全快照**全零**断言（含 ws——只在此页以标记形态存在）。**只登记不裁决**。**正文第二引第四十一例**：V018 句读式「雲開遠見漢陽城，……更堪江上鼓鼙聲。」一引在先零重开硬断言。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-131-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-131-city' AS id, 'work-t300-131' AS work_id, 'CITY' AS layer, '**转录面只登账（V090 判例第三枚）**：此诗在《全唐詩》卷面**无正文**——vol279 只锚「==[[晚次鄂州]]==」+ 转录指针「{{:晚次鄂州}}」（qts-wide 各恰一断言）；净句八针 118 卷**全零**断言——**source-quantangshi-279 未立（ledgered not quoted）**。「晚次鄂州」题面簇 qts=2（锚+指针）/ws=2（title 行+notes 回指链）/tj=hist=0 拆账。**页面自带系年注（新面型）**：notes 行尾缀「至德中作」——整理者系年注记，全快照 ws 只此一页/qts=tj=0 断言；整行（含 ↑ 回指）域空首引，**只登记不铸造**——不给 work 挂 time.span（V048 整理者动作不升格之系年版）。category 两行（七言律詩 38 页闭域含本页；单行类目 V065/V078/V079/V081 已册——只引整块）整理者动作不升格。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-131-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-131-world' AS id, 'work-t300-131' AS work_id, 'WORLD' AS layer, '**两通鉴鄂州窗口（对照面不并读）**：W1 tj-229 興元元年「使其驍將董侍募死士七千人襲鄂州，刺史李兼偃旗臥鼓閉門以待之。」——袭城/偃旗臥鼓面（全快照恰一·域空首引·窗口断言）；W2 tj-253 乾符四年「王仙芝陷鄂州。」——陷城面（全快照恰一·域空首引·窗口断言）。诗末联「江上鼓鼙聲」与 W1「偃旗臥鼓」**字面对照、不并读**——两窗口皆晚于页面注记「至德中作」语境，不与本诗系年相连。「鼓鼙」tj=0/hist=0（qts=4 他诗面）拆账；「鄂州」tj×19/hist×5 拆账；「漢陽」tj×4 皆封爵面（漢陽公/漢陽王/漢陽太守——非漢陽城）/hist=0 拆账。净句八针通鑑/史部全零。**系年第六十八次判决**：两窗口只立该段纪年（興元一襲城/乾符四陷城）+页面注记「至德中作」只登不铸——**零铸造不变量**——不主张本诗作于任何年。' AS body_text, 'SENIOR' AS audience, 'claim-bg-131-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-131-person' AS id, 'work-t300-131' AS work_id, 'PERSON' AS layer, '**新唐書本传面入引（V092 附传后的对照升级）**：xts-203「==盧綸==」本传锚+「盧綸字允言，河中蒲人。避天寶亂，客鄱陽。」+「坐與王縉善，久不調。」+「異日問渠牟：『盧綸、李益何在？』答曰：『綸從渾瑊在河中。』驛召之，會卒。」——各全hist恰一·域空首引；驿召未至而卒是传面收束。**大暦十才子目 V092 已引**（「綸與吉中孚、韓翃…」同传）——只登不重开；**「文章李益」同名辨面 V033 已引**——只对照不挪面。**旧史零面**：快照「盧綸」jts 全零断言。V018 署名 claim 挂 PENDING 零重开。**恰零枚新建 source（V083 同型第五枚）**——复用三枚：source-ws-t300-131（V018 立）/source-zizhi-tongjian-events（V015 立）/source-xintangshu-wenyi（V016 立）；audit 断言本文件零source INSERT、回滚零 source 删除。**KNOWN 零如实记录第四十九例**（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-131-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文 ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-131-scene' AS claim_id, 'source-ws-t300-131' AS source_id, '选本页 <poem> 四联名面存原样（**校记入面**——全页 {{另|}} 恰一断言/存储=剥记面断言在生成段/V018 句读式零重开不碰；此页源 V018 已立——复用零新建）' AS locator, '<poem>
雲開遠見漢陽城，猶是孤帆一日程。 
估客晝眠知浪靜，舟人夜語覺潮生。 
三湘{{另|衰|愁}}鬢逢秋色，萬里歸心對月明。 
舊業已隨征戰盡，更堪江上鼓鼙聲。 
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-131-city' AS claim_id, 'source-ws-t300-131' AS source_id, '页头 header 七行（notes 行 ↑ 回指 vol279+尾缀系年注「至德中作」——整行域空首引·整理者注记**只登记不铸造**·不挂 time.span）+category 两行（七言律詩 38 页闭域含本页——整理者动作：非史料声明、不升格 V048；转录面与题面簇拆账断言在生成段）' AS locator, '{{header
| title    = 晚次鄂州
| section  =
| author   = 盧綸
| previous =
| next     =
| notes    = {{Textquality|75%}} ↑ [[全唐詩/卷279#晚次鄂州|全唐詩·卷279]] 至德中作……[[Category:唐詩]]
[[Category:七言律詩]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-131-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '两通鉴鄂州窗口对照面：興元元年袭鄂州/偃旗臥鼓（tj-229·全快照恰一·域空首引·窗口断言）……乾符四年王仙芝陷鄂州（tj-253·全快照恰一·域空首引·窗口断言）；与诗末联鼓鼙聲字面对照不并读；鄂州/漢陽/鼓鼙拆账；零铸造不变量' AS locator, '使其驍將董侍募死士七千人襲鄂州，刺史李兼偃旗臥鼓閉門以待之。……王仙芝陷鄂州。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-131-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, '新唐書卷203 盧綸本传（锚+起句避亂客鄱陽+王縉案面+渠牟问答驿召会卒面）——各全hist恰一·域空首引；大暦十才子目 V092 已引不重开；旧史零面断言在生成段；本源 V016 已立——复用零新建' AS locator, '==盧綸==……盧綸字允言，河中蒲人。避天寶亂，客鄱陽。……坐與王縉善，久不調。……異日問渠牟：「盧綸、李益何在？」答曰：「綸從渾瑊在河中。」驛召之，會卒。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七律八行 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-131-scene' AS background_id, 'text-work-t300-131-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-131-scene' AS background_id, 'text-work-t300-131-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-131-city' AS background_id, 'text-work-t300-131-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-131-city' AS background_id, 'text-work-t300-131-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-131-world' AS background_id, 'text-work-t300-131-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-131-world' AS background_id, 'text-work-t300-131-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-131-person' AS background_id, 'text-work-t300-131-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-131-person' AS background_id, 'text-work-t300-131-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during——页面注记「至德中作」也不铸；零 relation；理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 93, 'Lu Lun''s "Lodging Late at Ezhou" (work-t300-131) background layers (stage-D poem 74; seven-character regulated verse, eight lines, bgline mapping 2/2/2/2 — same lineage as V090). Dating verdict sixty-eighth: the two Tongjian Ezhou windows establish only their own segments'' chronology (Xingyuan 1st year = the raid on Ezhou / "lowering banners and silencing drums"; Qianfu 4th year = Wang Xianzhi takes Ezhou) — and the page''s own dating note "至德中作" (composed during the Zhide era) is registered but never minted: zero minting, no time.span, no claim about the poem''s date. NEW SOURCE, exactly ZERO: fifth zero-new-source migration of the V083 type — three sources reused: source-ws-t300-131 (V018), source-zizhi-tongjian-events (V015), source-xintangshu-wenyi (V016); audit asserts zero poetry_source INSERT / zero source deletions in rollback. COLLATION-INTO-FACE, single marker (third instance, minimal form): exactly one {{另|}} on the page (asserted) — 三湘{{另|衰|愁}}鬢; stored face takes the main reading, marker-stripped page == stored verbatim (generation-asserted); the alternate reading 三湘愁鬢逢秋色 is zero across the whole snapshot including ws — registered, never adjudicated. TRANSCLUSION FACE, LEDGERED (third instance of the V090 precedent): vol279 carries only anchor + pointer (each exactly once qts-wide); the 8 net-sentence needles zero across all 118 volumes; source-quantangshi-279 NOT established (ledgered not quoted). PAGE-BORROWED DATING NOTE, new face type: the notes line''s suffix "至德中作" is unique to this page snapshot-wide (ws 1 / qts 0 / tj 0, asserted) — registered as an editor''s annotation, never promoted to a chronology claim. WORLD: two Tongjian windows cited as contrast faces only — 興元 1st year (assault on Ezhou, 偃旗臥鼓) + 乾符 4th year (Wang Xianzhi takes Ezhou), each exactly once, domain-empty first citations; the poem''s 鼓鼙聲 vs the window''s 偃旗臥鼓 is a word-level echo, not merged; 鄂州 tj×19/hist×5, 漢陽 tj×4 all title-of-nobility faces (not the city)/hist 0, 鼓鼙 tj=hist=0 (4 other-poem faces in Quanshi) — disaggregated. PERSON: a full biography in the New Tang Book (upgrade from V092''s attached biography): anchor ==盧綸== + "盧綸字允言，河中蒲人。避天寶亂，客鄱陽。" + the Wang Jin liability + the Qumou Q&A ending "驛召之，會卒" — all exactly once, domain-empty first citations; the Ten Poets roster already cited in V092 (not reopened); the 文章李益 disambiguation already in V033 (contrast only); zero face in the Old Tang Book (asserted). KNOWN zero honestly recorded (forty-ninth instance); body use-ceiling forty-first instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 93);
COMMIT;
