-- V092：韓翃《寒食》(work-t300-283) 四层背景（阶段 D 第 73 首·校记入面与附传同名陷阱）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052、V053、V055–V091 已执行
--       （work-t300-283 与其 text-work-t300-283-ws 四行（version_code=ws-raw——V018 立此诗正文
--       走选本页路：维基文库页面 寒食 (韓翃)，底本 全唐詩；存储四行=选本 json 二联=**页面剥记首读面**
--       逐字全同（生成断言——校记入面：页面带 {{另|}} 恰五处（诗面恰四+title 题名一枚），剥记后与存储全同——V089 同法）；
--       claim-t300-283-text 之 KNOWN 句读式「春城無處不飛花，……輕煙散入五侯家。」在册零重开不碰；
--       source-ws-t300-283（V018 立）、source-zizhi-tongjian-events（V015 立）、
--       source-xintangshu-wenyi（V016 立——附传面之本）都是既有行——
--       **本迁移恰零枚新建 source（V083 同型第四枚）**——audit 断言本文件零 poetry_source INSERT、
--       回滚零 source 删除；
--       person-tang-han-hong 挂 PENDING 署名（V018）；判例在册句（V018 283/296/298/300 句读式、
--       V089 校记行与通考面、V090/V091 岑面与通鑑窗句——只对照不重开）。
--
-- 数据源（可复现）：emit_v092.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/寒食__韓翃_.txt（<poem> 二联面带校记恰四（全页恰五=诗四+title 一枚）；剥记首读面与存储/json 逐字全同；title 行
--   带题名异式 {{另|寒食|寒食日即事}}；页头 header 七行——author=韓翃 域空首引/notes 行 ↑ 回指
--   vol245（整行域空首引）；category 五行——七言絕句 42/千家詩 26/詠春詩 7/寒食節单页闭域含本页）；
--   全唐詩快照卷245（锚「==[[寒食 (韓翃)|寒食]]==」+指针「{{:寒食 (韓翃)}}」各 qts-wide 恰一——
--   **转录面只登账**：诗体在卷面零面·净句四针全零断言——source-quantangshi-245 未立 ledgered not
--   quoted；「寒食」qts=70 拆账只登记）+选本 json（第 283 首——題/作者面；二联=存储拆联断言）+
--   V018 存储面重建（四行=选本 json 二联=页面剥记面断言）+fetch.log（卷245 2233 chars 在册凭证
--   只断言不入引）+通鑑 75 卷（**两通鉴窗口首入册**：tj-224 大曆五年「上置酒宴貴近於禁中」全快照
--   恰一·域空首引·窗口断言；tj-250 咸通六年「每寒食遣吏分祭其先」全快照恰一·域空首引·窗口断言；
--   第三面 tj-241 元和十四年「寒食七晝夜不禁行人」只登不引——「寒食」tj×3 拆账）+史部 14 文件
--   （**新唐書附传面入引**：xts-203 附韓翃传锚+「翃字君平，南陽人。」+「時有兩韓翃…德宗曰：『與詩人
--   韓翃。』」（同名陷阱由传文本身记载）+大暦十才子目——各全hist恰一·域空首引；**旧史零面**：「韓翃」
--   jts 全零断言；「五侯」tj/hist=0+「蠟燭」tj=0——典面无史面拆账断言）+全唐詩负证（净句四针全零；
--   异读三式全零；异题「寒食日即事」全快照只此页 title 一针）+既有迁移引文域逐句查重——在册零重开、
--   复用源在册前提全部生成时断言。**系年第六十七次判决**：两通鉴窗口只立该段纪年（节令制度面，与
--   本诗语境不相连）——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 4 组逐字引用（(claim,source) 主键每对恰一行）+
--   4 background_line（七绝四行 **1/1/1/1**：scene→1 city→2 world→3 person→4，
--   绑 text-work-t300-283-ws 的 4 行）+ 恰零枚新建 source（复用三枚）+ 不碰 poetry_text_line。
-- 不做：**不新建任何 source**（audit 断言零枚、回滚零 source 删除）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「校记五处不裁决、卷面只转录、用典无史面、人物面在附传与集团目」）：
--   * **校记即校记**：五处 {{另|}} 照登（含 title 行题名异式）；剥记首读面=存储=json 三面逐字全同
--     是快照现状，只断言不解释；异读三式全快照零面即零面；
--   * **转录面只登账不引**：vol245 锚+指针是快照事实，source-quantangshi-245 未立——不引卷面
--     （诗体在卷面零面——引无可引）；同名寒食诗面只登记不并读；
--   * **用典无史面不铸典源**：「五侯」在本地快照只有他诗用面（qts=5）——不引不铸（不排除他书
--     另有典源——无快照即不能说）；「蠟燭」通鑑零面断言同理；
--   * **两通鉴窗口只立该段纪年**：大曆五禁中宴/咸通六祭先皆是节令制度面——与本诗语境不相连
--     （本诗不考系年——零铸造不变量）；窗口面与诗为对照判决非史实因果；元和十四弛禁面只登不引；
--   * **附传面照登不并读**：同名陷阱（兩韓翃）是传文记载本身——不引申为本诗本事；大暦十才子目是
--     卢纶传内集团面——只登不并；旧史零面即零面；
--   * 「通鉴无名/净句全零」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第四十八例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014–V018/V020–V027/V032/V033/V035/V039/V042/V047–V049/V052/V053/V055–V091
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 91，不含 92
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-283-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-283','source-zizhi-tongjian-events',
--                                             'source-xintangshu-wenyi');  -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-283-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-283-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-283';                                  -- 4（1/1/1/1）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-283-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id='source-xintangshu-wenyi';  -- 恰 1（V016 立——未增）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-283'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-283';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-283-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V092_rollback.sql（按 id 全枚举删除；**零 source 删除**——本迁移零新建；
--   ws-t300-283/tongjian-events/xintangshu-wenyi 系 V018/V015/V016 所立——绝不删；
--   work-t300-283 本体与其 text_line 4 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-283-scene' AS id, 'BACKGROUND' AS entity_type, '283-scene' AS slug, '眼前：校记五处与剥记首读' AS title, '四层处境背景（阶段 D 第 73 首·七绝四行 **1/1/1/1**——V066/V091 同形制谱系）；史实句均有逐字引证；系年第六十七次判决（两通鉴窗口只立该段纪年——大曆五寒食禁中宴/咸通六寒食祭先——皆节令制度面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第四枚）**——复用三枚（ws-t300-283 V018 立/tongjian-events V015 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记入面（V089 同制第二枚）**（本页 {{另|}} 恰五断言=诗面恰四+title 一枚·存储=json=页面剥记首读面逐字全同·异读三式全快照全零断言·只登记不裁决）；**题名两式**（title 行 {{另|寒食|寒食日即事}}——异题全快照只此一针）；**转录面只登账（V090 判例再一枚）**（vol245 锚+指针各恰一·净句四针 118 卷全零——source-quantangshi-245 未立 ledgered not quoted·「寒食」qts70/tj3/hist8 拆账只登记不并读）；**两通鉴窗口首入册**（大曆五禁中宴+咸通六祭先——各恰一·域空首引·元和十四弛禁面只登不引）；**诗典「五侯」本地快照无史面**（qts5 皆他诗面/tj0/hist0——只登记不铸典源·蠟燭通鑑零面断言）；**新唐書附传面入引**（附韓翃传锚+起句+两韩翃辨面——同名陷阱由传文本身记载·大暦十才子目首引·旧史 jts 零面断言·V018 署名 PENDING 零重开）；净句四针通鑑/史部/全唐詩全零；正文第二引第四十例零重开；KNOWN 零如实记录第四十八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-283-city' AS id, 'BACKGROUND' AS entity_type, '283-city' AS slug, '这座城：转录面与题名两式' AS title, '四层处境背景（阶段 D 第 73 首·七绝四行 **1/1/1/1**——V066/V091 同形制谱系）；史实句均有逐字引证；系年第六十七次判决（两通鉴窗口只立该段纪年——大曆五寒食禁中宴/咸通六寒食祭先——皆节令制度面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第四枚）**——复用三枚（ws-t300-283 V018 立/tongjian-events V015 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记入面（V089 同制第二枚）**（本页 {{另|}} 恰五断言=诗面恰四+title 一枚·存储=json=页面剥记首读面逐字全同·异读三式全快照全零断言·只登记不裁决）；**题名两式**（title 行 {{另|寒食|寒食日即事}}——异题全快照只此一针）；**转录面只登账（V090 判例再一枚）**（vol245 锚+指针各恰一·净句四针 118 卷全零——source-quantangshi-245 未立 ledgered not quoted·「寒食」qts70/tj3/hist8 拆账只登记不并读）；**两通鉴窗口首入册**（大曆五禁中宴+咸通六祭先——各恰一·域空首引·元和十四弛禁面只登不引）；**诗典「五侯」本地快照无史面**（qts5 皆他诗面/tj0/hist0——只登记不铸典源·蠟燭通鑑零面断言）；**新唐書附传面入引**（附韓翃传锚+起句+两韩翃辨面——同名陷阱由传文本身记载·大暦十才子目首引·旧史 jts 零面断言·V018 署名 PENDING 零重开）；净句四针通鑑/史部/全唐詩全零；正文第二引第四十例零重开；KNOWN 零如实记录第四十八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-283-world' AS id, 'BACKGROUND' AS entity_type, '283-world' AS slug, '这个天下：寒食节两通鉴窗口' AS title, '四层处境背景（阶段 D 第 73 首·七绝四行 **1/1/1/1**——V066/V091 同形制谱系）；史实句均有逐字引证；系年第六十七次判决（两通鉴窗口只立该段纪年——大曆五寒食禁中宴/咸通六寒食祭先——皆节令制度面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第四枚）**——复用三枚（ws-t300-283 V018 立/tongjian-events V015 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记入面（V089 同制第二枚）**（本页 {{另|}} 恰五断言=诗面恰四+title 一枚·存储=json=页面剥记首读面逐字全同·异读三式全快照全零断言·只登记不裁决）；**题名两式**（title 行 {{另|寒食|寒食日即事}}——异题全快照只此一针）；**转录面只登账（V090 判例再一枚）**（vol245 锚+指针各恰一·净句四针 118 卷全零——source-quantangshi-245 未立 ledgered not quoted·「寒食」qts70/tj3/hist8 拆账只登记不并读）；**两通鉴窗口首入册**（大曆五禁中宴+咸通六祭先——各恰一·域空首引·元和十四弛禁面只登不引）；**诗典「五侯」本地快照无史面**（qts5 皆他诗面/tj0/hist0——只登记不铸典源·蠟燭通鑑零面断言）；**新唐書附传面入引**（附韓翃传锚+起句+两韩翃辨面——同名陷阱由传文本身记载·大暦十才子目首引·旧史 jts 零面断言·V018 署名 PENDING 零重开）；净句四针通鑑/史部/全唐詩全零；正文第二引第四十例零重开；KNOWN 零如实记录第四十八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-283-person' AS id, 'BACKGROUND' AS entity_type, '283-person' AS slug, '这个人：新唐书附传与两韩翃' AS title, '四层处境背景（阶段 D 第 73 首·七绝四行 **1/1/1/1**——V066/V091 同形制谱系）；史实句均有逐字引证；系年第六十七次判决（两通鉴窗口只立该段纪年——大曆五寒食禁中宴/咸通六寒食祭先——皆节令制度面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第四枚）**——复用三枚（ws-t300-283 V018 立/tongjian-events V015 立/xintangshu-wenyi V016 立）；audit 断言零 source INSERT/回滚零 source 删除；**校记入面（V089 同制第二枚）**（本页 {{另|}} 恰五断言=诗面恰四+title 一枚·存储=json=页面剥记首读面逐字全同·异读三式全快照全零断言·只登记不裁决）；**题名两式**（title 行 {{另|寒食|寒食日即事}}——异题全快照只此一针）；**转录面只登账（V090 判例再一枚）**（vol245 锚+指针各恰一·净句四针 118 卷全零——source-quantangshi-245 未立 ledgered not quoted·「寒食」qts70/tj3/hist8 拆账只登记不并读）；**两通鉴窗口首入册**（大曆五禁中宴+咸通六祭先——各恰一·域空首引·元和十四弛禁面只登不引）；**诗典「五侯」本地快照无史面**（qts5 皆他诗面/tj0/hist0——只登记不铸典源·蠟燭通鑑零面断言）；**新唐書附传面入引**（附韓翃传锚+起句+两韩翃辨面——同名陷阱由传文本身记载·大暦十才子目首引·旧史 jts 零面断言·V018 署名 PENDING 零重开）；净句四针通鑑/史部/全唐詩全零；正文第二引第四十例零重开；KNOWN 零如实记录第四十八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-283-scene' AS id, 'bg-283-scene' AS subject_id, 'context' AS property_key, '校记入面（V089 同制第二枚）：本页 {{另|}} 恰五断言=诗面恰四（两行各二照登）+title 题名一枚；存储面（V018 四行）=选本 json 二联=页面剥记首读面逐字全同断言（生成段）；异读三式全快照全零断言；正文第二引第四十例零重开（V018 句读式不重开断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-283-city' AS id, 'bg-283-city' AS subject_id, 'context' AS property_key, '转录面只登账（V090 判例再一枚）：vol245 锚+转录指针 qts-wide 各恰一断言；净句四针 118 卷全零断言（source-quantangshi-245 未立·ledgered not quoted）；「寒食」qts70/tj3/hist8 拆账只登记不并读；题名两式（title 行 {{另|寒食|寒食日即事}}——异题全快照只此一针断言）；ws 页头 header 七行+notes 行 ↑ 回指（整行域空首引）+author 行域空首引+category 五行（寒食節单页闭域/七言絕句 42/千家詩 26/詠春詩 7——整理者动作不升格 V048）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-283-world' AS id, 'bg-283-world' AS subject_id, 'context' AS property_key, '**两通鉴窗口首入册**：W1 tj-224 大曆五年「上置酒宴貴近於禁中」寒食禁中宴面（全快照恰一·域空首引·窗口断言）+ W2 tj-250 咸通六年「每寒食遣吏分祭其先」寒食祭先/敕使墓戶面（全快照恰一·域空首引·窗口断言）；第三面 tj-241 元和十四年弛禁面只登不引——寒食 tj×3 拆账；**诗典「五侯」本地快照无史面**（qts5 皆他诗面/tj0/hist0 断言·蠟燭通鑑零面断言——只登记不铸典源）；净句四针通鑑/史部全零；系年第六十七次判决两窗口只立该段纪年（节令制度面与本诗不相连）——零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-283-person' AS id, 'bg-283-person' AS subject_id, 'context' AS property_key, '**新唐書附传面入引**：xts-203 附韓翃传锚+「翃字君平，南陽人。」+「時有兩韓翃…德宗曰：『與詩人韓翃。』」同名陷阱由传文本身记载（全hist恰一·域空首引）；大暦十才子目首引（附传于卢纶传——人物面在诗人集团目）；旧史零面 jts 全零断言；V018 署名 PENDING 零重开；**恰零枚新建 source（V083 同型第四枚）**——复用 ws-t300-283/tongjian-events/xintangshu-wenyi（V016）——audit 零 INSERT/回滚零 source 删除；KNOWN 零如实记录第四十八例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-283-scene' AS subject_id, 'context' AS property_key, 'claim-bg-283-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-283-city' AS subject_id, 'context' AS property_key, 'claim-bg-283-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-283-world' AS subject_id, 'context' AS property_key, 'claim-bg-283-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-283-person' AS subject_id, 'context' AS property_key, 'claim-bg-283-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-283-scene' AS id, 'work-t300-283' AS work_id, 'SCENE' AS layer, '**校记入面（V089 同制第二枚）**：本页 {{另|}} **恰五**断言（**诗面恰四**+title 行题名一枚=CITY）——诗两行各二处异文标记（「春{{另|城無|風何}}處不{{另|飛|開}}花」「{{另|日暮|一夜}}漢宮傳蠟燭，{{另|輕|青}}煙散入五侯家」）照登入面；存储面（V018 四行）=选本 json 二联=**页面剥记首读面**逐字全同（生成断言）。异读三式（春風何處不開花／一夜漢宮傳蠟燭／青煙散入五侯家）全快照**全零**断言——异文只登记不裁决。**只登记不裁决**。**正文第二引第四十例**：V018 句读式「春城無處不飛花，……輕煙散入五侯家。」一引在先零重开硬断言。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-283-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-283-city' AS id, 'work-t300-283' AS work_id, 'CITY' AS layer, '**转录面只登账（V090 判例再一枚）**：此诗在《全唐詩》卷面**无正文**——vol245 只锚「==[[寒食 (韓翃)|寒食]]==」+ 转录指针「{{:寒食 (韓翃)}}」（qts-wide 各恰一断言）；净句四针 118 卷**全零**断言——**source-quantangshi-245 未立（ledgered not quoted）**。「寒食」qts=70 拆账：卷面同名寒食诗多首（韋應物/盧綸/杜甫面）——只登记不并读。**题名两式**：页 title 行带异式「{{另|寒食|寒食日即事}}」——选本題=页面首读「寒食」，异题「寒食日即事」全快照只此一针（ws=1/qts=tj=hist=0）。ws 页 notes 行 ↑ 回指 vol245（整行域空首引——回指对象不引）；author 行「| author   = 韓翃」域空首引。category 五行（七言絕句 42 页/千家詩 26 页/詠春詩 7 页/**寒食節单页闭域**含本页）系整理者动作：非史料声明、不升格（V048）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-283-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-283-world' AS id, 'work-t300-283' AS work_id, 'WORLD' AS layer, '**两通鉴窗口首入册（寒食节制度面）**：W1 tj-224 大曆五年「上置酒宴貴近於禁中」——寒食禁中宴面（全快照恰一·域空首引·窗口断言）；W2 tj-250 咸通六年「每寒食遣吏分祭其先」——寒食祭先+「敕使墓戶」时语面（全快照恰一·域空首引·窗口断言）。第三面 tj-241 元和十四年「寒食七晝夜不禁行人」（地方弛禁面）只登不引——**「寒食」tj×3 拆账**。诗典**「五侯」在本地快照无史面**：qts=5（皆他诗用面）/tj=0/hist=0——只登记（不排除他书另有典源——无快照即不能说）；「蠟燭」通鑑零面断言。净句四针通鑑/史部全零。**系年第六十七次判决**：两窗口只立该段纪年（大曆五=禁中宴 / 咸通六=祭先——皆节令制度面，与本诗语境不相连）——**零铸造不变量**——不主张本诗作于任何年。' AS body_text, 'SENIOR' AS audience, 'claim-bg-283-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-283-person' AS id, 'work-t300-283' AS work_id, 'PERSON' AS layer, '**新唐書附传面入引（岑參三首零面后的对照枚）**：xts-203「===附 韓翃===」传锚+「翃字君平，南陽人。」+「時有兩韓翃，其一爲刺史，宰相請孰與，德宗曰：『與詩人韓翃。』」——**同名陷阱由传文本身记载**（德宗亲辨两韩翃，与诗人者）；同传「大暦十才子」目（「綸與吉中孚、韓翃…皆能詩齊名」）首引——人物面在诗人集团目（附传于卢纶传）。**旧史零面**：快照「韓翃」jts 全零断言。V018 署名 claim 挂 PENDING 零重开。**恰零枚新建 source（V083 同型第四枚）**——复用三枚：source-ws-t300-283（V018 立）/source-zizhi-tongjian-events（V015 立）/source-xintangshu-wenyi（V016 立）；audit 断言本文件零 source INSERT、回滚零 source 删除。**KNOWN 零如实记录第四十八例**（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-283-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文 ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-283-scene' AS claim_id, 'source-ws-t300-283' AS source_id, '选本页 <poem> 二联面存原样（**校记入面**——诗面 {{另|}} 恰四断言（全页恰五=诗四+title 一枚在 CITY）/V018 句读式零重开不碰；此页源 V018 已立——复用零新建）' AS locator, '<poem>
春{{另|城無|風何}}處不{{另|飛|開}}花，寒食東風御柳斜。
{{另|日暮|一夜}}漢宮傳蠟燭，{{另|輕|青}}煙散入五侯家。 
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-283-city' AS claim_id, 'source-ws-t300-283' AS source_id, '页头 header 七行（title 行带题名异式 {{另|寒食|寒食日即事}}——题名两式只登记/author=韓翃 域空首引/notes 行 ↑ 回指 vol245 转录面——整行域空首引·回指对象不引）+category 五行（七言絕句 42 页/千家詩 26 页/詠春詩 7 页/寒食節单页闭域含本页——整理者动作：非史料声明、不升格 V048；转录面与题面簇拆账断言在生成段）' AS locator, '{{header
| title    = {{另|寒食|寒食日即事}}
| section  =
| author   = 韓翃
| previous =
| next     =
| notes    = {{Textquality|75%}} ↑ [[全唐詩/卷245#寒食|全唐詩·卷245]]……[[Category:唐詩]]
[[Category:七言絕句]]
[[Category:詠春詩]]
[[Category:千家詩]]
[[Category:寒食節]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-283-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '两通鉴窗口首入册：大曆五年寒食禁中宴（tj-224·全快照恰一·域空首引·窗口断言）……咸通六年寒食祭先（tj-250·全快照恰一·域空首引·窗口断言）；元和十四年弛禁面只登不引（寒食 tj×3 拆账）；诗典五侯本地快照无史面只登记；净句四针通鑑/史部全零；零铸造不变量' AS locator, '上置酒宴貴近於禁中……每寒食遣吏分祭其先' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-283-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, '新唐書卷203 附韓翃传（锚+起句+两韩翃辨面——**同名陷阱由传文本身记载**）……大暦十才子目（卢纶传内——人物面在诗人集团目）；各全hist恰一·域空首引；旧史零面断言在生成段；本源 V016 已立——复用零新建' AS locator, '===附 韓翃===……翃字君平，南陽人。……時有兩韓翃，其一爲刺史，宰相請孰與，德宗曰：「與詩人韓翃。」終中書-{舍}-人。……綸與吉中孚、韓翃、錢起、司空曙、苗-{發}-、崔峒、耿湋、夏侯審、李端皆能詩齊名，號「大暦十-{才}-子」。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七绝四行 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-283-scene' AS background_id, 'text-work-t300-283-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-283-city' AS background_id, 'text-work-t300-283-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-283-world' AS background_id, 'text-work-t300-283-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-283-person' AS background_id, 'text-work-t300-283-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 92, 'Han Hong''s "Cold Food Festival" (work-t300-283) background layers (stage-D poem 73; seven-character quatrain, four lines, bgline mapping 1/1/1/1 — same lineage as V066/V091). Dating verdict sixty-seventh: the two Tongjian windows establish only their own segments'' chronology (Dali 5th year = the Cold-Food banquet in the palace; Xiantong 6th year = Cold-Food sacrifices to ancestors) — seasonal-institution faces, unconnected to the poem''s context — zero minting, no claim about the poem''s date. NEW SOURCE, exactly ZERO: fourth zero-new-source migration of the V083 type — three sources reused: source-ws-t300-283 (V018), source-zizhi-tongjian-events (V015), source-xintangshu-wenyi (V016); audit asserts zero poetry_source INSERT / zero source deletions in rollback. COLLATION-INTO-FACE (second instance of the V089 regime): exactly five {{另|}} markers on this page (asserted), two inline variants per verse quoted verbatim; stored face = selection-json = the page''s marker-stripped first-reading face, verbatim (generation-asserted); the three alternate readings are zero across the whole snapshot (asserted) — registered, never adjudicated. TITLE, TWO FORMS: the title row carries {{另|寒食|寒食日即事}} — the selection title equals the page''s first reading; the alternate title appears exactly once snapshot-wide. TRANSCLUSION FACE, LEDGERED (second instance of the V090 precedent): vol245 carries only the anchor + disambiguated pointer (each exactly once qts-wide); the 4 net-sentence needles zero across all 118 volumes; source-quantangshi-245 NOT established (ledgered not quoted); 寒食 appears 70× in Quanshi (many same-title poems — ledgered never merged). WORLD, two Tongjian windows first cited: 大曆 5th year "上置酒宴貴近於禁中" (Cold-Food palace banquet face) + 咸通 6th year "每寒食遣吏分祭其先" (Cold-Food ancestor-sacrifice / "edict-envoy''s tomb-household" face), each exactly once, domain-empty first citations; the 元和大赦-era relaxation face (tj-241) ledgered not quoted — 寒食 tj×3 disaggregated. The poem''s allusion 五侯 has NO historical face in the local snapshot (5× in Quanshi, all other-poem faces; zero in Tongjian/histories — registered, no source for the allusion is minted; absence is snapshot-scoped); 蠟燭 zero in Tongjian (asserted). PERSON: a real biography face in the New Tang Book (contrast to the three Cen Shen poems with zero faces): xts-203 附 韓翃 anchor + "翃字君平，南陽人。" + the TWO-HAN-HONG disambiguation recorded by the biography itself (Emperor Dezong: "give it to the poet Han Hong") + the Great-Dali Ten Poets roster in Lu Lun''s biography — all exactly once, domain-empty first citations; zero face in the Old Tang Book (asserted). KNOWN zero honestly recorded (forty-eighth instance); body use-ceiling fortieth instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 92);
COMMIT;
