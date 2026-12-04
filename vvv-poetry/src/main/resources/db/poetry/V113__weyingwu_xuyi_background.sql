-- V113：《夕次盱眙縣》(work-t300-290·韋應物) 四层背景（阶段 D 第 94 首·首行框择枝·回环第四例·补立源复用第一例）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V112 已执行
--       （work-t300-290 与其 text-work-t300-290-ws 八行（version_code=ws-raw——V018 立此诗走**页面路**：
--       页源 source-ws-t300-290 已 V018 立（复用）；
--       claim-t300-290-text 之 KNOWN 句读式「落帆逗淮鎮，……聽鐘未眠客。」在册零重开不碰——
--       本迁移引带框原面不引句读式；
--       source-zizhi-tongjian-events（V015 立——复用光宅元年拒叛面）；
--       **source-quantangshi-186（V112 补立——本迁移复用：补立源复用第一例——回滚绝不删）**；
--       person-tang-wei-yingwu（V018 立——PENDING 照登零重开）；
--       **V112 传面（稱陶韋云/三衛郎事明皇）在册零重开**（域[V112]——互指不引）；
--       **V110 自白面「若韋應物…史家逸其行事」在册零重开**（域[V110]——互指不引）；
--       **本迁移补立一枚 source-quantangshi-191（第十八例）**；
--       判例在册句（V018 诸句读式、V093/V097/V111/V112 校记诸面、V101–V112 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v113.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/夕次盱眙縣.txt（<poem> 带框面+↑卷191 锚面——两面对入引）
--   +全唐詩 vol191（题锚/收录锚对——回环另一头+59/60 骨架+本体五针全零断言）
--   +全唐詩 vol186（书志面——集十卷今編十卷·V112 未引面）
--   +通鑑 tj-203（光宅元年 劉行舉據盱眙拒敬業面——window 光宅断言）
--   +通鑑 tj-229（建中四年 屯盱眙面——window 可立而不引·引用预算机器断言）
--   +选本 json（第 290 首）+V018 存储面重建（剥框拆半==存储八行）
--   +fetch.log（vol191 在册恰一行——链在凭证）
--   +负证（夕次盱眙縣 ws2/qts2/tj0/hist0·盱眙 2/7/3/0·劉行舉 tj恰一·屯盱眙恰一·陳少游 tj16·
--   停舫/聽鐘未眠客 ws1 余全零·秦關 2/3/0/0·集十卷今編十卷恰一）
--   +既有迁移引文域逐句查重——在册零重开、复用源在册前提（含 V112 补立源）、新源 id 未立前提全部生成时断言。
--   **系年第八十八次判决**：本诗零窗口立年——拒叛面只立该段纪年，诗不借——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（SCENE 带框八行面；CITY ↑锚面+卷191 锚对；
--   WORLD 拒叛面；PERSON 书志面[复用 186]）+ 4 background_line（八行律诗 **2/2/2/2**：scene→1,2
--   city→3,4 world→5,6 person→7,8，绑 text-work-t300-290-ws 的 8 行）+ **一枚新建 source**
--   （quantangshi-191——第十八例）+ 不碰 poetry_text_line。
-- 不做：**不裁决逗/透**（照登 V018 取第一枝）；**不给诗铸 time.span、不写 event.name、不挂
--   written_during、零 poetry_relation 行**——见下；**不重开 V112 传面/V110 自白面**（互指不引）；
--   **不引建中屯盱眙面**（窗口可立而不引——引用预算）；**不删 V112 补立源**（复用——回滚白名单外）。
--
-- 诚实边界（这首的边界是「诗的第一行就留着两个读法，县的史脸是别人拒叛，诗人的书志写在别人补立的卷页上」）：
--   * **框不裁决**：逗/透——V018 取了第一枝，本迁移照登其选择；不判哪个对；
--   * **骨架不猜因**：59/60 收录锚而无正文是文库收录方式——只登账；
--   * **可窗不引**：建中屯盱眙面窗口可立——不引是预算选择不是无年（12-04 框架修注后此语有据）；
--   * **异域不挪**：盱眙四域各归各事——拒叛不是夜泊的注脚；
--   * KNOWN 零如实记录（第六十九例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V112
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 112，不含 113
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-290-%';             -- 空
--   SELECT id FROM poetry_source WHERE id='source-quantangshi-191';     -- 空（本迁移补立）
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-290',
--     'source-zizhi-tongjian-events','source-quantangshi-186');         -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-290-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-290-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-290';                                  -- 8（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-290-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-290-%';  -- 5
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-290'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-290';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-290-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V113_rollback.sql（按 id 全枚举删除；**恰删一枚 source（quantangshi-191——本迁移补立）**；
--   ws-t300-290/tongjian-events/**quantangshi-186（V112 补立——复用不删）** 绝不删；
--   work-t300-290 本体及其 text_line 是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：一枚新建（quantangshi-191——第十八例；186 复用 V112 补立源——复用第一例） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-quantangshi-191' AS id, '全唐詩·卷191（維基文庫卷页——快照内为 transclusion 骨架）' AS title, NULL AS author, '全唐詩卷一百九十一（维基文库卷页；快照 vol191.txt 2161 chars——59 个==[[标题锚+60 个{{: 收录锚，诗文本体零枚——正文各在独立页上；此卷无卷首小传（韋應物传在 vol186 卷首——见 source-quantangshi-186））' AS edition, 'https://zh.wikisource.org/wiki/全唐詩/卷191' AS url, '御定全唐詩为公有领域古籍；维基文库卷页为整理层（骨架），录入本本身可能需据扫描版校对，核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'POETRY_COLLECTION_VOL' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-290-scene' AS id, 'BACKGROUND' AS entity_type, '290-scene' AS slug, '眼前：第一行就留下两个读法' AS title, '四层处境背景（阶段 D 第 94 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**首行框择枝**：本页框恰一枚（落帆{{另|逗|透}}淮鎮——诗第一动词留两读）——剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决——V111 第七句/V112 三框谱系续枚）；停舫/聽鐘未眠客 ws恰一余全零诗语零史面断言；**底本回环第四例**：页 ↑卷191 锚入引+fetch 在册恰一行（2161 chars）+59/60 骨架+本体五针全零断言（V109/V111/V112 后第四张回环纸）；**补立单源 source-quantangshi-191（第十八例）**——回滚恰删一枚；**补立源复用第一例（判例）**：source-quantangshi-186（V112 补立）复用引书志面「集十卷，今編詩十卷。」恰一入引（V112 传面止稱陶韋云未及此面零重开）——迁移自立源进入复用池，回滚绝不删它；**盱眙两世**：通鑑三面——光宅元年劉行舉據縣拒敬業面入引（window 光宅·只立该段纪年·劉行舉恰一）·建中屯盱眙面窗口可立（建中·12-04 框架修注后机器断言）而不引——引用预算·晚唐一面只登——拒叛/屯泊/夜泊三面各归各年坐标对照不坐实（盱眙 2/7/3/0；陳少游 tj16 登账）；系年第八十八次判决·零铸造不变量；**互指零重开**：V112 传面域[V112]/V110 自白面域[V110]；署名 PENDING 照登；正文第二引第六十一例零重开；KNOWN 零如实记录第六十九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-290-city' AS id, 'BACKGROUND' AS entity_type, '290-city' AS slug, '这条链：底本已是第四张回环纸' AS title, '四层处境背景（阶段 D 第 94 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**首行框择枝**：本页框恰一枚（落帆{{另|逗|透}}淮鎮——诗第一动词留两读）——剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决——V111 第七句/V112 三框谱系续枚）；停舫/聽鐘未眠客 ws恰一余全零诗语零史面断言；**底本回环第四例**：页 ↑卷191 锚入引+fetch 在册恰一行（2161 chars）+59/60 骨架+本体五针全零断言（V109/V111/V112 后第四张回环纸）；**补立单源 source-quantangshi-191（第十八例）**——回滚恰删一枚；**补立源复用第一例（判例）**：source-quantangshi-186（V112 补立）复用引书志面「集十卷，今編詩十卷。」恰一入引（V112 传面止稱陶韋云未及此面零重开）——迁移自立源进入复用池，回滚绝不删它；**盱眙两世**：通鑑三面——光宅元年劉行舉據縣拒敬業面入引（window 光宅·只立该段纪年·劉行舉恰一）·建中屯盱眙面窗口可立（建中·12-04 框架修注后机器断言）而不引——引用预算·晚唐一面只登——拒叛/屯泊/夜泊三面各归各年坐标对照不坐实（盱眙 2/7/3/0；陳少游 tj16 登账）；系年第八十八次判决·零铸造不变量；**互指零重开**：V112 传面域[V112]/V110 自白面域[V110]；署名 PENDING 照登；正文第二引第六十一例零重开；KNOWN 零如实记录第六十九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-290-world' AS id, 'BACKGROUND' AS entity_type, '290-world' AS slug, '这个县：有人拒过叛军，有人屯过兵' AS title, '四层处境背景（阶段 D 第 94 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**首行框择枝**：本页框恰一枚（落帆{{另|逗|透}}淮鎮——诗第一动词留两读）——剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决——V111 第七句/V112 三框谱系续枚）；停舫/聽鐘未眠客 ws恰一余全零诗语零史面断言；**底本回环第四例**：页 ↑卷191 锚入引+fetch 在册恰一行（2161 chars）+59/60 骨架+本体五针全零断言（V109/V111/V112 后第四张回环纸）；**补立单源 source-quantangshi-191（第十八例）**——回滚恰删一枚；**补立源复用第一例（判例）**：source-quantangshi-186（V112 补立）复用引书志面「集十卷，今編詩十卷。」恰一入引（V112 传面止稱陶韋云未及此面零重开）——迁移自立源进入复用池，回滚绝不删它；**盱眙两世**：通鑑三面——光宅元年劉行舉據縣拒敬業面入引（window 光宅·只立该段纪年·劉行舉恰一）·建中屯盱眙面窗口可立（建中·12-04 框架修注后机器断言）而不引——引用预算·晚唐一面只登——拒叛/屯泊/夜泊三面各归各年坐标对照不坐实（盱眙 2/7/3/0；陳少游 tj16 登账）；系年第八十八次判决·零铸造不变量；**互指零重开**：V112 传面域[V112]/V110 自白面域[V110]；署名 PENDING 照登；正文第二引第六十一例零重开；KNOWN 零如实记录第六十九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-290-person' AS id, 'BACKGROUND' AS entity_type, '290-person' AS slug, '这个人：书志写在卷尾，失眠写在诗里' AS title, '四层处境背景（阶段 D 第 94 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**首行框择枝**：本页框恰一枚（落帆{{另|逗|透}}淮鎮——诗第一动词留两读）——剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决——V111 第七句/V112 三框谱系续枚）；停舫/聽鐘未眠客 ws恰一余全零诗语零史面断言；**底本回环第四例**：页 ↑卷191 锚入引+fetch 在册恰一行（2161 chars）+59/60 骨架+本体五针全零断言（V109/V111/V112 后第四张回环纸）；**补立单源 source-quantangshi-191（第十八例）**——回滚恰删一枚；**补立源复用第一例（判例）**：source-quantangshi-186（V112 补立）复用引书志面「集十卷，今編詩十卷。」恰一入引（V112 传面止稱陶韋云未及此面零重开）——迁移自立源进入复用池，回滚绝不删它；**盱眙两世**：通鑑三面——光宅元年劉行舉據縣拒敬業面入引（window 光宅·只立该段纪年·劉行舉恰一）·建中屯盱眙面窗口可立（建中·12-04 框架修注后机器断言）而不引——引用预算·晚唐一面只登——拒叛/屯泊/夜泊三面各归各年坐标对照不坐实（盱眙 2/7/3/0；陳少游 tj16 登账）；系年第八十八次判决·零铸造不变量；**互指零重开**：V112 传面域[V112]/V110 自白面域[V110]；署名 PENDING 照登；正文第二引第六十一例零重开；KNOWN 零如实记录第六十九例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-290-scene' AS id, 'bg-290-scene' AS subject_id, 'context' AS property_key, '首行框择枝：框恰一枚（逗/透）+剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决）；停舫/聽鐘未眠客 ws恰一余全零诗语断言；秦關 ws2/qts3/tj0/hist0 忆乡词账；V018 句读式零重开——正文第二引第六十一例；八行律诗 2/2/2/2' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-290-city' AS id, 'bg-290-city' AS subject_id, 'context' AS property_key, '底本回环第四例：页 ↑卷191 锚恰一入引+fetch 在册恰一行+卷191 59/60 骨架+本体五针全零断言（{{:指回选本页——V109/V111/V112 后第四张）；补立单源 source-quantangshi-191（第十八例）——回滚恰删一枚其余零删除' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-290-world' AS id, 'bg-290-world' AS subject_id, 'context' AS property_key, '盱眙两世坐标判例：通鑑三面断言——光宅元年劉行舉據盱眙拒敬業面入引（window 光宅·只立该段纪年·劉行舉恰一）；建中屯盱眙面 window 可立而不引（引用预算——12-04 框架修注机器断言）；晚唐只登；坐标对照不坐实；陳少游 tj16 大词登账；盱眙 2/7/3/0；系年第八十八次判决·零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-290-person' AS id, 'bg-290-person' AS subject_id, 'context' AS property_key, '补立源复用第一例判例：source-quantangshi-186（V112 立）复用引书志面「集十卷，今編詩十卷。」恰一入引（V112 传面止稱陶韋云未及此面——零重开）；迁移自立源入复用池回滚不删断言；V112 传面域[V112]/V110 自白面域[V110] 互指零重开断言；聽鐘未眠客诗自绘人面 ws恰一；署名 PENDING 照登；KNOWN 零如实记录第六十九例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-290-scene' AS subject_id, 'context' AS property_key, 'claim-bg-290-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-290-city' AS subject_id, 'context' AS property_key, 'claim-bg-290-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-290-world' AS subject_id, 'context' AS property_key, 'claim-bg-290-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-290-person' AS subject_id, 'context' AS property_key, 'claim-bg-290-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-290-scene' AS id, 'work-t300-290' AS work_id, 'SCENE' AS layer, '**择枝又一框（框在首行）**：本页 <poem> 校记框**恰一枚**断言（「落帆{{另|逗|透}}淮鎮」两读）；V018 存储「落帆逗淮鎮」——剥框取第一枝后拆半==存储八行逐字全同断言（V111 第七句框/V112 三框之后的又一例——此框在**首行**：诗第一动词就留两读，逗/透照登不裁决）；「停舫」「聽鐘未眠客」ws 恰一/余域全零断言——诗语零史面；「秦關」ws2/qts3/tj0/hist0 断言（忆乡词只活在诗集里）；V018 句读式在册零重开不碰——**正文第二引第六十一例**。八行律诗形制 **2/2/2/2**' AS body_text, 'PRIMARY' AS audience, 'claim-bg-290-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-290-city' AS id, 'work-t300-290' AS work_id, 'CITY' AS layer, '**底本回环第四例**：页注自书 ↑[[全唐詩/卷191#夕次盱眙縣|全唐詩·卷191]] 恰一入引断言；卷191 在册（fetch 恰一行 2161 chars——链在且卷在）但为 59/60 骨架断言+本体五针（落帆/停舫/浩浩風起波/蘆洲/獨夜憶秦關）全零断言：{{:夕次盱眙縣}} 指回的就是选本页指上去的那张纸（V109 115/V111 147/V112 193 之后**第四张回环纸**——题锚+收录锚对入引）；**补立单源 source-quantangshi-191（第十八例）**——回滚恰删这一枚，其余复用源零删除断言' AS body_text, 'JUNIOR' AS audience, 'claim-bg-290-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-290-world' AS id, 'work-t300-290' AS work_id, 'WORLD' AS layer, '**盱眙两世（坐标判例）**：诗题写晚泊——夕次，盱眙县。通鑑盱眙恰三面断言：光宅元年徐敬業之亂「盱眙人劉行舉獨據縣不從，敬業遣其將尉遲昭攻盱眙，行舉拒卻之」入引断言（window 光宅断言·各恰一断言·只立该段纪年——县的史脸是**一个拒叛的本地人**，劉行舉通鑑恰一断言）；建中四年「（陳少游）屯盱眙」**窗口可立（建中）而不引**——引用预算断言（window 建中机器断言立此——12-04 框架修注：旧「无年」说系 _YEAR_HEAD 窄式伪账）；晚唐一面只登断言。**坐标对照不坐实**：刘行举的县不是夜泊客的注脚。大词只登账：陳少游 tj16 断言；盱眙 ws2/qts7/tj3/hist0 断言（四域各归各事不挪不并）。系年第八十八次判决：本诗零窗口立年——拒叛面只立该段纪年，诗不借——**零铸造不变量**' AS body_text, 'SENIOR' AS audience, 'claim-bg-290-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-290-person' AS id, 'work-t300-290' AS work_id, 'PERSON' AS layer, '**补立源复用第一例（判例）+书志面**：source-quantangshi-186 是 **V112 补立**的卷页源——本迁移复用之引其**书志面**「集十卷，今編詩十卷。」入引断言（恰一断言——书志在卷尾；V112 传面止於稱陶韋云未及此面零重开断言）——**迁移自立的源进入复用池**：此后与 V015/V016 立的源同格，回滚绝不删它断言；**互指不重开**：V112 传面（稱陶韋云/三衛郎事明皇）域[V112]、V110 自白名单面（若韋應物…史家逸其行事——他在名单里）域[V110]——各零重开断言；诗自绘的人面：「獨夜憶秦關，聽鐘未眠客」——失眠客只活在页上（聽鐘未眠客 ws恰一/余全零断言）。署名 person-tang-wei-yingwu V018 已立 PENDING 照登零重开断言。KNOWN 零如实记录第六十九例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-290-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 带框八行面；CITY ↑锚面+卷191 锚对；WORLD 拒叛面；PERSON 书志面[复用 186]） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-290-scene' AS claim_id, 'source-ws-t300-290' AS source_id, '选本页 <poem> 八行标点面（首行带两读框「落帆{{另|逗|透}}淮鎮」——首行框判例硬卡；剥框拆半==存储八行断言在生成段；页源 V018 已立——复用零新建）' AS locator, '<poem>
落帆{{另|逗|透}}淮鎮，停舫臨孤驛。
浩浩風起波，冥冥日沈夕。
人歸山郭暗，雁下蘆洲白。
獨夜憶秦關，聽鐘未眠客。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-290-city' AS claim_id, 'source-ws-t300-290' AS source_id, '页注 ↑底本锚面（↑[[全唐詩/卷191#夕次盱眙縣|全唐詩·卷191]]——链在且卷在自证恰一；fetch 恰一行与59/60 骨架+本体零枚账在生成段）' AS locator, '↑ [[全唐詩/卷191#夕次盱眙縣|全唐詩·卷191]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-290-city' AS claim_id, 'source-quantangshi-191' AS source_id, '卷191 题锚+收录锚对（==[[夕次盱眙縣]]==+{{:夕次盱眙縣}}——回环另一头恰一；骨架 59/60 断言在生成段；本源本迁移补立——第十八例）' AS locator, '==[[夕次盱眙縣]]==
{{:夕次盱眙縣}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-290-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑光宅元年 徐敬業之亂盱眙面（「盱眙人劉行舉獨據縣不從」+攻+「行舉拒卻之」——拒叛本地人恰一；window 光宅断言·只立该段纪年；建中屯盱眙面窗口可立而不引——引用预算断言在生成段；与诗的晚泊只作坐标对照不坐实断言；本源 V015 已立——复用零新建）' AS locator, '盱眙人劉行舉獨據縣不從，敬業遣其將尉遲昭攻盱眙，行舉拒卻之' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-290-person' AS claim_id, 'source-quantangshi-186' AS source_id, 'vol186 书志面（「集十卷，今編詩十卷。」恰一——书志在卷尾；**本源 V112 补立——补立源复用第一例**；V112 传面止於稱陶韋云未引此面——零重开断言在生成段）' AS locator, '集十卷，今編詩十卷。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（八行律诗 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-290-scene' AS background_id, 'text-work-t300-290-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-290-scene' AS background_id, 'text-work-t300-290-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-290-city' AS background_id, 'text-work-t300-290-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-290-city' AS background_id, 'text-work-t300-290-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-290-world' AS background_id, 'text-work-t300-290-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-290-world' AS background_id, 'text-work-t300-290-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-290-person' AS background_id, 'text-work-t300-290-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-290-person' AS background_id, 'text-work-t300-290-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 113, 'The "Lying-off at Dusk in Xuyi County" (work-t300-290, Wei Yingwu) background layers (stage-D poem 94; eight-line regulated verse, bgline 2/2/2/2). Dating verdict eighty-eighth: zero windows for the poem — the rebellion face carries only its own segment-year, the poem borrows none — zero minting. THE FIRST BRANCH, AGAIN, ON LINE ONE: exactly one collation frame on this page (逗/透 in the very first verb, asserted); V018 stored 逗 and strip-and-split is byte-identical to all eight stored lines; registered, not adjudicated. THE CIRCLE, FOURTH TIME: the page points up to juan-191, present in the snapshot (one fetch line, 2161 chars) yet a 59/60 transclusion skeleton with zero body tokens (five needles asserted) — {{:夕次盱眙縣}} points back at the page that points up. One new source enthroned (eighteenth single-source instance); rollback deletes exactly it. ENTHRONED SOURCES JOIN THE REUSE POOL (precedent): source-quantangshi-186, enthroned by V112, is reused here to quote the colophon face 集十卷，今編詩十卷。 (exactly once; V112''s biography face stopped at 稱陶韋云 and never quoted it — zero reopen); a source a migration enthroned is thereafter reusable like V015/V016''s, and rollback must never delete it. XUYI, TWO WORLDS: in 光宅 1, during the Xu Jingye revolt, Liu Xingju of Xuyi alone held the county against the rebel army and beat off his general (window, quoted, only that segment dated — the county''s historical face is a local who refused a rebellion; Liu exactly once); in 建中 4 a garrison commander camps at Xuyi (window available, NOT quoted — citation budget, machine-asserted per the 12-04 framework fix note); one late face ledger only. Coordinates side by side, never glued; ledgers 盱眙 2/7/3/0, 陳少游 16. Cross-pointed, never reopened: V112''s biography face [V112], V110''s self-confession list [V110]. Person node PENDING since V018. Body use-ceiling sixty-first. KNOWN zero honestly recorded (sixty-ninth instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 113);
COMMIT;
