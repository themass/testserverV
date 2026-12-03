-- V089：岑參《輪臺歌奉送封大夫出師西征》(work-t300-296) 四层背景（阶段 D 第 70 首·校记入面与转录面）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014、V015、V016、V017、V018、V020–V027、V032、V033、V035、V039、
--       V042、V047、V048、V049、V052、V053、V055–V088 已执行
--       （work-t300-296 与其 text-work-t300-296-ws 十八行（version_code=ws-raw——V018 立此诗正文
--       走选本页路：维基文库页面 輪臺歌奉送封大夫出師西征，底本 全唐詩；存储十八行=选本 json 九联=
--       选本页拆记取正式面逐字全同（生成断言）；claim-t300-296-text 之 KNOWN 句读式
--       「輪臺城頭夜吹角，……今見功名勝古人。」在册零重开不碰；
--       source-ws-t300-296（V018 立）与 source-zizhi-tongjian-events（V015 立）是既有行——本迁移
--       复用零新建；**本迁移恰新建一枚 source：source-dushi-xiangzhu-03**（《杜詩詳註》卷三——
--       注本源型第一枚，通考面所在——audit 断言本文件恰一枚 poetry_source INSERT、回滚恰删此一枚）；
--       person-tang-cen-shen 挂 PENDING 署名（V018 四首同挂）；判例在册句（V018 句读式、
--       V073 他页 50% notes 串——只对照不重开）。
--
-- 数据源（可复现）：emit_v089.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/輪臺歌奉送封大夫出師西征.txt（<poem> 九联行含**三处内嵌单字式校记**——三行整行域空
--   首引；正式读法=存储面拆记取正式逐字断言；异文读法三式全快照零面断言；{{另|}} 142 页闭域只档扫；
--   页头 header 七行——title=页名=选本題（题名齐整）/author=岑參/notes 行 ↑ 回指 vol199（整行
--   域空首引）；category 三行——七言古詩 11 页/邊塞詩 13 页闭域含本页）；全唐詩快照卷199
--   （锚+转录指针各 qts-wide 恰一——**转录面**：诗体在卷面零面；净句十八针 118 卷全零断言；卷头
--   「| notes    =  '''岑參'''」qts-wide 恰四——岑參四卷簇只登账不引——source-quantangshi-199 未立）
--   +选本 json（第 296 首——題/作者面；九联=存储拆二断言）+V018 存储面重建（十八行=选本 json 九联=
--   页面拆记取正式面逐字断言）+fetch.log（卷199 2011 chars 在册凭证只断言不入引）+通鑑 75 卷
--   （**两通鉴窗口首入册**：tj-217 天寶十三年「甲子，以千里為金吾大將軍，以封常清權北庭都護、伊西
--   節度使。」全快照恰一·域空首引·窗口断言；tj-218 至德元年「公不見高仙芝，封常清乎？」全快照恰
--   一·域空首引·窗口断言）+史部 14 文件负证（「岑參」jts/xts 十一文件全零——**两史零面**；注本
--   面：qss-卷03「九日寄岑參」条注通考句——**快照唯一岑參传记面**·域空首引·同注前段杜甫他诗系年
--   只登不挪）+全唐詩负证（净句十八针全零；「封大夫」恰二十全在岑參卷簇诗题名面——**题面簇**）+
--   既有迁移引文域逐句查重——在册零重开、复用源在册前提全部生成时断言。**系年第六十四次判决**：
--   两通鉴窗口只立该段纪年——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 4 组逐字引用（(claim,source) 主键每对恰一行）+
--   18 background_line（七古十八行 **4/4/5/5**：scene→1-4 city→5-8 world→9-13 person→14-18，
--   绑 text-work-t300-296-ws 的 18 行）+ 恰新建 source 一枚（source-dushi-xiangzhu-03）+
--   不碰 poetry_text_line。
-- 不做：**不新建除 dushi-xiangzhu-03 外的任何 source**（audit 断言恰一枚、回滚恰删此一枚）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「校记写在诗行里、诗体在卷面零面、史部对诗人是注本唯一面」）：
--   * **校记只登记不裁决**：正式读法=存储面是快照现状，拆记取正式断言只证逐字、不裁何读为正；
--     异文读法全快照零面即零面——只登校记里的面；
--   * **转录面只登账不引**：vol199 锚+指针与卷头岑參四卷簇是快照事实，source-quantangshi-199 未立
--     ——不引卷面（诗体在卷面零面——引无可引）；
--   * **「封大夫」题面簇只登记不并读**：qts 恰二十全在岑參卷簇诗题名面；「封常清」在通鑑有面
--     （tj×5）、在 qts 零面——题面簇与传记面两线，不裁决所指、不并读；
--   * **两通鉴窗口只立该段纪年**：天寶十三=封常清授北庭都護伊西節度使、至德一=高仙芝封常清回顾——
--     窗口事件与诗为对照判决非史实因果；本诗不考系年（零铸造不变量）；
--   * **注本通考面只立三件事**（南陽人/天寶三載進士/衛率府兵曹參軍）——注本是本地唯一传记面，
--     单源；同注前段「此當是{{YL|天寶十三載}}九月作」系杜甫他诗系年——他诗条目只登不挪
--     （V081 判例同型）——两处的天寶十三载只是纪年重合，不连读；
--   * **两史零面**：快照无两史传记面即无面——不铸诗人史实背景行之外的面；
--   * 「通鉴无名/净句全零」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第四十五例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014–V018/V020–V027/V032/V033/V035/V039/V042/V047–V049/V052/V053/V055–V088
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 88，不含 89
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-296-%';             -- 空
--   SELECT id FROM poetry_source WHERE id = 'source-dushi-xiangzhu-03'; -- 空（本迁移新建）
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-296','source-zizhi-tongjian-events');
--                                                                        -- 各恰一行（既有）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-296-ws';  -- 恰 18
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-296-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-296';                                  -- 18（4/4/5/5）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-296-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id = 'source-dushi-xiangzhu-03';  -- 1
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-296'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-296';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-296-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V089_rollback.sql（按 id 全枚举删除；source 恰删 source-dushi-xiangzhu-03 一枚——
--   本迁移新建（恰一枚，审计断言）；ws-t300-296/tongjian-events 系 V018/V015 所立——绝不删；
--   work-t300-296 本体与其 text_line 18 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. 新建注本源一枚（source-dushi-xiangzhu-03——通考面所在，注本源型第一枚） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-dushi-xiangzhu-03' AS id, '《杜詩詳註》卷三（清仇兆鰲注）' AS title, '仇兆鰲' AS author, '欽定四庫全書本（维基文库录入本，页面标注需据扫描版校对；{{YL|}}、{{SK notes|}}、{{SK anchor|}} 等录入标记在引文中原样保留）' AS edition, 'https://zh.wikisource.org/wiki/杜詩詳註_(四庫全書本)/卷03' AS url, '公有领域古籍。卷三是「九日寄岑參」条所在——岑參无史传，快照里他的唯一传记面在此条的「通考」注里（南陽人/天寶三載進士/衛率府兵曹參軍）。reliability 不代表已核验。' AS rights_note, 'PENDING' AS verification_status, 'YEAR_BOOK' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-296-scene' AS id, 'BACKGROUND' AS entity_type, '296-scene' AS slug, '眼前：三处校记与存储面' AS title, '四层处境背景（阶段 D 第 70 首·七古十八行 **4/4/5/5**——长诗新形制，最近先例 V085 五古十六行 4/4/4/4）；史实句均有逐字引证；系年第六十四次判决（两通鉴窗口只立该段纪年——天寶十三封常清授北庭/至德一高仙芝封常清回顾——零铸造不变量——不主张本诗作于任何年）；**恰新建 source 一枚**（source-dushi-xiangzhu-03《杜詩詳註》卷三——注本源型第一枚，格式依 V025 所立 source-dushi-xiangzhu-05；audit 断言 INSERT 恰一枚/回滚恰删一枚；V083 零新建/ V082 起恰一枚两制中恰一枚制的第七枚）；**校记入面**（三处内嵌单字式校记·三行整行域空首引·正式读法=存储面拆记取正式逐字断言·异文读法三式全快照零面断言·{{另|}} 142 页闭域只档扫不升格）；**转录面**（vol199 锚+指针各恰一·净句十八针 118 卷全零——诗体在卷面零面·source-quantangshi-199 未立 ledgered not quoted·卷头岑參四卷簇只登账不引·notes 行 ↑ 回指整行域空首引·题名齐整对照 V088 三面题名分歧）；**「封大夫」题面簇**（qts 恰二十全在岑參卷簇诗题名面·ws 只此页·tj/hist 全零——只题面非传记面·封常清 tj×5/qts×0 只登记不并读）；**两史零面+注本通考面唯一面**（jts/xts 十一文件全零断言·通考句域空首引·他诗条目只登不挪·V018 署名 PENDING零重开）；净句十八针通鑑/史部/全唐詩全零；正文第二引第三十七例零重开；KNOWN 零如实记录第四十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-296-city' AS id, 'BACKGROUND' AS entity_type, '296-city' AS slug, '这座城：转录面与卷头署名' AS title, '四层处境背景（阶段 D 第 70 首·七古十八行 **4/4/5/5**——长诗新形制，最近先例 V085 五古十六行 4/4/4/4）；史实句均有逐字引证；系年第六十四次判决（两通鉴窗口只立该段纪年——天寶十三封常清授北庭/至德一高仙芝封常清回顾——零铸造不变量——不主张本诗作于任何年）；**恰新建 source 一枚**（source-dushi-xiangzhu-03《杜詩詳註》卷三——注本源型第一枚，格式依 V025 所立 source-dushi-xiangzhu-05；audit 断言 INSERT 恰一枚/回滚恰删一枚；V083 零新建/ V082 起恰一枚两制中恰一枚制的第七枚）；**校记入面**（三处内嵌单字式校记·三行整行域空首引·正式读法=存储面拆记取正式逐字断言·异文读法三式全快照零面断言·{{另|}} 142 页闭域只档扫不升格）；**转录面**（vol199 锚+指针各恰一·净句十八针 118 卷全零——诗体在卷面零面·source-quantangshi-199 未立 ledgered not quoted·卷头岑參四卷簇只登账不引·notes 行 ↑ 回指整行域空首引·题名齐整对照 V088 三面题名分歧）；**「封大夫」题面簇**（qts 恰二十全在岑參卷簇诗题名面·ws 只此页·tj/hist 全零——只题面非传记面·封常清 tj×5/qts×0 只登记不并读）；**两史零面+注本通考面唯一面**（jts/xts 十一文件全零断言·通考句域空首引·他诗条目只登不挪·V018 署名 PENDING零重开）；净句十八针通鑑/史部/全唐詩全零；正文第二引第三十七例零重开；KNOWN 零如实记录第四十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-296-world' AS id, 'BACKGROUND' AS entity_type, '296-world' AS slug, '这个天下：封大夫题面与两通鉴窗口' AS title, '四层处境背景（阶段 D 第 70 首·七古十八行 **4/4/5/5**——长诗新形制，最近先例 V085 五古十六行 4/4/4/4）；史实句均有逐字引证；系年第六十四次判决（两通鉴窗口只立该段纪年——天寶十三封常清授北庭/至德一高仙芝封常清回顾——零铸造不变量——不主张本诗作于任何年）；**恰新建 source 一枚**（source-dushi-xiangzhu-03《杜詩詳註》卷三——注本源型第一枚，格式依 V025 所立 source-dushi-xiangzhu-05；audit 断言 INSERT 恰一枚/回滚恰删一枚；V083 零新建/ V082 起恰一枚两制中恰一枚制的第七枚）；**校记入面**（三处内嵌单字式校记·三行整行域空首引·正式读法=存储面拆记取正式逐字断言·异文读法三式全快照零面断言·{{另|}} 142 页闭域只档扫不升格）；**转录面**（vol199 锚+指针各恰一·净句十八针 118 卷全零——诗体在卷面零面·source-quantangshi-199 未立 ledgered not quoted·卷头岑參四卷簇只登账不引·notes 行 ↑ 回指整行域空首引·题名齐整对照 V088 三面题名分歧）；**「封大夫」题面簇**（qts 恰二十全在岑參卷簇诗题名面·ws 只此页·tj/hist 全零——只题面非传记面·封常清 tj×5/qts×0 只登记不并读）；**两史零面+注本通考面唯一面**（jts/xts 十一文件全零断言·通考句域空首引·他诗条目只登不挪·V018 署名 PENDING零重开）；净句十八针通鑑/史部/全唐詩全零；正文第二引第三十七例零重开；KNOWN 零如实记录第四十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-296-person' AS id, 'BACKGROUND' AS entity_type, '296-person' AS slug, '这个人：两史零面与注本通考' AS title, '四层处境背景（阶段 D 第 70 首·七古十八行 **4/4/5/5**——长诗新形制，最近先例 V085 五古十六行 4/4/4/4）；史实句均有逐字引证；系年第六十四次判决（两通鉴窗口只立该段纪年——天寶十三封常清授北庭/至德一高仙芝封常清回顾——零铸造不变量——不主张本诗作于任何年）；**恰新建 source 一枚**（source-dushi-xiangzhu-03《杜詩詳註》卷三——注本源型第一枚，格式依 V025 所立 source-dushi-xiangzhu-05；audit 断言 INSERT 恰一枚/回滚恰删一枚；V083 零新建/ V082 起恰一枚两制中恰一枚制的第七枚）；**校记入面**（三处内嵌单字式校记·三行整行域空首引·正式读法=存储面拆记取正式逐字断言·异文读法三式全快照零面断言·{{另|}} 142 页闭域只档扫不升格）；**转录面**（vol199 锚+指针各恰一·净句十八针 118 卷全零——诗体在卷面零面·source-quantangshi-199 未立 ledgered not quoted·卷头岑參四卷簇只登账不引·notes 行 ↑ 回指整行域空首引·题名齐整对照 V088 三面题名分歧）；**「封大夫」题面簇**（qts 恰二十全在岑參卷簇诗题名面·ws 只此页·tj/hist 全零——只题面非传记面·封常清 tj×5/qts×0 只登记不并读）；**两史零面+注本通考面唯一面**（jts/xts 十一文件全零断言·通考句域空首引·他诗条目只登不挪·V018 署名 PENDING零重开）；净句十八针通鑑/史部/全唐詩全零；正文第二引第三十七例零重开；KNOWN 零如实记录第四十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-296-scene' AS id, 'bg-296-scene' AS subject_id, 'context' AS property_key, '校记入面入引：选本页 <poem> 九联行存原样含三处内嵌单字式校记（三行整行域空首引断言）；正式读法=存储面（V018 十八行）拆记取正式逐字断言（生成段）；异文读法三式全快照零面断言；{{另|}} 页闭域 142 只档扫不升格；净句十八针通鑑/史部/全唐詩全零断言；正文第二引第三十七例零重开（V018 句读式不重开断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-296-city' AS id, 'bg-296-city' AS subject_id, 'context' AS property_key, '转录面入引：vol199 锚+转录指针 qts-wide 各恰一断言；净句十八针 118 卷全零断言（诗体在卷面零面——source-quantangshi-199 未立·ledgered not quoted）；卷头「| notes    =  ''''''岑參''''''」qts-wide 恰四（岑參四卷簇）只登账不引；ws 页头 header 七行+notes 行 ↑ 回指 vol199（整行域空首引）+category 三行（七言古詩 11 页/邊塞詩 13 页闭域含本页——整理者动作不升格 V048）；题名齐整（页名=json 題=页头 title 同一串——对照 V088 三面题名分歧此诗无分歧面）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-296-world' AS id, 'bg-296-world' AS subject_id, 'context' AS property_key, '**两通鉴窗口首入册**：W1 tj-217 天寶十三年「甲子，以千里為金吾大將軍，以封常清權北庭都護、伊西節度使。」（全快照恰一·域空首引·窗口断言）+ W3 tj-218 至德元年「公不見高仙芝，封常清乎？」（全快照恰一·域空首引·窗口断言——安史语境与本诗西征语境不相连只登记）；**「封大夫」题面簇**qts 恰二十全在岑參卷簇（vol198–201）诗题名面+ws 只此页+tj/hist 全零断言——只题面非传记面（封常清 tj×5/qts×0——题面簇与通鑑面只登记不并读·不裁决所指）；净句十八针通鑑/史部全零；系年第六十四次判决两窗口只立该段纪年——零铸造不变量——对照判决非史实因果' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-296-person' AS id, 'bg-296-person' AS subject_id, 'context' AS property_key, '**两史零面+注本通考面唯一面**：快照「岑參」jts/xts 十一文件全零断言；杜詩詳註卷三「九日寄岑參」条注通考句入引（南陽人/天寶三載進士/衛率府兵曹參軍——域空首引·快照唯一传记面）；同注前段「此當是{{YL|天寶十三載}}九月作」系杜甫他诗系年——他诗条目只登不挪（V081 判例同型）；**恰新建 source 一枚 source-dushi-xiangzhu-03**（注本源型第一枚——audit 恰一枚/回滚恰删一枚）；V018 署名 claim 挂 PENDING 零重开；KNOWN 零如实记录第四十五例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-296-scene' AS subject_id, 'context' AS property_key, 'claim-bg-296-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-296-city' AS subject_id, 'context' AS property_key, 'claim-bg-296-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-296-world' AS subject_id, 'context' AS property_key, 'claim-bg-296-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-296-person' AS subject_id, 'context' AS property_key, 'claim-bg-296-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-296-scene' AS id, 'work-t300-296' AS work_id, 'SCENE' AS layer, '**校记入面（三处内嵌单字式校记）**：选本页 <poem> 九联行存原样，行四/行五/行七各嵌一枚单字式校记——「上將擁旄西出征，{{另|平明|小胡}}吹笛大軍行。」/「四邊{{另|伐|戍}}鼓雪海湧，三軍大呼陰山動。」/「劒河風急雪片闊，{{另|沙|河}}口石凍馬蹄脫。」（三行整行域空**首引**断言；{{另|}} 页闭域 142 页含本页只档扫不升格）。**正式读法（校记第一位）= 存储面（V018 十八行，version_code=ws-raw）**：「平明吹笛大軍行。」/「四邊伐鼓雪海湧，」/「沙口石凍馬蹄脫。」——拆记取正式 = 存储逐字（生成断言三点全同——V018「正文与页面逐字一致」之 KNOWN 在册零重开）。异文读法全快照零面：「小胡吹笛大軍行」/「戍鼓雪海湧」/「河口石凍馬蹄脫」tj/hist/qts/ws 全零断言——异文只在页内校记里有面。**只登记不裁决**——不排除任何一面另有所据。**正文第二引第三十七例**：V018 句读式一引在先零重开硬断言。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-296-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-296-city' AS id, 'work-t300-296' AS work_id, 'CITY' AS layer, '**转录面（诗体在卷面零面）**：此诗在《全唐詩》卷面**无正文**——vol199 只一枚锚「==[[輪臺歌奉送封大夫出師西征]]==」+ 转录指针「{{:輪臺歌奉送封大夫出師西征}}」（qts-wide 各恰一断言）；净句十八针 118 卷**全零**断言——诗体在卷快照无面，转录指针面是卷面唯一面（**source-quantangshi-199 未立——ledgered not quoted**，V088 判例同型）。卷头面「| notes    =  ''''''岑參''''''」标岑參卷——qts-wide 恰四（vol198/199/200/201 岑參四卷簇）只登账不引。ws 页 notes 行「↑ [[全唐詩/卷199#輪臺歌奉送封大夫出師西征|全唐詩·卷199]]」**↑ 回指**即转录面所在卷（整行域空首引——回指对象不引）。**题名齐整**：选本页名 = 选本 json 題 = 页头 title（三制同一串——对照 V088 三面题名分歧，此诗无分歧面，只登记齐整）。category 三行（七言古詩 11 页/邊塞詩 13 页闭域含本页）系整理者动作：非史料声明、不升格（V048）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-296-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-296-world' AS id, 'work-t300-296' AS work_id, 'WORLD' AS layer, '**两通鉴窗口首入册（天寶十三 + 至德一）**：W1 tj-217 天寶十三年窗口「甲子，以千里為金吾大將軍，以封常清權北庭都護、伊西節度使。」——封常清授西陲北庭都护/伊西节度使（「出師西征」之人身份面；全快照恰一·域空首引）；W3 tj-218 至德元年窗口「公不見高仙芝，封常清乎？」——火拔歸仁對哥舒翰回顾性把高仙芝与封常清并提（全快照恰一·域空首引——安史语境，与本诗西征语境不相连，只登记不连读）。**「封大夫」题面簇**：字符串「封大夫」qts **恰二十**——全在岑參卷簇（vol198–201）的诗题名面（北庭西郊候封大夫受降回軍獻上 / 奉陪封大夫宴得征字時封公兼鴻臚卿 / 陪封大夫宴瀚海亭納涼 / 獻封大夫破播仙凱歌六首 等），ws 只此页、tj/hist 全零——「封大夫」在快照只题面、非传记面（「封常清」在通鑑有面 tj×5、在 qts 零面——题面簇与通鑑封常清面**只登记不并读**，不裁决所指）。净句十八针通鑑/史部全零。**系年第六十四次判决**：两通鉴窗口只立该段纪年（天寶十三=封常清授北庭都护伊西节度使 / 至德一=高仙芝封常清回顾）——**零铸造不变量**——不主张本诗作于任何年；窗口事件与诗为对照判决非史实因果。' AS body_text, 'SENIOR' AS audience, 'claim-bg-296-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-296-person' AS id, 'work-t300-296' AS work_id, 'PERSON' AS layer, '**两史零面+注本通考面唯一面**：岑參于旧史/新史文苑传皆零面——快照「岑參」jts/xts 十一文件**全零**断言；传记面只在注本：杜詩詳註卷三「九日寄岑參」条注「**通考岑參南陽人{{YL|天寶三載}}進士解褐為衛率府兵曹參軍**」（域空首引——快照**唯一**岑參传记面；同注前段「此當是{{YL|天寶十三載}}九月作」系**杜甫他诗**之系年——他诗条目**只登不挪**，V081 判例同型，不挪入本诗系年）。**恰新建 source 一枚 source-dushi-xiangzhu-03**（《杜詩詳註》卷三——通考面所在——**注本源型第一枚**，格式依 V025 所立 source-dushi-xiangzhu-05——audit 断言本文件恰一枚 poetry_source INSERT、回滚恰删此一枚）。注本通考面只立「南陽人/天寶三載進士/衛率府兵曹參軍」三件事，零铸造——不为本诗系年背书。V018 署名 claim 挂 PENDING 零重开（person-tang-cen-shen 四首同挂）。**KNOWN 零如实记录第四十五例**（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-296-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文 ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-296-scene' AS claim_id, 'source-ws-t300-296' AS source_id, '选本页 <poem> 九联行存原样（**三处内嵌单字式校记**——三行整行域空首引断言/正式读法=存储面拆记取正式逐字断言在生成段/异文读法三式全快照零面断言/{{另|}} 142 页闭域只档扫不升格；此页源 V018 已立——复用零新建）' AS locator, '<poem>
輪臺城頭夜吹角，輪臺城北旄頭落。
羽書昨夜過渠黎，單于已在金山西。
戍樓西望煙塵黑，漢兵屯在輪臺北。
上將擁旄西出征，{{另|平明|小胡}}吹笛大軍行。
四邊{{另|伐|戍}}鼓雪海湧，三軍大呼陰山動。
虜塞兵氣連雲屯，戰場白骨纏草根。
劒河風急雪片闊，{{另|沙|河}}口石凍馬蹄脫。
亞相勤王甘苦辛，誓將報主靜邊塵。
古來青史誰不見，今見功名勝古人。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-296-city' AS claim_id, 'source-ws-t300-296' AS source_id, '页头 header 七行（title=輪臺歌奉送封大夫出師西征=页名=选本題——题名齐整/author=岑參/notes 行 ↑ 回指 vol199 转录面——整行域空首引·回指对象不引）+category 三行（七言古詩 11 页/邊塞詩 13 页闭域含本页——整理者动作：非史料声明、不升格 V048）' AS locator, '{{header
| title    = 輪臺歌奉送封大夫出師西征
| section  = 
| author   = 岑參
| previous = 
| next     = 
| notes    = {{Textquality|75%}} ↑ [[全唐詩/卷199#輪臺歌奉送封大夫出師西征|全唐詩·卷199]]……[[Category:唐詩]]
[[Category:七言古詩]]
[[Category:邊塞詩]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-296-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '两通鉴窗口首入册：天寶十三年封常清授北庭都護伊西節度使（tj-217·全快照恰一·域空首引·窗口断言）……至德元年高仙芝封常清回顾并提（tj-218·全快照恰一·域空首引·窗口断言·安史语境与本诗不相连只登记）；「封大夫」题面簇只登记不并读；净句十八针通鑑/史部全零；零铸造不变量' AS locator, '甲子，以千里為金吾大將軍，以封常清權北庭都護、伊西節度使。……公不見高仙芝，封常清乎？' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-296-person' AS claim_id, 'source-dushi-xiangzhu-03' AS source_id, '杜詩詳註卷三「九日寄岑參」条注（**快照唯一岑參传记面**——通考句域空首引；同注前段「此當是{{YL|天寶十三載}}九月作」系杜甫他诗系年——他诗条目只登不挪·V081 判例同型；两史零面断言在生成段；本迁移新建 source——恰一枚）' AS locator, '{{SK anchor|九日寄岑參}}{{SK notes|此當是{{YL|天寶十三載}}九月作　通考岑參南陽人{{YL|天寶三載}}進士解褐為衛率府兵曹參軍' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七古十八行 4/4/5/5：scene→1-4 city→5-8 world→9-13 person→14-18） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-296-scene' AS background_id, 'text-work-t300-296-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-scene' AS background_id, 'text-work-t300-296-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-scene' AS background_id, 'text-work-t300-296-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-scene' AS background_id, 'text-work-t300-296-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-city' AS background_id, 'text-work-t300-296-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-city' AS background_id, 'text-work-t300-296-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-city' AS background_id, 'text-work-t300-296-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-city' AS background_id, 'text-work-t300-296-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-world' AS background_id, 'text-work-t300-296-ws' AS version_id, 9 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-world' AS background_id, 'text-work-t300-296-ws' AS version_id, 10 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-world' AS background_id, 'text-work-t300-296-ws' AS version_id, 11 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-world' AS background_id, 'text-work-t300-296-ws' AS version_id, 12 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-world' AS background_id, 'text-work-t300-296-ws' AS version_id, 13 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-person' AS background_id, 'text-work-t300-296-ws' AS version_id, 14 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-person' AS background_id, 'text-work-t300-296-ws' AS version_id, 15 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-person' AS background_id, 'text-work-t300-296-ws' AS version_id, 16 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-person' AS background_id, 'text-work-t300-296-ws' AS version_id, 17 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-296-person' AS background_id, 'text-work-t300-296-ws' AS version_id, 18 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 89, 'Cen Shen''s "Song of Luntai" (work-t300-296) background layers (stage-D poem 70; seven-character regulated-ancient poem, eighteen lines, bgline mapping 4/4/5/5 — new long-poem shape, nearest precedent V085 sixteen lines 4/4/4/4). Dating verdict sixty-fourth: two Tongjian windows establish only their own segment''s chronology (Tianbao 13th year = Feng Changqing''s appointment; Zhide 1st year = retrospective pairing) — zero minting — no claim about the poem''s own date. NEW SOURCE, exactly one: source-dushi-xiangzhu-03 (杜詩詳註 vol. 3 — the 通考 biographical face lives there; first source of the annotated-edition subtype, format modeled on V025''s source-dushi-xiangzhu-05) — audit asserts exactly one poetry_source INSERT / rollback deletes exactly this one. COLLATION MARKS IN THE FACE: the anthology page <poem> block carries THREE inline single-character collation markers ({{另|平明|小胡}} / {{另|伐|戍}} / {{另|沙|河}}); each full line domain-empty first-cited; primary reading (= stored face, V018 eighteen lines, version_code ws-raw) asserted verbatim by marker-stripping at generation; the variant readings (小胡吹笛大軍行 / 戍鼓雪海湧 / 河口石凍馬蹄脫) are ZERO across the entire snapshot (asserted); ledgered, never adjudicated. TRANSCLUSION FACE: the poem has NO body in the Quanshi volume face — vol199 carries only the anchor plus a {{:…}} transclusion pointer (each exactly once qts-wide); the 18 net-sentence needles are zero across all 118 volumes; source-quantangshi-199 NOT established (ledgered not quoted, V088 precedent); volume head marks the Censhen four-volume cluster (exactly four qts-wide) ledgered only; the page''s notes line back-references vol199 (domain-empty first citation); title face aligned across page name = json title = header title (contrast V088''s three-way title divergence). THE 封大夫 TITLE-FACE CLUSTER: the string appears exactly 20 times in qts, ALL in Censhen-volume-cluster (vol198–201) poem titles; ws only this page; tj/hist zero — title face only, not a biographical face; the Tongjian 封常清 face (x5) is ledgered never merged. PERSON: zero face in the two histories (11 files asserted zero) + the annotated-edition 通考 face as the ONLY biographical face (domain-empty first citation; the same note''s earlier dating sentence belongs to Du Fu''s other poem — other-poem entry, ledgered never relocated, V081 precedent). KNOWN zero honestly recorded (forty-fifth instance); body use-ceiling thirty-seventh instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 89);
COMMIT;
