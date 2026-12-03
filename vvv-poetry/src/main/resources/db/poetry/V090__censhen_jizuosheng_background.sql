-- V090：岑參《寄左省杜拾遺》(work-t300-298) 四层背景（阶段 D 第 71 首·受赠人题面簇与拾遗补阙两窗口）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014、V015、V016、V017、V018、V020–V027、V032、V033、V035、V039、
--       V042、V047、V048、V049、V052、V053、V055–V089 已执行
--       （work-t300-298 与其 text-work-t300-298-ws 八行（version_code=ws-raw——V018 立此诗正文
--       走选本页路：维基文库页面 寄左省杜拾遺，底本 全唐詩；存储八行=选本 json 四联=选本页四联面
--       逐字全同（生成断言——**三面逐字一致·无校记**）；claim-t300-298-text 之 KNOWN 句读式
--       「聯步趨丹陛，……自覺諫書稀。」在册零重开不碰；
--       source-ws-t300-298（V018 立）、source-zizhi-tongjian-events（V015 立）、
--       source-dushi-xiangzhu-03（V089 立——**新建隔一版即复用**）都是既有行——
--       **本迁移恰零枚新建 source（V083 同型第二枚）**——audit 断言本文件零 poetry_source INSERT、
--       回滚零 source 删除；
--       person-tang-cen-shen 挂 PENDING 署名（V018 四首同挂）；判例在册句（V018 句读式、V025 附岑參詩、
--       V089 通考面——只对照不重开）。
--
-- 数据源（可复现）：emit_v090.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/寄左省杜拾遺.txt（<poem> 四联面与存储/json 逐字全同；**本页 {{另|}} 恰零**——无校记账；
--   页头 header 七行——title=页名=选本題（题名齐整）/author=岑參/notes 行 ↑ 回指 vol200（整行
--   域空首引）；category 三行——五言律詩 76 页/千家詩 26 页闭域含本页）；全唐詩快照卷200（锚+
--   转录指针各 qts-wide 恰一——**转录面**：诗体在卷面零面；净句八针 118 卷全零断言；卷头
--   「| notes    =  '''岑參'''」qts-wide 恰四——岑參四卷簇只登账不引——source-quantangshi-200 未立）
--   +选本 json（第 298 首——題/作者面；四联=存储拆联断言）+V018 存储面重建（八行=选本 json 四联=
--   页面逐字断言）+fetch.log（卷200 6109 chars 在册凭证只断言不入引）+通鑑 75 卷（**两通鉴窗口
--   首入册**：tj-203 垂拱二年「命正諫、補闕、拾遺一人掌之，先責識官，乃聽投表疏。」全快照恰一·
--   域空首引·窗口断言；tj-205 長壽元年「補闕連車載，拾遺平斗量；欋推侍御史，碗脫校書郎。」全快照
--   恰一·域空首引·窗口断言；「拾遺」tj×62 拆账——职官面+「路不拾遺」成语面恰二只计不引）+史部
--   14 文件负证（「岑參」jts/xts 十一文件全零——**两史零面**；「諫書」通鑑/史部各恰一——跨域消歧；
--   注本面：qss-03「{{SK anchor|岑參兄弟皆好}}」他诗条目面入引·qss-04 白雪面只登不引）+全唐詩
--   负证（净句八针全零；「杜拾遺」qts2/ws2/tj0/hist0+「左省」qts3/ws3/tj0/hist0——**受赠人题面
--   簇**）+既有迁移引文域逐句查重——在册零重开、复用源在册前提全部生成时断言。**系年第六十五次
--   判决**：两通鉴窗口只立该段纪年（皆武则天朝拾遗补阙制度面，与本诗语境不相连）——零铸造不变量
--   ——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 4 组逐字引用（(claim,source) 主键每对恰一行）+
--   8 background_line（五律八行 **2/2/2/2**：scene→1-2 city→3-4 world→5-6 person→7-8，
--   绑 text-work-t300-298-ws 的 8 行）+ 恰零枚新建 source（复用三枚）+ 不碰 poetry_text_line。
-- 不做：**不新建任何 source**（audit 断言零枚、回滚零 source 删除）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「正文无校记但诗体在卷面零面、受赠人只题面、拾遗补阙面全是制度面」）：
--   * **无校记即无校记**：不造异文；三面逐字全同是快照现状，只断言不解释；对照 V089 三处校记
--     入面——同册两制；
--   * **转录面只登账不引**：vol200 锚+指针与卷头岑參四卷簇是快照事实，source-quantangshi-200
--     未立——不引卷面（诗体在卷面零面——引无可引）；
--   * **受赠人题面簇只登记不并读**：「杜拾遺」只在题名面；受赠人的史传面（杜甫两史传）不挪作
--     本诗背景——寄诗对象与诗不互证（V086 判例反向同型）；「左省」一面两诗（岑參寄诗/杜甫宿省诗）
--     只登记不并读；
--   * **两通鉴窗口只立该段纪年**：垂拱二投匭制/長壽一時语谚皆是武则天朝拾遗补阙制度面——与本诗
--     语境不相连（本诗不考系年——零铸造不变量）；窗口职掌面与诗为对照判决非史实因果；
--   * **「諫書」跨域消歧只登记不挪**：通鑑貞觀十七面/注面与本诗同串不同面，各恰一断言；
--   * **两史零面**：快照无两史岑參传记面即无面——不铸诗人史实背景行之外的面；注本岑面皆他诗
--     条目面（渼陂条/和前条）——只登不挪为本诗传记；V089 通考面已册零重开只对照；
--   * 「通鉴无名/净句全零」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第四十六例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014–V018/V020–V027/V032/V033/V035/V039/V042/V047–V049/V052/V053/V055–V089
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 89，不含 90
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-298-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-298','source-zizhi-tongjian-events',
--                                             'source-dushi-xiangzhu-03');  -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-298-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-298-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-298';                                  -- 8（2/2/2/2）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-298-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id LIKE 'source-dushi-xiangzhu-03';  -- 恰 1（V089 立——未增）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-298'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-298';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-298-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V090_rollback.sql（按 id 全枚举删除；**零 source 删除**——本迁移零新建；
--   ws-t300-298/tongjian-events/dushi-xiangzhu-03 系 V018/V015/V089 所立——绝不删；
--   work-t300-298 本体与其 text_line 8 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-298-scene' AS id, 'BACKGROUND' AS entity_type, '298-scene' AS slug, '眼前：无校记与三面逐字' AS title, '四层处境背景（阶段 D 第 71 首·五律八行 **2/2/2/2**——V021 春宿左省同形制谱系）；史实句均有逐字引证；系年第六十五次判决（两通鉴窗口只立该段纪年——垂拱二投匭制/長壽一時语谚——皆武则天朝拾遗补阙制度面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第二枚）**——复用三枚（ws-t300-298 V018 立/tongjian-events V015 立/dushi-xiangzhu-03 **V089 前一版所立——新建隔一版即复用**）；audit 断言零 source INSERT/回滚零 source 删除；**无校记账+三面逐字一致**（存储=选本页=json 四联逐字全同·本页 {{另|}} 恰零断言·对照 V089 三处校记入面两制）；**转录面**（vol200 锚+指针各恰一·净句八针 118 卷全零——诗体在卷面零面·source-quantangshi-200 未立 ledgered not quoted·卷头岑參四卷簇恰四只登账不引·notes 行 ↑ 回指整行域空首引·题名齐整）；**受赠人题面簇**（「杜拾遺」qts2/ws2/tj0/hist0——只题面非传记面·V089 封大夫判例同型；「左省」qts3/ws3/tj0/hist0——一面两诗只登记不并读）；**两通鉴窗口首入册**（垂拱二投匭制+長壽一時语谚——各恰一·域空首引·拾遗 tj×62 拆账职官面+成语面恰二只计不引）+**「諫書」跨域消歧**（通鑑/史部各恰一·同串不同面只登记不挪）；**两史零面+注本岑面只登**（jts/xts 十一文件全零断言·qss-03 兄弟皆好锚他诗条目面入引·V089 通考面已册零重开·受赠人杜甫史传面只登记不挪——JTS 面 V016 已册/XTS201 赞面域空只登不引·V018 署名 PENDING 零重开）；净句八针通鑑/史部/全唐詩全零；正文第二引第三十八例零重开；KNOWN 零如实记录第四十六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-298-city' AS id, 'BACKGROUND' AS entity_type, '298-city' AS slug, '这座城：转录面与受赠人题面' AS title, '四层处境背景（阶段 D 第 71 首·五律八行 **2/2/2/2**——V021 春宿左省同形制谱系）；史实句均有逐字引证；系年第六十五次判决（两通鉴窗口只立该段纪年——垂拱二投匭制/長壽一時语谚——皆武则天朝拾遗补阙制度面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第二枚）**——复用三枚（ws-t300-298 V018 立/tongjian-events V015 立/dushi-xiangzhu-03 **V089 前一版所立——新建隔一版即复用**）；audit 断言零 source INSERT/回滚零 source 删除；**无校记账+三面逐字一致**（存储=选本页=json 四联逐字全同·本页 {{另|}} 恰零断言·对照 V089 三处校记入面两制）；**转录面**（vol200 锚+指针各恰一·净句八针 118 卷全零——诗体在卷面零面·source-quantangshi-200 未立 ledgered not quoted·卷头岑參四卷簇恰四只登账不引·notes 行 ↑ 回指整行域空首引·题名齐整）；**受赠人题面簇**（「杜拾遺」qts2/ws2/tj0/hist0——只题面非传记面·V089 封大夫判例同型；「左省」qts3/ws3/tj0/hist0——一面两诗只登记不并读）；**两通鉴窗口首入册**（垂拱二投匭制+長壽一時语谚——各恰一·域空首引·拾遗 tj×62 拆账职官面+成语面恰二只计不引）+**「諫書」跨域消歧**（通鑑/史部各恰一·同串不同面只登记不挪）；**两史零面+注本岑面只登**（jts/xts 十一文件全零断言·qss-03 兄弟皆好锚他诗条目面入引·V089 通考面已册零重开·受赠人杜甫史传面只登记不挪——JTS 面 V016 已册/XTS201 赞面域空只登不引·V018 署名 PENDING 零重开）；净句八针通鑑/史部/全唐詩全零；正文第二引第三十八例零重开；KNOWN 零如实记录第四十六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-298-world' AS id, 'BACKGROUND' AS entity_type, '298-world' AS slug, '这个天下：拾遗补阙两通鉴窗口' AS title, '四层处境背景（阶段 D 第 71 首·五律八行 **2/2/2/2**——V021 春宿左省同形制谱系）；史实句均有逐字引证；系年第六十五次判决（两通鉴窗口只立该段纪年——垂拱二投匭制/長壽一時语谚——皆武则天朝拾遗补阙制度面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第二枚）**——复用三枚（ws-t300-298 V018 立/tongjian-events V015 立/dushi-xiangzhu-03 **V089 前一版所立——新建隔一版即复用**）；audit 断言零 source INSERT/回滚零 source 删除；**无校记账+三面逐字一致**（存储=选本页=json 四联逐字全同·本页 {{另|}} 恰零断言·对照 V089 三处校记入面两制）；**转录面**（vol200 锚+指针各恰一·净句八针 118 卷全零——诗体在卷面零面·source-quantangshi-200 未立 ledgered not quoted·卷头岑參四卷簇恰四只登账不引·notes 行 ↑ 回指整行域空首引·题名齐整）；**受赠人题面簇**（「杜拾遺」qts2/ws2/tj0/hist0——只题面非传记面·V089 封大夫判例同型；「左省」qts3/ws3/tj0/hist0——一面两诗只登记不并读）；**两通鉴窗口首入册**（垂拱二投匭制+長壽一時语谚——各恰一·域空首引·拾遗 tj×62 拆账职官面+成语面恰二只计不引）+**「諫書」跨域消歧**（通鑑/史部各恰一·同串不同面只登记不挪）；**两史零面+注本岑面只登**（jts/xts 十一文件全零断言·qss-03 兄弟皆好锚他诗条目面入引·V089 通考面已册零重开·受赠人杜甫史传面只登记不挪——JTS 面 V016 已册/XTS201 赞面域空只登不引·V018 署名 PENDING 零重开）；净句八针通鑑/史部/全唐詩全零；正文第二引第三十八例零重开；KNOWN 零如实记录第四十六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-298-person' AS id, 'BACKGROUND' AS entity_type, '298-person' AS slug, '这个人：两史零面与注本岑面' AS title, '四层处境背景（阶段 D 第 71 首·五律八行 **2/2/2/2**——V021 春宿左省同形制谱系）；史实句均有逐字引证；系年第六十五次判决（两通鉴窗口只立该段纪年——垂拱二投匭制/長壽一時语谚——皆武则天朝拾遗补阙制度面与本诗语境不相连——零铸造不变量——不主张本诗作于任何年）；**恰零枚新建 source（V083 同型第二枚）**——复用三枚（ws-t300-298 V018 立/tongjian-events V015 立/dushi-xiangzhu-03 **V089 前一版所立——新建隔一版即复用**）；audit 断言零 source INSERT/回滚零 source 删除；**无校记账+三面逐字一致**（存储=选本页=json 四联逐字全同·本页 {{另|}} 恰零断言·对照 V089 三处校记入面两制）；**转录面**（vol200 锚+指针各恰一·净句八针 118 卷全零——诗体在卷面零面·source-quantangshi-200 未立 ledgered not quoted·卷头岑參四卷簇恰四只登账不引·notes 行 ↑ 回指整行域空首引·题名齐整）；**受赠人题面簇**（「杜拾遺」qts2/ws2/tj0/hist0——只题面非传记面·V089 封大夫判例同型；「左省」qts3/ws3/tj0/hist0——一面两诗只登记不并读）；**两通鉴窗口首入册**（垂拱二投匭制+長壽一時语谚——各恰一·域空首引·拾遗 tj×62 拆账职官面+成语面恰二只计不引）+**「諫書」跨域消歧**（通鑑/史部各恰一·同串不同面只登记不挪）；**两史零面+注本岑面只登**（jts/xts 十一文件全零断言·qss-03 兄弟皆好锚他诗条目面入引·V089 通考面已册零重开·受赠人杜甫史传面只登记不挪——JTS 面 V016 已册/XTS201 赞面域空只登不引·V018 署名 PENDING 零重开）；净句八针通鑑/史部/全唐詩全零；正文第二引第三十八例零重开；KNOWN 零如实记录第四十六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-298-scene' AS id, 'bg-298-scene' AS subject_id, 'context' AS property_key, '无校记账+三面逐字一致入引：选本页 <poem> 四联面存原样（本页 {{另|}} 恰零断言）；存储面（V018 八行）=选本 json 四联=页面逐字全同断言（生成段）；净句八针通鑑/史部/全唐詩全零；正文第二引第三十八例零重开（V018 句读式不重开断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-298-city' AS id, 'bg-298-city' AS subject_id, 'context' AS property_key, '转录面入引：vol200 锚+转录指针 qts-wide 各恰一断言；净句八针 118 卷全零断言（诗体在卷面零面——source-quantangshi-200 未立·ledgered not quoted）；卷头岑參四卷簇恰四只登账不引；ws 页头 header 七行+notes 行 ↑ 回指 vol200（整行域空首引）+category 三行（五言律詩 76 页/千家詩 26 页闭域含本页——整理者动作不升格 V048）；**受赠人题面簇**「杜拾遺」qts2/ws2/tj0/hist0+「左省」qts3/ws3/tj0/hist0 断言——只题面非传记面·左省一面两诗只登记不并读' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-298-world' AS id, 'bg-298-world' AS subject_id, 'context' AS property_key, '**两通鉴窗口首入册**：W2 tj-203 垂拱二年投匭制「命正諫、補闕、拾遺一人掌之，先責識官，乃聽投表疏。」（全快照恰一·域空首引·窗口断言）+ W1 tj-205 長壽元年時语谚「補闕連車載，拾遺平斗量；欋推侍御史，碗脫校書郎。」（全快照恰一·域空首引·窗口断言）；「拾遺」tj×62 拆账（职官面+路不拾遺成语面恰二只计不引）；**「諫書」跨域消歧**通鑑/史部各恰一断言——同串不同面只登记不挪；净句八针通鑑/史部全零；系年第六十五次判决两窗口只立该段纪年（皆武则天朝制度面与本诗不相连）——零铸造不变量——对照判决非史实因果' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-298-person' AS id, 'bg-298-person' AS subject_id, 'context' AS property_key, '**两史零面+注本岑面只登**：快照「岑參」jts/xts 十一文件全零断言；qss-03「{{SK anchor|岑參兄弟皆好}}」他诗条目面入引（域空首引）；qss-04 白雪面只登不引；qss-05 附岑參詩面 V025 已册只对照；V089 通考传记面已册零重开；**受赠人面只登记不挪**（JTS 杜甫传面 V016 已册；XTS201杜甫赞面域空只登不引——寄诗对象史传面不挪作本诗背景）；V018 署名 PENDING 零重开；**恰零枚新建 source（V083 同型第二枚）**——复用 ws-t300-298/tongjian-events/dushi-xiangzhu-03（V089 前一版所立——新建隔一版即复用）——audit 零 INSERT/回滚零 source 删除；KNOWN 零如实记录第四十六例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-298-scene' AS subject_id, 'context' AS property_key, 'claim-bg-298-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-298-city' AS subject_id, 'context' AS property_key, 'claim-bg-298-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-298-world' AS subject_id, 'context' AS property_key, 'claim-bg-298-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-298-person' AS subject_id, 'context' AS property_key, 'claim-bg-298-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-298-scene' AS id, 'work-t300-298' AS work_id, 'SCENE' AS layer, '**无校记账+三面逐字一致（V088 同型）**：存储面（V018 八行，version_code=ws-raw）作「聯步趨丹陛，……自覺諫書稀。」；选本页 <poem> 四联面与存储**逐字全同**、选本 json 四联又与存储拆联全同（生成断言——V018「正文与页面逐字一致」之 KNOWN 在册零重开）；本页{{另|}} **恰零**断言——无校记即无校记，不造异文，只登记（对照 V089 三处校记入面——同册两制）。**只登记不裁决**。**正文第二引第三十八例**：V018 句读式一引在先零重开硬断言。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-298-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-298-city' AS id, 'work-t300-298' AS work_id, 'CITY' AS layer, '**转录面（V089 判例再一枚）**：此诗在《全唐詩》卷面**无正文**——vol200 只一枚锚「==[[寄左省杜拾遺]]==」+ 转录指针「{{:寄左省杜拾遺}}」（qts-wide 各恰一断言）；净句八针 118 卷**全零**断言——诗体在卷快照无面，转录指针面是卷面唯一面（**source-quantangshi-200 未立——ledgered not quoted**）。卷头面「| notes    =  ''''''岑參''''''」岑參四卷簇恰四只登账不引。ws 页 notes 行「↑ [[全唐詩/卷200#寄左省杜拾遺|全唐詩·卷200]]」↑ 回指即转录面所在卷（整行域空首引——回指对象不引）。**受赠人题面簇（V089「封大夫」判例同型）**：「杜拾遺」全快照qts=2（vol200 锚+指针）/ws=2（title 行+notes 行）/tj=0/hist=0——受赠人只题面、非传记面；「左省」qts=3（此诗锚+指针+杜甫《春宿左省》锚）/ws=3/tj=hist=0——**左省一面两诗**（岑參寄诗+杜甫宿省诗）只登记不并读。category 三行（五言律詩 76 页/千家詩 26 页闭域含本页）系整理者动作：非史料声明、不升格（V048）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-298-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-298-world' AS id, 'work-t300-298' AS work_id, 'WORLD' AS layer, '**两通鉴窗口首入册（拾遗补阙职官面）**：W2 tj-203 垂拱二年「命正諫、補闕、拾遺一人掌之，先責識官，乃聽投表疏。」——投匭制，补阙拾遗掌表疏的**职掌面**（全快照恰一·域空首引·窗口断言）；W1 tj-205 長壽元年「補闕連車載，拾遺平斗量；欋推侍御史，碗脫校書郎。」——時语谚，拾遗补阙授官之滥的面（全快照恰一·域空首引·窗口断言）。**「拾遺」tj×62 拆账**：职官面+「路不拾遺」成语面恰二——只计不引。**「諫書」跨域消歧（V088 判例同型）**：诗行「自覺諫書稀」与通鑑「諫書」（貞觀十七 孫處約諫書面）、史部「諫書」（qss04「昔人目元和賀雨詩為諫書」面）**同串不同面**——各恰一断言；只登记不挪。净句八针通鑑/史部全零。**系年第六十五次判决**：两窗口只立该段纪年（垂拱二=投匭制 / 長壽一=時语谚——皆武则天朝拾遗补阙制度面，与本诗语境不相连）——**零铸造不变量**——不主张本诗作于任何年；窗口职掌面与诗为对照判决非史实因果。' AS body_text, 'SENIOR' AS audience, 'claim-bg-298-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-298-person' AS id, 'work-t300-298' AS work_id, 'PERSON' AS layer, '**两史零面+注本岑面只登（V089 同账）**：岑參于旧史/新史文苑传皆零面——快照「岑參」jts/xts 十一文件**全零**断言；注本岑面三枚：qss-03「{{SK anchor|岑參兄弟皆好}}」（杜甫渼陂诸条下——**他诗条目面**·域空首引·入引）、qss-04「如岑參和雪後早朝詩用仙郎歌白雪亦然」（只登不引）、qss-05「{{SK anchor|和前}}{{SK notes|附岑參詩}}」（V025 已册只对照）；**V089 通考传记面已册零重开**（只对照不再引——audit 判例清单）。**受赠人面只登记不挪**：杜甫史传面（JTS「杜甫，字子美」域 V016 已册；XTS201「言詩則杜甫」「====杜甫贊====」域空只登不引）——寄诗对象的史传面不挪作本诗背景（不连读——V086「注面挂杜甫条目只登不挪」判例反向同型）。V018 署名 claim 挂 PENDING 零重开。**恰零枚新建 source（V083 同型第二枚）**——复用三枚：source-ws-t300-298（V018 立）/source-zizhi-tongjian-events（V015 立）/source-dushi-xiangzhu-03（**V089 前一版所立——新建隔一版即复用**）；audit 断言本文件零 source INSERT、回滚零 source 删除。**KNOWN 零如实记录第四十六例**（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-298-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文 ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-298-scene' AS claim_id, 'source-ws-t300-298' AS source_id, '选本页 <poem> 四联面存原样（**无校记账**——本页 {{另|}} 恰零断言/三面逐字一致断言在生成段/V018 句读式零重开不碰；此页源 V018 已立——复用零新建）' AS locator, '<poem>
聯步趨丹陛，分曹限紫微。
曉隨天仗入，暮惹御香歸。
白髮悲花落，青雲羨鳥飛。
聖朝無闕事，自覺諫書稀。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-298-city' AS claim_id, 'source-ws-t300-298' AS source_id, '页头 header 七行（title=寄左省杜拾遺=页名=选本題——题名齐整/author=岑參/notes 行 ↑ 回指 vol200 转录面——整行域空首引·回指对象不引）+category 三行（五言律詩 76 页/千家詩 26 页闭域含本页——整理者动作：非史料声明、不升格 V048；受赠人题面簇断言在生成段）' AS locator, '{{header
| title    = 寄左省杜拾遺
| section  = 
| author   = 岑參
| previous = 
| next     = 
| notes    = {{Textquality|75%}}↑ [[全唐詩/卷200#寄左省杜拾遺|全唐詩·卷200]]……[[Category:唐詩]]
[[Category:五言律詩]]
[[Category:千家詩]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-298-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '两通鉴窗口首入册：垂拱二年投匭制补阙拾遗掌表疏（tj-203·全快照恰一·域空首引·窗口断言）……長壽元年時语谚拾遗补阙之滥（tj-205·全快照恰一·域空首引·窗口断言）；拾遗拆账/諫書跨域消歧只登记不挪；净句八针通鑑/史部全零；零铸造不变量' AS locator, '命正諫、補闕、拾遺一人掌之，先責識官，乃聽投表疏。……補闕連車載，拾遺平斗量；欋推侍御史，碗脫校書郎。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-298-person' AS claim_id, 'source-dushi-xiangzhu-03' AS source_id, '杜詩詳註卷三「岑參兄弟皆好」锚（杜甫渼陂诸条下——**他诗条目面**·域空首引；通考传记面 V089 已册零重开只对照；两史零面断言在生成段；本源 V089 前一版所立——复用零新建）' AS locator, '{{SK anchor|岑參兄弟皆好}}' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（五律八行 2/2/2/2：scene→1-2 city→3-4 world→5-6 person→7-8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-298-scene' AS background_id, 'text-work-t300-298-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-298-scene' AS background_id, 'text-work-t300-298-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-298-city' AS background_id, 'text-work-t300-298-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-298-city' AS background_id, 'text-work-t300-298-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-298-world' AS background_id, 'text-work-t300-298-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-298-world' AS background_id, 'text-work-t300-298-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-298-person' AS background_id, 'text-work-t300-298-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-298-person' AS background_id, 'text-work-t300-298-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 90, 'Cen Shen''s "Sent to Du the Reminder-of-the-Left" (work-t300-298) background layers (stage-D poem 71; five-character regulated verse, eight lines, bgline mapping 2/2/2/2 — same lineage as V021). Dating verdict sixty-fifth: the two Tongjian windows establish only their own segments'' chronology (Chuígong 2nd year = the petition-box decree; Chángshòu 1st year = the contemporary jingle) — both武则天-era institutional faces, unconnected to the poem''s own context — zero minting, no claim about the poem''s date. NEW SOURCE, exactly ZERO: second zero-new-source migration of the V083 type — three sources reused: source-ws-t300-298 (established by V018), source-zizhi-tongjian-events (V015), source-dushi-xiangzhu-03 (established by V089 — a source established one version ago is reused one version later); audit asserts zero poetry_source INSERT / zero source deletions in rollback. NO-COLLATION FACE + three-face verbatim identity (V088 type): stored face (= selection-json four couplets) = anthology page <poem> face, verbatim (generation-asserted); zero {{另|}} markers on this page (asserted) — contrast V089''s three inline markers: two regimes side by side in the same ledger. TRANSCLUSION FACE (second instance of the V089 precedent): no body in the Quanshi volume face — vol200 carries only anchor plus {{:…}} pointer (each exactly once qts-wide); the 8 net-sentence needles are zero across all 118 volumes; source-quantangshi-200 NOT established (ledgered not quoted); the volume head marks the Censhen four-volume cluster (exactly four) ledgered only; the page''s notes line back-references vol200 (domain-empty first citation). ADDRESSEE TITLE-FACE CLUSTER (V089''s 封大夫 precedent): 杜拾遺 appears exactly 2× in qts (vol200 anchor+pointer) and 2× on this page, zero in Tongjian/histories — the addressee exists only as a title face, never a biographical face; 左省 3× in qts (this poem''s anchor+pointer + Du Fu''s 春宿左省 anchor) — one face two poems, ledgered never merged. WORLD, two Tongjian windows first cited: 垂拱 2nd year "命正諫、補闕、拾遺一人掌之，先責識官，乃聽投表疏。" (the petition-box regulation — duty face of the Reminder/Supply-Corrector offices; exactly once snapshot-wide, domain-empty first citation) + 長壽 1st year "補闕連車載，拾遺平斗量；欋推侍御史，碗脫校書郎。" (the contemporary jingle on bloated appointments; exactly once, domain-empty first citation); 拾遺 tj×62 disaggregated (office faces + 2 idiom faces 路不拾遺, counted not cited); 諫書 cross-domain disambiguation (Tongjian 貞觀17 face + commentary face, each exactly once — same string, different faces, ledgered never relocated). PERSON: zero face in the two histories (11 files asserted zero) + commentary faces ledgered only: qss-03 anchor 岑參兄弟皆好 (under Du Fu''s entries — other-poem entry face, domain-empty first citation, cited); qss-04 白雪 remark (ledgered not quoted); qss-05 附岑參詩 (already in V025); V089''s 通考 biographical face already cited — zero reopen, contrast only; the addressee Du Fu''s historical biographies (JTS face already in V016; XTS201 eulogy face domain-empty, ledgered not quoted) are NOT relocated as this poem''s background — no merging. KNOWN zero honestly recorded (forty-sixth instance); body use-ceiling thirty-eighth instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 90);
COMMIT;
