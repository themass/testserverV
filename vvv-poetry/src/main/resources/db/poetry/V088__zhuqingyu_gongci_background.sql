-- V088：朱慶餘《宮詞》(work-t300-198) 四层背景（阶段 D 第 69 首·三面题名分歧与跨诗人同题消歧）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014、V015、V016、V017、V018、V020–V027、V032、V033、V035、V039、
--       V042、V047、V048、V049、V052、V053、V055–V087 已执行
--       （work-t300-198 与其 text-work-t300-198-ws 四行（version_code=vol-raw——V018 立此诗正文
--       走卷页路：底本 全唐詩/卷514，锚点语系前诗《題僊游寺》四行连写转写面（快照零命中断言）；
--       存储四行=选本 json 两联=卷面四行=选本页四行逐字全同（生成断言——**三面逐字一致**）；
--       claim-t300-198-text 之 KNOWN 句读式「寂寂花時閉院門，……鸚鵡前頭不敢言。」在册零重开不碰；
--       source-quantangshi-514（V018 立——本迁移再复用零新建）是既有行；
--       **本迁移恰新建一枚 source：source-ws-t300-198**（《唐詩三百首》选本页源——
--       audit 断言本文件恰一枚 poetry_source INSERT、回滚恰删此一枚）；
--       person-tang-zhu-qingyu 挂 PENDING 署名（V018）；判例在册句（V018 句读式与锚点语、V073
--       他页 50% notes 串——只对照不重开）。
--
-- 数据源（可复现）：emit_v088.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/宮中詞.txt（恰名页存在——**页名与 json 題「宮詞」异面**；<poem> 带标点四行与卷面
--   逐字全同；页顶 {{Other uses|宮中詞 (張廷瓚)|other=張廷瓚詩}} 跨诗人同题消歧行（18 页闭域
--   含本页·全数同型断言）；notes 行「=」后无空格（无空格制 61 页只档扫）；category 两行
--   （7言絕句 42 页制只档扫）；{{唐朝作品}} 313 页只档扫不升格）；全唐詩快照卷514（===宮詞===
--   锚恰一；四行块与存储/json 逐字全同断言；前诗《題僊游寺》锚+四行连续段——**锚点选择分歧面**；
--   卷头「==朱慶餘==」小传面——**快照唯一传记面**·詩二卷）+卷515（第二卷 album header
--   author 字段面 vs 卷514 noauthor+notes 面——两卷两式只登账不引）+选本 json（第 198 首——
--   题面「宮詞」；「宮中詞」qts 零面断言）+V018 存储面重建三面逐字一致断言+fetch.log（卷514
--   7774/卷515 3518 chars 在册凭证只断言不入引）+通鑑 75 卷/史部 14 文件负证（净句四针+
--   「朱慶餘」「宮中詞」全零——**两史零面**核心断言；「宮中事」通鑑/史部各恰一——跨域消歧账）+
--   全唐詩负证（「宮中詞」零面；「===宮詞===」恰一；V018 锚语转写面零命中）+既有迁移引文域逐句
--   查重——在册零重开、复用源在册前提全部生成时断言。**本迁移零通鑑窗口**（无年标题断言——
--   系年第六十三次判决仍零铸造）。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（(claim,source) 主键每对恰一行）+
--   4 background_line（七绝四句 **1/1/1/1 每层一句**：scene→1 city→2 world→3 person→4，
--   绑 text-work-t300-198-ws 的 4 行）+ 恰新建 source 一枚（source-ws-t300-198）+
--   不碰 poetry_text_line。
-- 不做：**不新建除 ws-t300-198 外的任何 source**（audit 断言恰一枚、回滚恰删此一枚）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「三面逐字一致但题名三制，锚点选择有分歧，史部对诗人是卷头唯一面」）：
--   * **三面逐字一致只登记**：无校记即无校记——不造异文；选本页带标点四行与卷面逐字全同是快照
--     现状，只断言不解释；
--   * **三面题名分歧只登记不裁决**：宮詞/宮中詞谁正谁异，快照不裁（「宮中詞」qts 零面——卷面
--     系统只用「宮詞」锚，选本系统只用「宮詞」题，页名系统用「宮中詞」——三制并列）；
--   * **消歧模板只登记不升格**：{{Other uses}} 指向张廷瓚同名诗是维基文库整理者动作；
--     张廷瓚诗面不在快照（零面断言）——只登模板指向，不追清诗面；
--   * **锚点选择分歧只登记**：V018 以前诗四行连写作锚是其判定，本诗自有题锚「===宮詞===」只是
--     快照事实——两制并列，V018 判定只对照不重开；
--   * **「宮中事」跨域消歧只登记不挪**：通鑑/XTS 两「宮中事」与本诗同串不同面，各恰一断言，
--     不连读；
--   * **两史零面+卷头小传唯一面**：快照无两史传记面即无面——不铸诗人史实背景行之外的面；
--     卷头小传是底本自署面（域空首引），「受知於張籍」提携面只登不连（张籍关系与本诗不互证）；
--     詩二卷两卷连排两式卷头面（vol514 vs vol515）只登账不引——source-quantangshi-515 未立；
--   * 本诗不考系年：**零通鑑窗口**——不主张本诗作于任何年（零铸造不变量）；
--   * 页名消歧/Other uses 模板/category/导航模板系整理者动作：非史料声明、不升格，V048 判例；
--   * 「通鉴无名/净句全零」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第四十四例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014–V018/V020–V027/V032/V033/V035/V039/V042/V047–V049/V052/V053/V055–V087
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 87，不含 88
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-198-%';             -- 空
--   SELECT id FROM poetry_source WHERE id = 'source-ws-t300-198';       -- 空（本迁移新建）
--   SELECT id FROM poetry_source WHERE id = 'source-quantangshi-514';   -- 恰一行（既有）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-198-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-198-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-198';                                  -- 4（1/1/1/1）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-198-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id = 'source-ws-t300-198'; -- 1
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-198'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-198';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-198-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V088_rollback.sql（按 id 全枚举删除；source 恰删 source-ws-t300-198 一枚——
--   本迁移新建（恰一枚，审计断言）；quantangshi-514 系 V018 所立——绝不删；work-t300-198
--   本体与其 text_line 4 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. 新建选本页源一枚（source-ws-t300-198——此诗选本页第一次立源） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-ws-t300-198' AS id, '维基文库《唐詩三百首》页面：宮中詞（页名与选本題「宮詞」异面——三面题名分歧之一面）' AS title, NULL AS author, '维基文库《唐詩三百首》录入本' AS edition, 'https://zh.wikisource.org/wiki/宮中詞.txt' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v088.py 对 /tmp/src-dl 快照逐字定位。此诗 V018 立正文用的是《御定全唐詩》卷514（source-quantangshi-514，version_code vol-raw，锚点语系前诗《題僊游寺》四行连写转写面——快照零命中断言）——三面账：存储面（=选本 json）与卷面、选本页四行逐字全同（**三面逐字一致·无校记**）。页名「宮中詞」与选本題「宮詞」、卷锚「===宮詞===」三面题名分歧只登记不裁决。页顶 {{Other uses|宮中詞 (張廷瓚)|other=張廷瓚詩}} 跨诗人同题消歧行（18 页闭域含本页·全数同型断言·指向对象张廷瓚诗面快照零面断言）。notes 行「=」后无空格（61 页制只档扫）、category 两行、{{唐朝作品}}——整理者动作只登记。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-198-scene' AS id, 'BACKGROUND' AS entity_type, '198-scene' AS slug, '眼前：三面逐字一致' AS title, '四层处境背景（阶段 D 第 69 首·七绝四句 **1/1/1/1 每层一句**——V086/V087 同形制）；史实句均有逐字引证；系年第六十三次判决（不考本诗系年——**零通鑑窗口**·无年标题断言；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-198——V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；V082/V084/V085/V086/V087 同型第六枚·与 V083 零新建成两制）；**三面逐字一致（无校记实例）**（存储=json 两联=卷面=选本页——逐字断言·无校记断言·对照 V087 三面异文账）；**三面题名分歧第一枚**（json 題「宮詞」/页名+页头「宮中詞」——「宮中詞」qts 零面断言/卷锚「===宮詞===」qts 恰一）；**跨诗人同题消歧模板第一枚入引**（{{Other uses|宮中詞 (張廷瓚)|other=張廷瓚詩}}——18 页闭域含本页·全数跨诗人同题型断言·张廷瓚诗面零面断言）；**锚点选择分歧面**（V018 以前诗《題僊游寺》四行连写作锚——锚语转写面快照零命中断言·本诗自有题锚只登记）+**「宮中事」跨域消歧**（通鑑高力士養女面+XTS 韋執事面各恰一·同串不同面只登记不挪）；**两史零面+卷头小传唯一面**（快照唯一传记面域空首引·詩二卷两卷连排两式卷头面只登账不引·source-quantangshi-515 未立）；净句四针+「朱慶餘」「宮中詞」通鑑/史部恰零；正文第二引第三十六例零重开；KNOWN 零如实记录第四十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-198-city' AS id, 'BACKGROUND' AS entity_type, '198-city' AS slug, '这座城：三面题名与一枚消歧' AS title, '四层处境背景（阶段 D 第 69 首·七绝四句 **1/1/1/1 每层一句**——V086/V087 同形制）；史实句均有逐字引证；系年第六十三次判决（不考本诗系年——**零通鑑窗口**·无年标题断言；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-198——V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；V082/V084/V085/V086/V087 同型第六枚·与 V083 零新建成两制）；**三面逐字一致（无校记实例）**（存储=json 两联=卷面=选本页——逐字断言·无校记断言·对照 V087 三面异文账）；**三面题名分歧第一枚**（json 題「宮詞」/页名+页头「宮中詞」——「宮中詞」qts 零面断言/卷锚「===宮詞===」qts 恰一）；**跨诗人同题消歧模板第一枚入引**（{{Other uses|宮中詞 (張廷瓚)|other=張廷瓚詩}}——18 页闭域含本页·全数跨诗人同题型断言·张廷瓚诗面零面断言）；**锚点选择分歧面**（V018 以前诗《題僊游寺》四行连写作锚——锚语转写面快照零命中断言·本诗自有题锚只登记）+**「宮中事」跨域消歧**（通鑑高力士養女面+XTS 韋執事面各恰一·同串不同面只登记不挪）；**两史零面+卷头小传唯一面**（快照唯一传记面域空首引·詩二卷两卷连排两式卷头面只登账不引·source-quantangshi-515 未立）；净句四针+「朱慶餘」「宮中詞」通鑑/史部恰零；正文第二引第三十六例零重开；KNOWN 零如实记录第四十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-198-world' AS id, 'BACKGROUND' AS entity_type, '198-world' AS slug, '这个天下：锚点分歧与宮中事消歧' AS title, '四层处境背景（阶段 D 第 69 首·七绝四句 **1/1/1/1 每层一句**——V086/V087 同形制）；史实句均有逐字引证；系年第六十三次判决（不考本诗系年——**零通鑑窗口**·无年标题断言；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-198——V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；V082/V084/V085/V086/V087 同型第六枚·与 V083 零新建成两制）；**三面逐字一致（无校记实例）**（存储=json 两联=卷面=选本页——逐字断言·无校记断言·对照 V087 三面异文账）；**三面题名分歧第一枚**（json 題「宮詞」/页名+页头「宮中詞」——「宮中詞」qts 零面断言/卷锚「===宮詞===」qts 恰一）；**跨诗人同题消歧模板第一枚入引**（{{Other uses|宮中詞 (張廷瓚)|other=張廷瓚詩}}——18 页闭域含本页·全数跨诗人同题型断言·张廷瓚诗面零面断言）；**锚点选择分歧面**（V018 以前诗《題僊游寺》四行连写作锚——锚语转写面快照零命中断言·本诗自有题锚只登记）+**「宮中事」跨域消歧**（通鑑高力士養女面+XTS 韋執事面各恰一·同串不同面只登记不挪）；**两史零面+卷头小传唯一面**（快照唯一传记面域空首引·詩二卷两卷连排两式卷头面只登账不引·source-quantangshi-515 未立）；净句四针+「朱慶餘」「宮中詞」通鑑/史部恰零；正文第二引第三十六例零重开；KNOWN 零如实记录第四十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-198-person' AS id, 'BACKGROUND' AS entity_type, '198-person' AS slug, '这个人：两史零面与卷头小传' AS title, '四层处境背景（阶段 D 第 69 首·七绝四句 **1/1/1/1 每层一句**——V086/V087 同形制）；史实句均有逐字引证；系年第六十三次判决（不考本诗系年——**零通鑑窗口**·无年标题断言；零铸造不变量）；**恰新建 source 一枚**（source-ws-t300-198——V018 走 vol-raw 选本页此前无源；audit 断言 INSERT 恰一枚/回滚恰删一枚；V082/V084/V085/V086/V087 同型第六枚·与 V083 零新建成两制）；**三面逐字一致（无校记实例）**（存储=json 两联=卷面=选本页——逐字断言·无校记断言·对照 V087 三面异文账）；**三面题名分歧第一枚**（json 題「宮詞」/页名+页头「宮中詞」——「宮中詞」qts 零面断言/卷锚「===宮詞===」qts 恰一）；**跨诗人同题消歧模板第一枚入引**（{{Other uses|宮中詞 (張廷瓚)|other=張廷瓚詩}}——18 页闭域含本页·全数跨诗人同题型断言·张廷瓚诗面零面断言）；**锚点选择分歧面**（V018 以前诗《題僊游寺》四行连写作锚——锚语转写面快照零命中断言·本诗自有题锚只登记）+**「宮中事」跨域消歧**（通鑑高力士養女面+XTS 韋執事面各恰一·同串不同面只登记不挪）；**两史零面+卷头小传唯一面**（快照唯一传记面域空首引·詩二卷两卷连排两式卷头面只登账不引·source-quantangshi-515 未立）；净句四针+「朱慶餘」「宮中詞」通鑑/史部恰零；正文第二引第三十六例零重开；KNOWN 零如实记录第四十四例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-198-scene' AS id, 'bg-198-scene' AS subject_id, 'context' AS property_key, '三面逐字一致入引：选本页 <poem> 带标点四行、卷514 ===宮詞=== 块四行、存储面（=选本 json 两联）三面逐字全同断言（生成段）；无校记断言（卷面上下文+ws 页零 {{另|}}）；净句四针通鑑/史部恰零；正文第二引第三十六例零重开' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-198-city' AS id, 'bg-198-city' AS subject_id, 'context' AS property_key, '三面题名分歧第一枚入引：json 題「宮詞」/页名+页头 title「宮中詞」（「宮中詞」qts 零面断言）/卷锚「===宮詞===」（qts 恰一断言）；**跨诗人同题消歧模板** {{Other uses|宮中詞 (張廷瓚)|other=張廷瓚詩}} 入引（18 页闭域含本页+全数跨诗人同题型断言——指向对象张廷瓚诗面快照零面断言）；notes 无空格行域空首引；{{唐朝作品}} 313 页只档扫不升格 V048；**恰新建 source 一枚 source-ws-t300-198**（V018 走 vol-raw 选本页无源——audit 恰一枚/回滚恰删一枚——V082/V084/V085/V086/V087 同型第六枚·与 V083 两制）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-198-world' AS id, 'bg-198-world' AS subject_id, 'context' AS property_key, '**锚点选择分歧面**入引：卷514 前诗《題僊游寺》锚+四行+本诗「===宮詞===」锚+四行连续段（V018 以前诗四行连写作锚语——锚语转写面快照零命中断言——V018 锚点语转写账再一枚）；**「宮中事」跨域消歧**：通鑑高力士養女面+XTS 韋執事面各恰一断言——同串不同面只登记不挪；净句通鑑/史部恰零；**零通鑑窗口**（无年标题断言·系年第六十三次零铸造）；对照判决非史实因果' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-198-person' AS id, 'bg-198-person' AS subject_id, 'context' AS property_key, '**两史零面+卷头小传唯一面**：快照「朱慶餘」全史部+通鑑零面断言——传记面只在底本卷头；vol514 卷头小传面入引（名可久/越州人/受知於張籍/登寶歷進士第/詩二卷——域空首引）；诗二卷两卷连排两式卷头面（vol514 noauthor+notes 面 vs vol515 author 字段面）只登账不引（source-quantangshi-515 未立——ledgered not quoted）；V018 署名 claim 挂 PENDING 零重开；KNOWN 零如实记录第四十四例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-198-scene' AS subject_id, 'context' AS property_key, 'claim-bg-198-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-198-city' AS subject_id, 'context' AS property_key, 'claim-bg-198-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-198-world' AS subject_id, 'context' AS property_key, 'claim-bg-198-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-198-person' AS subject_id, 'context' AS property_key, 'claim-bg-198-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-198-scene' AS id, 'work-t300-198' AS work_id, 'SCENE' AS layer, '**三面逐字一致（无校记实例）**：存储面（V018 四行，=选本 json 两联）作「寂寂花時閉院門，……鸚鵡前頭不敢言。」；卷面（vol514「===宮詞===」块两行式四句）与存储**逐字全同**（生成断言——V018「正文与卷页逐字一致」之 KNOWN 在册零重开）；选本页 <poem> 带标点四行又与卷面**逐字全同**——三面齐整，无校记（卷面四行上下文无 {{另|}}、选本页零校记——断言）。对照V087 三面异文账（何/河两式+页名承载异文）：此诗「校记账」记**无校记**——无校记即无校记，不造异文，只登记。**正文第二引第三十六例**：V018 句读式一引在先零重开硬断言。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-198-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-198-city' AS id, 'work-t300-198' AS work_id, 'CITY' AS layer, '**三面题名分歧第一枚**：选本 json 题「**宮詞**」/选本页页名+页头 title「**宮中詞**」（页名宮中詞.txt——「宮中詞」全 qts **零面**断言，只此页有面）/卷锚「**===宮詞===**」（qts 恰一）——同诗题名三制并列，只登记不裁决。**跨诗人同题消歧模板第一枚入引**：页顶「{{Other uses|宮中詞 (張廷瓚)|other=張廷瓚詩}}」指向张廷瓚同名诗——{{Other uses}} 全 ws 320 页**恰 18 页闭域**含本页（18 页**全数**跨诗人同题消歧型——断言）；张廷瓚之「宮中詞」在快照全无面（零面断言——只登模板指向，不追清诗面）。消歧模板系整理者动作，只登记不升格 V048。notes 行「=」后紧跟「{{」无空格行（无空格制全册 61 页只档扫）域空首引。{{唐朝作品}} 313 页只档扫不升格V048。**恰新建 source 一枚**：source-ws-t300-198——此诗 V018 立正文走卷页路（vol-raw 底本卷514），选本页此前从无源行，本迁移第一次立之（V082/V084/V085/V086/V087 同型**第六枚**——与 V083 零新建成两制）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-198-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-198-world' AS id, 'work-t300-198' AS work_id, 'WORLD' AS layer, '**锚点选择分歧面**：V018 立此诗正文用的是**前诗**《題僊游寺》四行连写作锚（locator 锚语「===石抱龍堂蘚石乾山遮白日寺門寒長松瀑布饒奇狀曾有僊人駐鶴看===」系**转写面**——快照零命中断言——V018 锚点语转写账再一枚），而本诗在卷内自有题锚「===宮詞===」（qts 恰一）——锚点选择分歧只登记，V018 判定只对照不重开。**「宮中事」跨域消歧**：诗行「含情欲說宮中事」与通鑑「宮中事」（tj-226 高力士養女「頗能言宮中事」面）与 XTS「宮中事」（卷168 韋執事「宮中事鹹與參訂」面）**同串不同面**——各恰一断言；只登记不挪：本诗宮中事=宫人語及宮中事，非彼两面。净句四针通鑑/史部恰零；本迁移**零通鑑窗口**——无年标题断言（系年第六十三次判决零铸造不变量）；对照判决非史实因果。' AS body_text, 'SENIOR' AS audience, 'claim-bg-198-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-198-person' AS id, 'work-t300-198' AS work_id, 'PERSON' AS layer, '**两史零面+卷头小传唯一面**：朱慶餘于旧史/新史文苑传皆零面——快照「朱慶餘」全史部+通鑑**零面**断言；传记面只在底本卷头：vol514 卷头「[[Author:朱慶餘|朱慶餘]]，名可久，以字行，越州人。受知於[[Author:張籍|張籍]]，登寶歷進士第。**詩二卷。**」（域空首引——快照**唯一****传记面）。**诗二卷两卷连排面**：vol515 为其第二卷（album header「|author =朱慶餘」**author 字段面** vs vol514「|noauthor =」+「|notes=朱慶餘」**notes 字段面**——同一诗人两卷卷头两式——只登账不引——source-quantangshi-515 未立，ledgered not quoted）。提携面（受知於張籍）只登不连（张籍关系与本诗不互证）。V018 署名 claim 挂 PENDING 零重开（锚点不含作者名——归属依卷编排体例更弱一档，V018 判定只对照）。KNOWN 零如实记录第四十四例（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-198-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文 ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-198-scene' AS claim_id, 'source-ws-t300-198' AS source_id, '选本页 <poem> 带标点四行存原样（三面逐字一致账之一面——与卷面/存储面逐字全同断言在生成段；无校记断言；此页 V088 第一次立源——恰新建一枚）' AS locator, '寂寂花時閉院門，
美人相並立瓊軒。
含情欲說宮中事，
鸚鵡前頭不敢言。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-198-scene' AS claim_id, 'source-quantangshi-514' AS source_id, '卷514 ===宮詞=== 块四行存原样（**卷锚面** qts 恰一——与存储/json 逐字全同断言·V018 KNOWN 零重开；四行上下文无校记断言）' AS locator, '寂寂花時閉院門，美人相並立瓊軒。
含情欲說宮中事，鸚鵡前頭不敢言。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-198-city' AS claim_id, 'source-ws-t300-198' AS source_id, '页顶**跨诗人同题消歧** Other uses 行（18 页闭域含本页·全数同型断言·张廷瓚诗面零面断言）+header 六行（title=宮中詞——与 json 題「宮詞」分歧面·notes 无空格行域空首引·author=朱慶餘）+category 两行（整理者动作只登记不升格 V048）' AS locator, '{{Other uses|宮中詞 (張廷瓚)|other=張廷瓚詩}}
{{header
| title    = 宮中詞
| section  =
| author   = 朱慶餘
| previous = 
| next     =
| notes    ={{Textquality|50%}}{{唐詩三百首}}……[[Category:唐詩]]
[[Category:七言絕句]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-198-world' AS claim_id, 'source-quantangshi-514' AS source_id, '前诗《題僊游寺》锚+四行+本诗「===宮詞===」锚+四行连续段（**锚点选择分歧面**——V018 锚语系前诗四行连写转写面·快照零命中断言；本诗自有题锚只登记）' AS locator, '===題僊游寺===
<poem>
石抱龍堂蘚石乾，山遮白日寺門寒。
長松瀑布饒奇狀，曾有僊人駐鶴看。
</poem>
===宮詞===
<poem>
寂寂花時閉院門，美人相並立瓊軒。
含情欲說宮中事，鸚鵡前頭不敢言。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-198-person' AS claim_id, 'source-quantangshi-514' AS source_id, '卷514 卷头小传面（**快照唯一传记面**——域空首引；两史零面断言在生成段；提携面只登不连；詩二卷两卷连排两式卷头面只登账不引——source-quantangshi-515 未立）' AS locator, '==朱慶餘==
[[Author:朱慶餘|朱慶餘]]，名可久，以字行，越州人。受知於[[Author:張籍|張籍]]，登寶歷進士第。詩二卷。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七绝四句 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-198-scene' AS background_id, 'text-work-t300-198-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-198-city' AS background_id, 'text-work-t300-198-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-198-world' AS background_id, 'text-work-t300-198-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-198-person' AS background_id, 'text-work-t300-198-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 88, 'Zhu Qingyu''s "Palace Song" (work-t300-198) background layers (stage-D poem 69; seven-character quatrain, four lines, 1/1/1/1 one line per layer — same shape as V086/V087). Dating verdict sixty-third: this migration has ZERO Tongjian windows — no year-head assertion at all (zero minting). NEW SOURCE, exactly one: source-ws-t300-198 (V018 established the text through volume vol514, vol-raw; the anthology page never had a source row) — sixth of its kind with V082/V084/V085/V086/V087. THREE-FACE VERBATIM IDENTITY (no-collation instance): the stored face (= selection-json), the volume face (vol514 ===宮詞=== block) and the anthology page face (punctuated four lines) are verbatim identical (generation-asserted); no {{另|}} collation marker anywhere on the four lines — recorded as "no variant", never invented. THREE-WAY TITLE DIVERGENCE, first of its kind: selection-json title 宮詞 vs page name + header title 宮中詞 (the string 宮中詞 is ZERO across all qts — asserted) vs volume anchor ===宮詞=== (exactly one in qts). CROSS-POET SAME-TITLE DISAMBIGUATION TEMPLATE, first cited: page-top {{Other uses|宮中詞 (張廷瓚)|other=張廷瓚詩}} pointing at Zhang Tingzhang''s same-title poem — the {{Other uses}} template closes at exactly 18 pages including this one, ALL 18 cross-poet same-title type (asserted); the pointee Zhang Tingzhang''s same-title poem has no face anywhere in the snapshot (zero asserted — ledger the pointer only, never chase the pointee''s face). ANCHOR-CHOICE DIVERGENCE FACE: V018 established this poem''s text route using the PREVIOUS poem''s (題僊游寺) four lines concatenated as the anchor (the locator anchor wording is a transcription face with zero snapshot hits — asserted — another instance of the V018 anchor-wording transcription ledger), while the poem itself carries its own title anchor ===宮詞=== in the volume — ledgered, V018''s judgment only referenced. CROSS-DOMAIN DISAMBIGUATION of 宮中事: the poem line shares the string with Tongjian (Gao Lishi''s adopted-daughter face, tj-226) and XTS (Wei Zhishi face, vol168), each exactly once — same string, different faces, ledgered never relocated. PERSON: zero face in the two histories + the volume-head mini-biography as the ONLY face (asserted zero in hist/Tongjian); the biography face lives only in the base text''s volume head: vol514 volume-head "名可久，以字行，越州人。受知於張籍，登寶歷進士第。詩二卷。" (domain-empty first citation); the "two volumes" face (vol514 noauthor+notes field style vs vol515 author field style) is ledgered not quoted (source-quantangshi-515 not yet established). KNOWN zero honestly recorded (forty-fourth instance); body use-ceiling thirty-sixth instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 88);
COMMIT;
