-- V091：岑參《逢入京使》(work-t300-300) 四层背景（阶段 D 第 72 首·转录面可引与使者题面簇）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052、V053、V055–V090 已执行
--       （work-t300-300 与其 text-work-t300-300-ws 四行（version_code=ws-raw——V018 立此诗正文
--       走选本页路：维基文库页面 逢入京使，底本 全唐詩；存储四行=选本 json 二联=选本页二联面
--       逐字全同（生成断言——**三面逐字一致·无校记**）；claim-t300-300-text 之 KNOWN 句读式
--       「故園東望路漫漫，……憑君傳語報平安。」在册零重开不碰；
--       source-ws-t300-300（V018 立）、source-zizhi-tongjian-events（V015 立）、
--       source-quantangshi-201（V025 立——**转录面可引之故**）、source-dushi-xiangzhu（V017 立——卷四）
--       都是既有行——**本迁移恰零枚新建 source（V083 同型第三枚）**——audit 断言本文件零
--       poetry_source INSERT、回滚零 source 删除；
--       person-tang-cen-shen 挂 PENDING 署名（V018 四首同挂）；判例在册句（V018 句读式、V025 早朝面、
--       V089 通考面、V090 兄弟皆好锚——只对照不重开）。
--
-- 数据源（可复现）：emit_v091.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/逢入京使.txt（<poem> 二联面与存储/json 逐字全同；**本页 {{另|}} 恰零**——无校记账；
--   页头 header 七行——title=页名=选本題（题名齐整）/author=岑參/notes 行 ↑ 回指 vol201（整行
--   域空首引）；category 三行——七言絕句 42 页/懷鄉詩 3 页闭域含本页）；全唐詩快照卷201（锚+
--   转录指针各 qts-wide 恰一——**转录面可引**（源 V025 已立）：诗体在卷面零面·净句四针全零断言；
--   卷头「| notes    =  '''岑參'''」qts-wide 恰四——岑參四卷簇入引）+选本 json（第 300 首——題/
--   作者面；二联=存储拆联断言）+V018 存储面重建（四行=选本 json 二联=页面逐字断言）+fetch.log
--   （卷201 2931 chars 在册凭证只断言不入引）+通鑑 75 卷（**两通鉴窗口首入册**：tj-218 至德元年
--   「平安火不至，上始懼。」全快照恰一·域空首引·窗口断言；tj-245 太和九年「韓約不報平安」全快照
--   恰一·域空首引·窗口断言；「平安」tj×6 拆账——烽火/朝仪/人名/平安狀面只计不引·報平安 tj×2）+
--   史部 14 文件负证与注面（「岑參」jts/xts 十一文件全零——**两史零面**；「紙筆」通鑑/史部各恰一——
--   跨域消歧；qss-04「宋之問詩故園長在目」注家故园语面入引·hist 恰一）+全唐詩负证（净句四针全零；
--   「入京使」qts2/ws2/tj0/hist0+「逢入京使」同——**使者题面簇**）+既有迁移引文域逐句查重——在册
--   零重开、复用源在册前提全部生成时断言。**系年第六十六次判决**：两通鉴窗口只立该段纪年（皆制度
--   礼面，与本诗语境不相连）——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（(claim,source) 主键每对恰一行——
--   city 层双源：选本页+全唐詩卷201）+ 4 background_line（七绝四行 **1/1/1/1**：scene→1 city→2
--   world→3 person→4，绑 text-work-t300-300-ws 的 4 行）+ 恰零枚新建 source（复用四枚）+
--   不碰 poetry_text_line。
-- 不做：**不新建任何 source**（audit 断言零枚、回滚零 source 删除）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「正文无校记、卷面只转录、使者只题面、平安面全是制度礼面」）：
--   * **无校记即无校记**：不造异文；三面逐字全同是快照现状，只断言不解释；
--   * **转录面可引（V090 对照判例——同制两态）**：vol201 锚+指针与卷头岑參四卷面是快照事实且源
--     已立（V025），故入引；引的是**转录形制面**不是诗体（诗体在卷面零面——净句四针全零）；
--   * **使者题面簇只登记不并读**：「入京使」只在题名面（qts=锚+指针/ws=title+notes）——通鑑/史部
--     零面即无面，不铸使者史实背景；
--   * **两通鉴窗口只立该段纪年**：至德一平安火（潼关警烽火制面——安史乱至德语境的另一面）、太和九
--     報平安（朝仪面）——与本诗语境不相连（本诗不考系年——零铸造不变量）；窗口面与诗为对照判决非
--     史实因果；
--   * **「紙筆」跨域消歧只登记不挪**：通鑑光化三年面/新史王勃面与本诗同串不同面，各恰一断言；
--   * **注家故园面是语面非本事**：「宋之問詩故園長在目」是仇注引语——只说明「故園」语面在注本，
--     不主张本诗本事；qss-03 三岑面已册零重开只对照；
--   * 「通鉴无名/净句全零」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第四十七例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014–V018/V020–V027/V032/V033/V035/V039/V042/V047–V049/V052/V053/V055–V090
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 90，不含 91
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-300-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-300','source-zizhi-tongjian-events',
--                                             'source-quantangshi-201','source-dushi-xiangzhu');
--                                                                        -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-300-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-300-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-300';                                  -- 4（1/1/1/1）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-300-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id LIKE 'source-dushi-xiangzhu%';  -- 未增（复用）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-300'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-300';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-300-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V091_rollback.sql（按 id 全枚举删除；**零 source 删除**——本迁移零新建；
--   ws-t300-300/tongjian-events/quantangshi-201/dushi-xiangzhu 系 V018/V015/V025/V017 所立——
--   绝不删；work-t300-300 本体与其 text_line 4 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-300-scene' AS id, 'BACKGROUND' AS entity_type, '300-scene' AS slug, '眼前：无校记与三面逐字' AS title, '四层处境背景（阶段 D 第 72 首·七绝四行 **1/1/1/1**——V066 同形制谱系）；史实句均有逐字引证；系年第六十六次判决（两通鉴窗口只立该段纪年——至德一平安火/太和九報平安——皆制度礼面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第三枚）**——复用四枚（ws-t300-300 V018 立/tongjian-events V015 立/quantangshi-201 V025 立/dushi-xiangzhu **V017 立——卷四**）；audit 断言零 source INSERT/回滚零 source 删除；**无校记账+三面逐字一致**（存储=选本页=json 二联逐字全同·本页 {{另|}} 恰零断言）；**转录面可引（V090 对照判例——同制两态：源在则引、源无则只登账）**（vol201 锚+指针各恰一·净句四针 118 卷全零——诗体在卷面零面·卷头岑參四卷簇恰四入引·notes 行 ↑ 回指整行域空首引·题名齐整）；**使者题面簇**（「入京使」qts2/ws2/tj0/hist0——只题面非史面·V089 封大夫/V090 杜拾遺判例第三枚；「逢入京使」同断言）；**两通鉴窗口首入册**（至德一平安火+太和九報平安——各恰一·域空首引·平安 tj×6 拆账只计不引）+**「紙筆」跨域消歧**（通鑑/史部/全唐詩各恰一·同串不同面只登记不挪）；**两史零面+注家故园面入引**（jts/xts 十一文件全零断言·qss-04「宋之問詩故園長在目」注家语面入引·qss-03 三岑面已册零重开只对照·V018 署名 PENDING 零重开）；净句四针通鑑/史部/全唐詩全零；正文第二引第三十九例零重开；KNOWN 零如实记录第四十七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-300-city' AS id, 'BACKGROUND' AS entity_type, '300-city' AS slug, '这座城：卷面转录与使者题面' AS title, '四层处境背景（阶段 D 第 72 首·七绝四行 **1/1/1/1**——V066 同形制谱系）；史实句均有逐字引证；系年第六十六次判决（两通鉴窗口只立该段纪年——至德一平安火/太和九報平安——皆制度礼面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第三枚）**——复用四枚（ws-t300-300 V018 立/tongjian-events V015 立/quantangshi-201 V025 立/dushi-xiangzhu **V017 立——卷四**）；audit 断言零 source INSERT/回滚零 source 删除；**无校记账+三面逐字一致**（存储=选本页=json 二联逐字全同·本页 {{另|}} 恰零断言）；**转录面可引（V090 对照判例——同制两态：源在则引、源无则只登账）**（vol201 锚+指针各恰一·净句四针 118 卷全零——诗体在卷面零面·卷头岑參四卷簇恰四入引·notes 行 ↑ 回指整行域空首引·题名齐整）；**使者题面簇**（「入京使」qts2/ws2/tj0/hist0——只题面非史面·V089 封大夫/V090 杜拾遺判例第三枚；「逢入京使」同断言）；**两通鉴窗口首入册**（至德一平安火+太和九報平安——各恰一·域空首引·平安 tj×6 拆账只计不引）+**「紙筆」跨域消歧**（通鑑/史部/全唐詩各恰一·同串不同面只登记不挪）；**两史零面+注家故园面入引**（jts/xts 十一文件全零断言·qss-04「宋之問詩故園長在目」注家语面入引·qss-03 三岑面已册零重开只对照·V018 署名 PENDING 零重开）；净句四针通鑑/史部/全唐詩全零；正文第二引第三十九例零重开；KNOWN 零如实记录第四十七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-300-world' AS id, 'BACKGROUND' AS entity_type, '300-world' AS slug, '这个天下：平安火与报平安' AS title, '四层处境背景（阶段 D 第 72 首·七绝四行 **1/1/1/1**——V066 同形制谱系）；史实句均有逐字引证；系年第六十六次判决（两通鉴窗口只立该段纪年——至德一平安火/太和九報平安——皆制度礼面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第三枚）**——复用四枚（ws-t300-300 V018 立/tongjian-events V015 立/quantangshi-201 V025 立/dushi-xiangzhu **V017 立——卷四**）；audit 断言零 source INSERT/回滚零 source 删除；**无校记账+三面逐字一致**（存储=选本页=json 二联逐字全同·本页 {{另|}} 恰零断言）；**转录面可引（V090 对照判例——同制两态：源在则引、源无则只登账）**（vol201 锚+指针各恰一·净句四针 118 卷全零——诗体在卷面零面·卷头岑參四卷簇恰四入引·notes 行 ↑ 回指整行域空首引·题名齐整）；**使者题面簇**（「入京使」qts2/ws2/tj0/hist0——只题面非史面·V089 封大夫/V090 杜拾遺判例第三枚；「逢入京使」同断言）；**两通鉴窗口首入册**（至德一平安火+太和九報平安——各恰一·域空首引·平安 tj×6 拆账只计不引）+**「紙筆」跨域消歧**（通鑑/史部/全唐詩各恰一·同串不同面只登记不挪）；**两史零面+注家故园面入引**（jts/xts 十一文件全零断言·qss-04「宋之問詩故園長在目」注家语面入引·qss-03 三岑面已册零重开只对照·V018 署名 PENDING 零重开）；净句四针通鑑/史部/全唐詩全零；正文第二引第三十九例零重开；KNOWN 零如实记录第四十七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-300-person' AS id, 'BACKGROUND' AS entity_type, '300-person' AS slug, '这个人：两史零面与注家故园面' AS title, '四层处境背景（阶段 D 第 72 首·七绝四行 **1/1/1/1**——V066 同形制谱系）；史实句均有逐字引证；系年第六十六次判决（两通鉴窗口只立该段纪年——至德一平安火/太和九報平安——皆制度礼面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第三枚）**——复用四枚（ws-t300-300 V018 立/tongjian-events V015 立/quantangshi-201 V025 立/dushi-xiangzhu **V017 立——卷四**）；audit 断言零 source INSERT/回滚零 source 删除；**无校记账+三面逐字一致**（存储=选本页=json 二联逐字全同·本页 {{另|}} 恰零断言）；**转录面可引（V090 对照判例——同制两态：源在则引、源无则只登账）**（vol201 锚+指针各恰一·净句四针 118 卷全零——诗体在卷面零面·卷头岑參四卷簇恰四入引·notes 行 ↑ 回指整行域空首引·题名齐整）；**使者题面簇**（「入京使」qts2/ws2/tj0/hist0——只题面非史面·V089 封大夫/V090 杜拾遺判例第三枚；「逢入京使」同断言）；**两通鉴窗口首入册**（至德一平安火+太和九報平安——各恰一·域空首引·平安 tj×6 拆账只计不引）+**「紙筆」跨域消歧**（通鑑/史部/全唐詩各恰一·同串不同面只登记不挪）；**两史零面+注家故园面入引**（jts/xts 十一文件全零断言·qss-04「宋之問詩故園長在目」注家语面入引·qss-03 三岑面已册零重开只对照·V018 署名 PENDING 零重开）；净句四针通鑑/史部/全唐詩全零；正文第二引第三十九例零重开；KNOWN 零如实记录第四十七例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-300-scene' AS id, 'bg-300-scene' AS subject_id, 'context' AS property_key, '无校记账+三面逐字一致入引：选本页 <poem> 二联面存原样（本页 {{另|}} 恰零断言）；存储面（V018 四行）=选本 json 二联=页面逐字全同断言（生成段）；净句四针通鑑/史部/全唐詩全零；正文第二引第三十九例零重开（V018 句读式不重开断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-300-city' AS id, 'bg-300-city' AS subject_id, 'context' AS property_key, '转录面入引（V090 对照判例——源在则引）：vol201 锚+转录指针 qts-wide 各恰一断言；净句四针118 卷全零断言（诗体在卷面零面——source-quantangshi-201 V025 已立故入引）；卷头「| notes    =  ''''''岑參''''''」岑參四卷簇恰四入引；ws 页头 header 七行+notes 行 ↑ 回指 vol201（整行域空首引）+category 三行（七言絕句 42 页/懷鄉詩 3 页闭域含本页——整理者动作不升格 V048）；**使者题面簇**「入京使」qts2/ws2/tj0/hist0+「逢入京使」同断言——使者只题面非史面（V089/V090 判例第三枚）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-300-world' AS id, 'bg-300-world' AS subject_id, 'context' AS property_key, '**两通鉴窗口首入册**：W1 tj-218 至德元年「平安火不至，上始懼。」（潼关警烽火制面·全快照恰一·域空首引·窗口断言）+ W2 tj-245 太和九年「韓約不報平安」（朝仪报平安面·全快照恰一·域空首引·窗口断言）；「平安」tj×6 拆账（烽火/朝仪/人名/平安狀——只计不引）·「報平安」tj×2；**「紙筆」跨域消歧**通鑑/史部/全唐詩各恰一断言——同串不同面只登记不挪；净句四针通鑑/史部全零；系年第六十六次判决两窗口只立该段纪年（皆制度礼面与本诗不相连）——零铸造不变量——对照判决非史实因果' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-300-person' AS id, 'bg-300-person' AS subject_id, 'context' AS property_key, '**两史零面+注家故园注面入引**：快照「岑參」jts/xts 十一文件全零断言；qss-04「宋之問詩故園長在目」注家故园语面入引（hist 恰一·域空首引——本诗「故園」语面在注本非本事）；qss-03 三岑面零重开只对照（兄弟皆好 V090 已册/九日寄岑參通考 V089 已册/出門入門只登）；V025 早朝面只对照；V018 署名 PENDING 零重开；**恰零枚新建 source（V083 同型第三枚）**——复用 ws-t300-300/tongjian-events/quantangshi-201/dushi-xiangzhu（V017 卷四）——audit 零 INSERT/回滚零 source 删除；KNOWN 零如实记录第四十七例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-300-scene' AS subject_id, 'context' AS property_key, 'claim-bg-300-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-300-city' AS subject_id, 'context' AS property_key, 'claim-bg-300-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-300-world' AS subject_id, 'context' AS property_key, 'claim-bg-300-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-300-person' AS subject_id, 'context' AS property_key, 'claim-bg-300-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-300-scene' AS id, 'work-t300-300' AS work_id, 'SCENE' AS layer, '**无校记账+三面逐字一致（V088/V090 同型第三枚）**：存储面（V018 四行，version_code=ws-raw）作「故園東望路漫漫，……憑君傳語報平安。」；选本页 <poem> 二联面与存储**逐字全同**、选本 json 二联又与存储拆联全同（生成断言——V018「正文与页面逐字一致」之 KNOWN 在册零重开）；本页 {{另|}} **恰零**断言——无校记即无校记，不造异文，只登记。**只登记不裁决**。**正文第二引第三十九例**：V018 句读式一引在先零重开硬断言。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-300-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-300-city' AS id, 'work-t300-300' AS work_id, 'CITY' AS layer, '**转录面可引（V090 对照判例——同制两态）**：此诗在《全唐詩》卷面**无正文**——vol201 只锚「==[[逢入京使]]==」+ 转录指针「{{:逢入京使}}」（qts-wide 各恰一断言）；净句四针 118 卷**全零**断言。与 V090 之别在**源账**：source-quantangshi-201 已由 V025 立，故卷面锚+指针+卷头「| notes    =  ''''''岑參''''''」面（岑參四卷簇恰四）**入引**——同是转录面，源在则引、源无则只登账（两态各一枚在册）。ws 页 notes 行「↑ [[全唐詩/卷201#逢入京使|全唐詩·卷201]]」↑ 回指即转录面所在卷（整行域空首引——回指对象不引）。**使者题面簇（V089 封大夫/V090 杜拾遺判例第三枚）**：「入京使」全快照 qts=2（vol201 锚+指针）/ws=2（title 行+notes 行）/tj=0/hist=0——**使者只题面、非史面**；「逢入京使」同 2/2/0/0。category 三行（七言絕句 42 页/懷鄉詩 3 页闭域含本页）系整理者动作：非史料声明、不升格（V048）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-300-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-300-world' AS id, 'work-t300-300' AS work_id, 'WORLD' AS layer, '**两通鉴窗口首入册（平安面拆账）**：W1 tj-218 至德元年「平安火不至，上始懼。」——潼关警烽火制面（全快照恰一·域空首引·窗口断言）；W2 tj-245 太和九年「韓約不報平安」——朝仪报平安面（全快照恰一·域空首引·窗口断言）。**「平安」tj×6 拆账**：烽火面/朝仪面/人名面/平安狀面——只计不引；「報平安」tj×2 即上两面。**「紙筆」跨域消歧（V090 諫書判例同型）**：诗行「馬上相逢無紙筆」与通鑑「紙筆」（光化三年面）、新史「紙筆」（王勃面）**同串不同面**——各恰一断言；只登记不挪。净句四针通鑑/史部全零。**系年第六十六次判决**：两窗口只立该段纪年（至德一=平安火 / 太和九=報平安——皆制度礼面，与本诗语境不相连）——**零铸造不变量**——不主张本诗作于任何年；窗口面与诗为对照判决非史实因果。' AS body_text, 'SENIOR' AS audience, 'claim-bg-300-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-300-person' AS id, 'work-t300-300' AS work_id, 'PERSON' AS layer, '**两史零面+注家故园注面入引（V089/V090 同账）**：岑參于旧史/新史文苑传皆零面——快照「岑參」jts/xts 十一文件**全零**断言。注家面入引：qss-04「宋之問詩故園長在目」（仇注引宋之問面——**注家故园语面**·hist 恰一·域空首引；本诗「故園」二字之语面在注本，非本事）；qss-03 岑面三处（兄弟皆好锚 V090 已册、九日寄岑參通考面 V089 已册、出門入門面只登）**零重开只对照**；V025 早朝面只对照。**恰零枚新建 source（V083 同型第三枚）**——复用四枚：source-ws-t300-300（V018 立）/source-zizhi-tongjian-events（V015 立）/source-quantangshi-201（V025 立）/source-dushi-xiangzhu（**V017 立——卷四**）；audit 断言本文件零 source INSERT、回滚零 source 删除。V018 署名 claim 挂 PENDING 零重开。**KNOWN 零如实记录第四十七例**（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-300-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（5 对——city 层双源：选本页+全唐詩卷201） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-300-scene' AS claim_id, 'source-ws-t300-300' AS source_id, '选本页 <poem> 二联面存原样（**无校记账**——本页 {{另|}} 恰零断言/三面逐字一致断言在生成段/V018 句读式零重开不碰；此页源 V018 已立——复用零新建）' AS locator, '<poem>
故園東望路漫漫，雙袖龍鍾淚不乾。
馬上相逢無紙筆，憑君傳語報平安。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-300-city' AS claim_id, 'source-ws-t300-300' AS source_id, '页头 header 七行（title=逢入京使=页名=选本題——题名齐整/author=岑參/notes 行 ↑ 回指 vol201 转录面——整行域空首引·回指对象不引）+category 三行（七言絕句 42 页/懷鄉詩 3 页闭域含本页——整理者动作：非史料声明、不升格 V048；使者题面簇断言在生成段）' AS locator, '{{header
| title    = 逢入京使
| section  =
| author   = 岑參
| previous = 
| next     =
| notes    ={{Textquality|75%}} ↑ [[全唐詩/卷201#逢入京使|全唐詩·卷201]]……[[Category:唐詩]]
[[Category:七言絕句]]
[[Category:懷鄉詩]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-300-city' AS claim_id, 'source-quantangshi-201' AS source_id, '全唐詩卷201 卷头（「| notes    =  ''''''岑參''''''」岑參四卷簇恰四）+ 锚与转录指针（**转录面两件套**——qts-wide 各恰一；诗体在卷面零面——净句四针全零断言在生成段；本源 V025 已立——复用零新建）' AS locator, '{{Collection header
| title    = [[../]]
| section  = 卷二百〇一
| noauthor   = 
| previous = [[../卷200|卷二百]]
| next     = [[../卷202|卷二百〇二]]
| notes    =  ''''''岑參''''''……==[[逢入京使]]==
{{:逢入京使}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-300-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '两通鉴窗口首入册：至德元年平安火不至（tj-218·全快照恰一·域空首引·窗口断言）……太和九年韓約不報平安（tj-245·全快照恰一·域空首引·窗口断言）；平安 tj×6 拆账/報平安 tj×2 只计不引；「紙筆」跨域消歧只登记不挪；净句四针通鑑/史部全零；零铸造不变量' AS locator, '平安火不至，上始懼。……韓約不報平安' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-300-person' AS claim_id, 'source-dushi-xiangzhu' AS source_id, '杜詩詳註卷四仇注引宋之問「故園長在目」（**注家故园语面**·hist 恰一·域空首引；qss-03 三岑面V089/V090 已册零重开只对照；两史零面断言在生成段；本源 V017 立——复用零新建）' AS locator, '宋之問詩故園長在目' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七绝四行 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-300-scene' AS background_id, 'text-work-t300-300-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-300-city' AS background_id, 'text-work-t300-300-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-300-world' AS background_id, 'text-work-t300-300-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-300-person' AS background_id, 'text-work-t300-300-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 91, 'Cen Shen''s "Meeting an Envoy Bound for the Capital" (work-t300-300) background layers (stage-D poem 72; seven-character quatrain, four lines, bgline mapping 1/1/1/1 — same lineage as V066). Dating verdict sixty-sixth: the two Tongjian windows establish only their own segments'' chronology (Zhide 1st year = the peace-beacon failing; Taihe 9th year = Han Yue not reporting peace) — institutional/ritual faces, unconnected to the poem''s context — zero minting, no claim about the poem''s date. NEW SOURCE, exactly ZERO: third zero-new-source migration of the V083 type — four sources reused: source-ws-t300-300 (V018), source-zizhi-tongjian-events (V015), source-quantangshi-201 (V025), source-dushi-xiangzhu (V017, volume 4); audit asserts zero poetry_source INSERT / zero source deletions in rollback. NO-COLLATION FACE + three-face verbatim identity (third instance of the V088/V090 type): stored face (= selection-json two couplets) = anthology page <poem> face, verbatim (generation-asserted); zero {{另|}} markers on this page (asserted). TRANSCLUSION FACE, CITED — the paired contrast to V090: the volume face again carries no body (vol201 anchor + {{:…}} pointer, each exactly once qts-wide; the 4 net-sentence needles zero across all 118 volumes), but because source-quantangshi-201 was established by V025, the anchor+pointer pair and the volume head''s Censhen cluster face (exactly four) ARE quoted here — same regime, two states on the ledger: cited when a source exists, ledgered when it does not. ENVIOY TITLE-FACE CLUSTER (third instance after V089 封大夫 / V090 杜拾遺): 入京使 exactly 2× in qts (vol201 anchor+pointer), 2× on this page, zero in Tongjian/histories — the envoy exists only as a title face. WORLD, two Tongjian windows first cited: 至德 1st year "平安火不至，上始懼。" (the peace-beacon system failing at the pass; exactly once snapshot-wide, domain-empty first citation) + 太和 9th year "韓約不報平安" (court-ritual peace reporting; exactly once, domain-empty first citation); 平安 tj×6 disaggregated (beacon/ritual/personal-name/report faces, counted not cited), 報平安 tj×2; 紙筆 cross-domain disambiguation (Tongjian 光化3 face + New唐书 Wang Bo face + the poem, each exactly once — same string, different faces, ledgered never relocated). PERSON: zero face in the two histories (11 files asserted zero); commentary face quoted: qss-04 "宋之問詩故園長在目" (the commentator''s home-garden diction face — a language face in the commentary, not an event; exactly once, domain-empty first citation); the three qss-03 Cen faces (V089/V090 already cited) contrast only; V025 morning-audience face contrast only. KNOWN zero honestly recorded (forty-seventh instance); body use-ceiling thirty-ninth instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 91);
COMMIT;
