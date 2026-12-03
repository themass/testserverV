-- V080：杜甫《月夜憶舍弟》(work-t300-211) 四层背景（阶段 D 第 61 首·卷页定読与零标记裸差）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014、V015、V016、V018、V020、V021、V026、V027、V033、V035、V039、V042、
--       V048、V049、V053、V055–V079 已执行
--       （work-t300-211 与其 text-work-t300-211-ws（version_code=vol-fold——V018 立此诗正文
--       走的是**卷页路**：底本 全唐詩/卷225，锚 ==月夜憶舍弟==，八行净文=卷页面折鄕→鄉——
--       **存储面即定読面·卷页定読第一枚**：选本读法 邊秋/不達 从未入库）与其源
--       source-quantangshi-225（V018 立、V021 复用——本迁移第三次复用零新建）；
--       source-zizhi-tongjian-events（V014/V015 立）、source-jiutangshu-dufu /
--       source-xintangshu-wenyi（V016 立）是既有行；person-tang-du-fu 挂 PENDING 署名；
--       **本迁移恰新建一枚 source：source-ws-t300-211**——《唐詩三百首》选本页源，此诗第一次
--       有选本页源（异文所在面+评级类目面；audit 断言本文件恰一枚 poetry_source INSERT、
--       回滚恰删此一枚）；判例在册句（V018 句读式「戍鼓斷人行，……況乃未休兵。」、V018 锚点
--       登记语「锚点「==月夜憶舍弟==」（不含作者名）」、V020 月夜诸句、V027 登岳阳楼诸句、
--       V016/V019 杜甫传诸句、V026 九節度（乾元元年段）、V073 Textquality|50% 整行——
--       只对照不重开）。
--
-- 数据源（可复现）：emit_v080.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（exit 0：V018 依赖面不断链，
--   211 vol 锚+fold 逐字符复现）：
--   ws-poems/月夜憶舍弟.txt（poem 四物理行存原样——邊秋/不達+行4行尾随行空格照登；全页零
--   {{另}}/{{*}} 机器断言；notes 独立整值五〇 17 页闭域含本页；{{唐詩三百首}} 独立行挂法
--   62 页闭域含本页；类目四元组全库恰一页——简体唐诗 34/懷鄉詩 3/杜甫 7 闭域含本页）、
--   全唐詩快照卷225（poem 两物理行秋邊/不避/鄕=存储面——双向拼合断言；锚原面恰一；鄕恰七/
--   鄉恰零；含题卷恰一=225；未休兵恰两卷 225/697——697《鑷白》只计数不入引）、
--   V018 存储面重建比对（vol-fold 八行 vs 卷页拼合折鄕→鄉 双向断言+选本面对账差恰两处断言）、
--   fetch.log（卷225 在册行「全唐詩/卷225 -> vol225.txt 12889 chars」——底本在册凭证只断言
--   不入引）、通鑑卷221（乾元二年段大风+九節度溃两段逐字入引+窗口断言；人相食挂上元元年
--   负触断言）+通鑑 75 卷负证（未休兵/戍鼓/雁聲/故鄉明/問死生/舍弟全零；息兵恰12/休兵恰7/
--   九節度恰3/大風忽起恰一/吹沙拔木恰一/天地晝晦恰一）+全唐詩负证（秋邊一雁聲/寄書長不避/
--   戍鼓斷人行各恰一在225；邊秋一雁聲/寄書長不達全零）+史部负证（關畿/同谷/採稆/兒女餓殍
--   恰一在 jts-190下；關輔饑/客秦州/世號「詩史」/甫又善陳時事 恰一在 xts-201、橡栗传内恰一
--   +详注《北征》面两处（只计数不入引））+
--   既有迁移引文域逐句查重——在册零重开、新源未立/复用源在册前提全部生成时断言。
--
-- 做：4 BACKGROUND content/claim/background + 7 组逐字引用（(claim,source) 主键每对恰一行）+
--   4 background_line（八句五律 **2/2/2/2 顺次**：scene→1,2 city→3,4 world→5,6 person→7,8，
--   绑 text-work-t300-211-ws 的 8 行）+ 恰新建 source 一枚（source-ws-t300-211）+
--   不碰 poetry_text_line。
-- 不做：**不新建除 ws-t300-211 外的任何 source**（audit 断言恰一枚、回滚恰删此一枚）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「两个页面都在，谁也不是谁的抄本」）：
--   * 邊秋/秋邊、不達/不避 两面裸差：**只登记不裁决**（异文只登记不裁决总判例）；选本页零标记
--     意味着这两字不是编者登记的异读——不排除编者另有所据本；V018 取御定面存储是其存储事实的
--     登记，非本迁移裁定御定优于选本；
--   * 本诗不考系年：乾元二年窗口只立通鉴该段的纪年，**不主张本诗作于该年**（无编年注可采）；
--     「人相食」挂上元元年标题——本迁移不引不触；
--   * 大风溃兵与诗为对照判决非史实因果——通鑑不因此诗存此段，诗不因通鑑作此句；
--   * 两唐书行迹措辞互异（同谷/採稆 vs 秦州/橡栗）只登不裁；传文次序非纪年——零铸造；
--   * 「兒女餓殍」与「有弟皆分散」同乱离对照——**不主张此诗即传所指**；
--   * 「世號「詩史」」是史臣对杜甫全集的定语——不挪用为本诗证明；
--   * 卷225 锚原面入引不重开 V018 锚点登记语（V018 的归属账 LIKELY 在册）；
--   * 页尾类目/挂法/评级系整理者动作：非史料声明、不升格，V048 判例；
--   * 「通鉴无名」严格限于本地 75 卷快照——不排除全鉴另有名字（无快照即不能说）；
--   * KNOWN 零如实记录（第卅六例——V018 text claim 的 KNOWN 在册零重开不碰，audit 反向
--     断言本迁移 SQL 无 KNOWN 字面量）；
--   * V011/V014/V015/V016/V018/V020/V021/V026/V027/V033/V035/V039/V042/V048/V049/V053/
--     V055–V079 已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 79，不含 80
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-211-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-225',
--     'source-ws-t300-211','source-zizhi-tongjian-events','source-jiutangshu-dufu',
--     'source-xintangshu-wenyi');                                       -- 恰四行（ws-t300-211 本迁移新建前不存在）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-211-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-211-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-211';                                  -- 8（2/2/2/2）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-211-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id='source-ws-t300-211';   -- 恰 1（本迁移所立）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-211'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-211';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-211-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V080_rollback.sql（按 id 全枚举删除；**source 只删一行**——
--   source-ws-t300-211 是本迁移新建的选本页源（恰一枚，审计断言）按 id 删除；
--   source-quantangshi-225 是 V018 所立、V021 复用的卷页源（本迁移复用），绝不删；
--   work-t300-211 本体与其 text_line 8 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. 新建选本页源一枚（source-ws-t300-211——此诗选本页第一次立源） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-ws-t300-211' AS id, '维基文库《唐詩三百首》页面：月夜憶舍弟' AS title, NULL AS author, '维基文库《唐詩三百首》录入本' AS edition, 'https://zh.wikisource.org/wiki/月夜憶舍弟' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v080.py 对 /tmp/src-dl 快照逐字定位。此诗 V018 立正文用的是《御定全唐詩》卷225 卷页（source-quantangshi-225，version_code vol-fold）——选本页与卷页是独立见证面：选本页作「邊秋一雁聲」「寄書長不達」，卷页作「秋邊一雁聲」「寄書長不避」，另有 鄕/鄉 折叠；选本页全页零 {{另}}/{{*}} 标记（裸差非编者异读装置，只登记不裁决）。本迁移引选本页非新源不能承载（audit 断言恰一枚 source INSERT、回滚恰删此一枚）。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-211-scene' AS id, 'BACKGROUND' AS entity_type, '211-scene' AS slug, '眼前：两个页面，八句中差两处' AS title, '四层处境背景（阶段 D 第 61 首·八句五律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十五次判决（不考本诗系年——通鉴只立乾元二年天下，年标题窗口机器断言，零铸造）；存储面即定読面·卷页定読第一枚（V018 vol-fold 八行=卷页面折鄕→鄉——选本读法 邊秋/不達 从未入库，生成时双向断言）；异文跨面见证对第三枚·零标记枚首见（选本页全页零 {{另}}/{{*}}——裸差只登记不裁决）；此诗选本页第一次立源——恰新建 source-ws-t300-211 一枚（audit 正反断言）+225 卷源第三次复用；notes 五〇独立成行 17 页闭域/独立行挂法 62 页/类目四元组全库恰一页（V048 不升格）；同字两界第二十五形态（未休兵通鉴全零、息兵 12/休兵 7）；乾元二年九节度溃相州大风段逐字入引（人相食句挂上元元年——不引不触）；两唐书杜甫传未引句首入册（關畿同谷/關輔秦州措辞互异只登不裁；「世號詩史」登记出处不证诗）；正文第二引第二十八例零重开；KNOWN 零如实记录第卅六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-211-city' AS id, 'BACKGROUND' AS entity_type, '211-city' AS slug, '这座城：选本页五〇自报与唯一类目面' AS title, '四层处境背景（阶段 D 第 61 首·八句五律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十五次判决（不考本诗系年——通鉴只立乾元二年天下，年标题窗口机器断言，零铸造）；存储面即定読面·卷页定読第一枚（V018 vol-fold 八行=卷页面折鄕→鄉——选本读法 邊秋/不達 从未入库，生成时双向断言）；异文跨面见证对第三枚·零标记枚首见（选本页全页零 {{另}}/{{*}}——裸差只登记不裁决）；此诗选本页第一次立源——恰新建 source-ws-t300-211 一枚（audit 正反断言）+225 卷源第三次复用；notes 五〇独立成行 17 页闭域/独立行挂法 62 页/类目四元组全库恰一页（V048 不升格）；同字两界第二十五形态（未休兵通鉴全零、息兵 12/休兵 7）；乾元二年九节度溃相州大风段逐字入引（人相食句挂上元元年——不引不触）；两唐书杜甫传未引句首入册（關畿同谷/關輔秦州措辞互异只登不裁；「世號詩史」登记出处不证诗）；正文第二引第二十八例零重开；KNOWN 零如实记录第卅六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-211-world' AS id, 'BACKGROUND' AS entity_type, '211-world' AS slug, '这个天下：九节度溃于相州，风沙昼晦' AS title, '四层处境背景（阶段 D 第 61 首·八句五律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十五次判决（不考本诗系年——通鉴只立乾元二年天下，年标题窗口机器断言，零铸造）；存储面即定読面·卷页定読第一枚（V018 vol-fold 八行=卷页面折鄕→鄉——选本读法 邊秋/不達 从未入库，生成时双向断言）；异文跨面见证对第三枚·零标记枚首见（选本页全页零 {{另}}/{{*}}——裸差只登记不裁决）；此诗选本页第一次立源——恰新建 source-ws-t300-211 一枚（audit 正反断言）+225 卷源第三次复用；notes 五〇独立成行 17 页闭域/独立行挂法 62 页/类目四元组全库恰一页（V048 不升格）；同字两界第二十五形态（未休兵通鉴全零、息兵 12/休兵 7）；乾元二年九节度溃相州大风段逐字入引（人相食句挂上元元年——不引不触）；两唐书杜甫传未引句首入册（關畿同谷/關輔秦州措辞互异只登不裁；「世號詩史」登记出处不证诗）；正文第二引第二十八例零重开；KNOWN 零如实记录第卅六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-211-person' AS id, 'BACKGROUND' AS entity_type, '211-person' AS slug, '这个人：关畿乱离，寓居同谷，负薪采稆' AS title, '四层处境背景（阶段 D 第 61 首·八句五律 2/2/2/2 顺次）；史实句均有逐字引证；系年第五十五次判决（不考本诗系年——通鉴只立乾元二年天下，年标题窗口机器断言，零铸造）；存储面即定読面·卷页定読第一枚（V018 vol-fold 八行=卷页面折鄕→鄉——选本读法 邊秋/不達 从未入库，生成时双向断言）；异文跨面见证对第三枚·零标记枚首见（选本页全页零 {{另}}/{{*}}——裸差只登记不裁决）；此诗选本页第一次立源——恰新建 source-ws-t300-211 一枚（audit 正反断言）+225 卷源第三次复用；notes 五〇独立成行 17 页闭域/独立行挂法 62 页/类目四元组全库恰一页（V048 不升格）；同字两界第二十五形态（未休兵通鉴全零、息兵 12/休兵 7）；乾元二年九节度溃相州大风段逐字入引（人相食句挂上元元年——不引不触）；两唐书杜甫传未引句首入册（關畿同谷/關輔秦州措辞互异只登不裁；「世號詩史」登记出处不证诗）；正文第二引第二十八例零重开；KNOWN 零如实记录第卅六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-211-scene' AS id, 'bg-211-scene' AS subject_id, 'context' AS property_key, '诗的两面逐字入引：选本页 poem 四物理行（邊秋/不達+鄉+行4行尾随行空格照登）与卷页 poem 两物理行（秋邊/不避+鄕）；**存储面即定読面·卷页定読第一枚**——V018 vol-fold 八行=卷页面折鄕→鄉（生成时拼合双向断言）、选本面与存储面差恰两处（選本读法从未入库）；**选本页零 {{另}}/{{*}} 标记**机器断言——异文跨面见证对第三枚·零标记枚首见，只登记不裁决；正文第二引第二十八例（V018 句读式一引在先零重开硬断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-211-city' AS id, 'bg-211-city' AS subject_id, 'context' AS property_key, '**此诗选本页第一次立源**：恰新建 source-ws-t300-211 一枚（audit 正反断言+回滚恰删此一枚）；notes 整值「{{Textquality|50%}}」独立成行无底本回指（17 页闭域含本页）；{{唐詩三百首}} 独立行挂法 62 页闭域含本页、与随尾挂法 160 页闭域成 320 页新基线挂法账；类目四行四元组全库恰一页（简体 Category:唐诗 34/懷鄉詩 3/杜甫 7 闭域含本页——整理者动作不升格 V048）；卷页锚原面「==[[月夜憶舍弟]]==」恰一入引——V018 锚点登记语在册零重开；source-quantangshi-225 第三次复用零新建' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-211-world' AS id, 'bg-211-world' AS subject_id, 'context' AS property_key, '「況乃未休兵」的通鉴账：未休兵 75 卷全零/息兵 12/休兵 7（同字两界第二十五形态——闭域机器断言入引）；乾元二年（己亥七五九）段安陽河大風「大風忽起，吹沙拔木，天地晝晦，咫尺不相辨…委積於路」+「九節度之潰於相州也…飲藥而死」两段逐字入引（吹沙拔木/天地晝晦全快照各恰一、九節度恰三处 221×2/235×1；两段年标题窗口机器断言；「人相食」挂上元元年标题不引不触——负触边界断言）；诗语全零；对照判决非史实因果' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-211-person' AS id, 'bg-211-person' AS subject_id, 'context' AS property_key, '两唐书未引句首入册：旧唐書「時關畿亂離…兒女餓殍者數人。」（關畿/同谷/採稆/兒女餓殍各史部快照恰一）+新唐書「關輔饑…負薪采橡栗自給。」（關輔饑/客秦州各恰一、橡栗传内恰一——详注《北征》面两处只计数不入引）+新唐書「甫又善陳時事…世號「詩史」。」（恰一）——各域零机器断言；两史措辞互异只登不裁、传次序非纪年不铸年代；诗面与传面同乱离对照非主张；V018 作者判定在册零重开；KNOWN 零如实记录第卅六例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-211-scene' AS subject_id, 'context' AS property_key, 'claim-bg-211-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-211-city' AS subject_id, 'context' AS property_key, 'claim-bg-211-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-211-world' AS subject_id, 'context' AS property_key, 'claim-bg-211-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-211-person' AS subject_id, 'context' AS property_key, 'claim-bg-211-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-211-scene' AS id, 'work-t300-211' AS work_id, 'SCENE' AS layer, '**诗存了两个页面，八个字不同两处**：《唐詩三百首》选本页作「戍鼓斷人行，**邊秋**一雁聲。……寄書長**不達**」，御定《全唐詩》卷225 作「**秋邊**一雁聲」「寄書長**不避**」——词序倒置加用字之差，另有一处 鄕/鄉 字形折叠。**存储面即定読面·卷页定読第一枚**：V018 为此诗存的八行净文（version_code=vol-fold）逐字等于**卷页面**折鄕→鄉——生成时双向断言：卷页两物理行=存储行拼合、选本四行对与存储八行对差恰两处（邊秋/不達 从未入库）。**选本页零 {{另}} 标记**（全页机器断言）：这两字之差不是编者登记的异读装置，是页面各自实存的面——**异文跨面见证对第三枚、零标记枚首见**（V077 两面各带标记，此页裸差），**只登记不裁决**孰是孰非。选本页 poem 四物理行行尾一个随行空格照登（41 页闭域旧账、本页在卷页面无随行空格——两面行制各照各面）。正文第二引第二十八例：V018 句读式「戍鼓斷人行，……況乃未休兵。」一引在先零重开硬断言，此后此诗正文关闭。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-211-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-211-city' AS id, 'work-t300-211' AS work_id, 'CITY' AS layer, '**此诗第一次有了选本页源**：V018 立正文走卷页路（底本 全唐詩/卷225），选本页从未立源——本迁移恰新建 source-ws-t300-211 一枚，承载选本页的实存面（异文所在面、评级与类目面）。notes 整值独立成行「{{Textquality|50%}}」——**五〇评级、无底本回指**（17 页闭域含本页；与 V069/V073 带 ↑ 回指的 notes 成两态——此页自报五〇恰是上面那两处裸差的注脚）。{{唐詩三百首}} 走独立行挂法（62 页闭域含本页——与 V077 随尾挂法 160 页闭域对成320 页新基线的挂法账）。页尾类目四行「杜甫/唐诗(简体)/五言律詩/懷鄉詩」四元组**全库恰一页**（简体 Category:唐诗 34 页、Category:懷鄉詩 恰 3 页、Category:杜甫 7 页闭域均含本页——整理者动作：非史料声明、不升格，V048 判例）。卷页条目锚原面「==[[月夜憶舍弟]]==」恰一入引——V018 的锚点账（「锚点「==月夜憶舍弟==」（不含作者名）」）在册零重开，本迁移引的是卷页原面不是 V018 的登记语。**恰新建 source 一枚**，source-quantangshi-225 第三次复用零新建（audit 正反断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-211-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-211-world' AS id, 'work-t300-211' AS work_id, 'WORLD' AS layer, '**诗的末句是通鉴里没账的三个字**：「況乃未休兵」——通鑑 75 卷「未休兵」全零，而「息兵」12 见、「休兵」7 见（同字两界第二十五形态：史书在谋息兵，诗人身在兵未休之中）。通鑑不记这首诗，也不记杜甫这个名字在此时的秦州——但乾元二年（己亥，公元七五九年）这一年的账在：郭子儀等九節度使圍鄴城，安陽河一戰「**大風忽起，吹沙拔木，天地晝晦，咫尺不相辨。兩軍大驚，官軍潰而南，賊潰而北，棄甲仗輜重委積於路**」——全快照恰一处的大风；随后一笔「**九節度之潰於相州也**，魯炅所部兵剽掠尤甚……炅慚懼，飲藥而死」。两段逐字入引、年标题窗口机器断言（两段均在乾元二年标题之下；「人相食」句挂**上元元年**标题——不在本迁移窗口，不引不触）。诗语 戍鼓/雁聲/故鄉明/問死生/舍弟 通鑑全零（闭域档扫）。**风沙溃兵是天下实面、月夜忆舍弟是诗面对照**——对照判决，非史实因果：通鑑从不因此诗存此段，此诗也不因通鑑作此句。' AS body_text, 'SENIOR' AS audience, 'claim-bg-211-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-211-person' AS id, 'work-t300-211' AS work_id, 'PERSON' AS layer, '**两部唐书各有一句没被引过的杜甫**：旧唐書——「時關畿亂離，糓食踊貴，甫寓居成州同谷縣，自負薪採稆，兒女餓殍者數人。」（「關畿」「同谷」「採稆」「兒女餓殍」各全史部快照恰一——首入册）；新唐書——「關輔饑，輒棄官去，客秦州，負薪采橡栗自給。」（「關輔饑」「客秦州」各全史部快照恰一——首入册；「橡栗」传内恰一，另两处在《杜詩詳註》《北征》诗面与其注（只计数不入引、不互证））。两史措辞互异（同谷/採稆 vs 秦州/橡栗），**只登两史异文不裁行迹细目**；传文次序非纪年——本迁移一律不铸年代。「有弟皆分散，無家問死生」的诗面与「兒女餓殍者數人」的传面在同一个乱离里对照——**对照，非主张此诗即传所指**。新唐書又一笔「甫又善陳時事，律切精深，至千言不少衰，世號「詩史」」——「诗史」是世人与史臣对杜甫的定语（全快照恰一），引以登记这个定语的出处，不用它证明这首诗。V018 作者判定（锚点无署名，LIKELY）在册零重开；KNOWN 零如实记录第卅六例（audit 反向断言）。断兵中之人、乱离之家——系读法声明。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-211-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文 ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-211-scene' AS claim_id, 'source-ws-t300-211' AS source_id, '页面 月夜憶舍弟（《唐詩三百首》第 211 首选本页——poem 四物理行存原样以「……」相连：行1 邊秋词序面/行4 不達用字面+行尾随行空格照登；全页零 {{另}}/{{*}} 标记机器断言——裸差不系编者异读装置；本迁移恰新建此页源一枚）' AS locator, '戍鼓斷人行，邊秋一雁聲。……露從今夜白，月是故鄉明。……有弟皆分散，無家問死生。……寄書長不達，況乃未休兵。 ' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-211-scene' AS claim_id, 'source-quantangshi-225' AS source_id, '卷二百二十五·poem 两物理行存原样（秋邊/不避/鄕——御定面=V018 存储面：vol-fold 八行=本两面拼合折鄕→鄉，生成时双向断言；选本读法 邊秋/不達 从未入库；**存储面即定読面·卷页定読第一枚**；正文第二引第二十八例零重开）' AS locator, '戍鼓斷人行，秋邊一雁聲。露從今夜白，月是故鄕明。……有弟皆分散，無家問死生。寄書長不避，況乃未休兵。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-211-city' AS claim_id, 'source-ws-t300-211' AS source_id, '页面 月夜憶舍弟（notes 整值独立成行 {{Textquality|50%}} 无底本回指——17 页闭域含本页；{{唐詩三百首}} 独立行挂法 62 页闭域含本页——与随尾挂法 160 页闭域成 320 页挂法新基线；页尾类目四行四元组全库恰一页（简体唐诗 34/懷鄉詩 3/杜甫 7 闭域含本页——整理者动作：非史料声明、不升格，V048））' AS locator, '| notes    = {{Textquality|50%}}……
{{唐詩三百首}}
……[[Category:杜甫]]
[[Category:唐诗]]
[[Category:五言律詩]]
[[Category:懷鄉詩]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-211-city' AS claim_id, 'source-quantangshi-225' AS source_id, '卷二百二十五·条目锚原面「==[[月夜憶舍弟]]==」恰一（链式锚——V018 归属账以锚点立（其登记语「锚点「==月夜憶舍弟==」（不含作者名）」在册零重开），本迁移引卷页原面不重开 V018 登记语；225 卷源第三次复用零新建）' AS locator, '==[[月夜憶舍弟]]==' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-211-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '卷二百二十一·乾元二年（己亥，公元七五九年）段：安陽河之敗「大風忽起，吹沙拔木，天地晝晦，咫尺不相辨…棄甲仗輜重委積於路」（全快照恰一）+「九節度之潰於相州也…飲藥而死」（两段年标题窗口机器断言；「人相食」挂上元元年标题——不引不触；未休兵全零/息兵 12/休兵 7——同字两界第二十五形态；对照判决非史实因果）' AS locator, '大風忽起，吹沙拔木，天地晝晦，咫尺不相辨。兩軍大驚，官軍潰而南，賊潰而北，棄甲仗輜重委積於路。……九節度之潰於相州也，魯炅所部兵剽掠尤甚，聞郭子儀退屯河上，李光弼還太原，炅慚懼，飲藥而死。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-211-person' AS claim_id, 'source-jiutangshu-dufu' AS source_id, '卷一百九十下·杜甫传·關畿亂離同谷段逐字入引（「關畿」「同谷」「採稆」「兒女餓殍」各全史部快照恰一——首入册；传文次序非纪年——不铸任何年代；与新唐書措辞互异只登不裁）' AS locator, '時關畿亂離，糓食踊貴，甫寓居成州同谷縣，自負薪採稆，兒女餓殍者數人。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-211-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, '卷二百一·文藝上·杜甫传两段（「關輔饑，輒棄官去，客秦州，負薪采橡栗自給。」首入册——關輔饑/客秦州各恰一、橡栗传内恰一（详注《北征》面另两处只计数不入引）；「甫又善陳時事，律切精深，至千言不少衰，世號「詩史」。」首入册——世人与史臣定语之出处登记，不用它证明这首诗）' AS locator, '關輔饑，輒棄官去，客秦州，負薪采橡栗自給。……甫又善陳時事，律切精深，至千言不少衰，世號「詩史」。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（八句五律 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-211-scene' AS background_id, 'text-work-t300-211-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-211-scene' AS background_id, 'text-work-t300-211-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-211-city' AS background_id, 'text-work-t300-211-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-211-city' AS background_id, 'text-work-t300-211-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-211-world' AS background_id, 'text-work-t300-211-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-211-world' AS background_id, 'text-work-t300-211-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-211-person' AS background_id, 'text-work-t300-211-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-211-person' AS background_id, 'text-work-t300-211-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 80, 'Du Fu''s "Thinking of My Younger Brothers on a Moonlit Night" (work-t300-211) background layers (stage-D poem 61; five-character regulated verse, eight lines, 2/2/2/2): dating verdict fifty-five, no dating minted -- the Tongjian only establishes the world of Qianyuan 2 (759) under machine-asserted year-heading windows. THE STORED FACE IS THE READING FACE, first volume-face instance of the series: V018 stored this poem as the Quan-Tangshi volume-225 face (version_code vol-fold, fold 鄕→鄉) -- generator re-joins both volume lines against the eight stored lines and diffs the anthology page against storage: the anthology reads 邊秋 / 不達 where the volume reads 秋邊 / 不避, and the anthology readings were never stored. VARIANT-WITNESS PAIR, third of its series, first UNMARKED one: the anthology page carries zero {{另}}/{{*}} markers (machine-asserted over the whole page) -- a naked two-character divergence between two live faces, registered not adjudicated. NEW SOURCE: exactly one -- source-ws-t300-211, the anthology page, sourced here for the first time (V018 built this poem through the volume route); the 225 volume source is reused for the third time; audit asserts exactly one source insert and exactly one source delete in the rollback. Page form registered on the 320-page baseline: notes field alone on its own line reading {{Textquality|50%}} with no base-book backlink (closed set of 17 pages including this one); the {{唐詩三百首}} marker in standalone-line hang (closed set of 62, paired with the trailing hang''s 160 for the new ledger); the four-line category quadruple unique in the corpus (simplified 唐诗 34 pages, 懷鄉詩 3, 杜甫 7 -- curator action, not upgraded, V048). WORLD: same-character-two-realms, twenty-fifth shape -- the Tongjian has 未休兵 zero times but 息兵 twelve and 休兵 seven: the histories plot the ending of war while the poem stands inside war-not-yet-ended. Quoted verbatim from the Qianyuan-2 section: the battle of Anyang river ("a great wind suddenly rose, blowing away sand and uprooting trees, heaven and earth dark in broad daylight, within a shi and a chi nobody could tell friend from foe... armor and baggage piled up along the road") and "when the Nine Governors were routed at Xiangzhou... Lu Jiong was ashamed and afraid and drank poison and died" -- year-heading windows machine-asserted; the 人相食 sentence sits under the SHANGYUAN 1 heading and is neither quoted nor touched. Poem words zero across 75 Tongjian volumes; the second 未休兵 volume (697, a late-Tang poem) counted only. PERSON: two never-cited Du Fu biography sentences enter the record first -- old Tangshu "when the Guanci region was in chaos and grain prices soared, Fu lodged in Tonggu county in Chengzhou, carrying firewood and gathering acorns himself, while his children starved to death by the dozens" and new Tangshu "when Guanzhong was famine-stricken he simply abandoned office, sojourning in Qinzhou, supporting himself carrying firewood and gathering oak chestnuts" (needles exactly once in the history snapshot, domain-zero asserted; 橡栗 appears twice more in the Du-shi xiangzhu face of 《北征》 -- counted only, never cross-cited); the two histories'' phrasings differ (Tonggu/採稆 vs Qinzhou/橡栗) -- registered, not adjudicated, and biographical order is not chronology: no dates minted. The new Tangshu "世號「詩史」" is cited as the record of the label, not as proof about this poem. V018''s anchor-based authorship claim (LIKELY) stays closed; KNOWN zero honestly recorded (thirty-sixth instance); body use-ceiling twenty-eighth instance -- V018''s punctuated excerpt stays first and un-reopened.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 80);
COMMIT;
