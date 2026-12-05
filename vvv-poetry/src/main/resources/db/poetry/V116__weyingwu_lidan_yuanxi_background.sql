-- V116：《寄李儋元錫》(work-t300-284·韋應物) 四层背景（阶段 D 第 97 首·零枚新建源第十三例·回环第七例同卷双锚·寄题有主对照判例）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V115 已执行
--       （work-t300-284 与其 text-work-t300-284-ws 八行（version_code=ws-raw——V018 立此诗走**页面路**：
--       页源 source-ws-t300-284 已 V018 立（复用——两面复用：POEM/↑锚）；
--       claim-t300-284-text 之 KNOWN 句读式「去年花裏逢君別，……西樓望月幾廻圓。」在册零重开不碰——
--       本迁移引带框原面不引句读式；
--       source-zizhi-tongjian-events（V015 立——复用貞元二年曲環面）；
--       **source-quantangshi-188（V115 补立——本迁移复用：补立源复用第二例——回滚绝不删）**；
--       **source-quantangshi-189（V114 补立——本迁移复用：补立源复用第三例——回滚绝不删）**；
--       person-tang-wei-yingwu（V018 立——PENDING 照登零重开）；
--       **V115 寄全椒锚对/题面在册零重开**（域[V115]——同卷双锚互指不引）；
--       **V112 传面/V113 书志面/V110 自白面/V114 假消息面在册零重开**（各域——互指不引）；
--       **本迁移零枚新建 source（第十三例——V110 之后首次——回滚零删源）**；
--       判例在册句（V018 诸句读式、V093/V097/V111/V112/V113/V114/V115 校记诸面、V101–V115 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v116.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/寄李儋元錫.txt（<poem> 单框面+↑卷188 锚面——两面对入引）
--   +全唐詩 vol188（寄李儋元錫锚对——同卷双锚第一例+63/64 骨架+本体五针全零断言；
--    寄全椒锚对恰一只作互指断言不重开；贈李儋侍御/郡中對雨贈元錫兼簡楊凌锚对只登账）
--   +全唐詩 vol189（送元錫楊凌锚对入引——复用 V114 补立源；送李儋/寄別李儋只登账）
--   +全唐詩 vol190（酬李儋锚对只登账）
--   +通鑑 tj-232（貞元二年 曲環陳許流亡復業面——window 貞元断言）
--   +选本 json（第 284 首）+V018 存储面重建（单框剥枝拆半==存储八行）
--   +fetch.log（vol188/vol189 在册恰一行——链在凭证）
--   +负证（寄李儋元錫 ws2/qts2/tj0/hist0·李儋 2/10/0/0·元錫 2/6/0/0·楊凌 0/4/0/0·流亡 1/0/9/6·
--   流亡復業 tj恰一/hist0·曲環以勤儉率下 tj恰一·邑有流亡/世事茫茫/愧俸錢 ws1 余全零·
--   西樓 1/25/1/1·黯黯 ws2/qts2）
--   +既有迁移引文域逐句查重——在册零重开、复用源在册前提（含 V115/V114 补立源）、零新建断言全部生成时断言。
--   **系年第九十一次判决**：本诗零窗口立年——复业面只立该段纪年，诗不借——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（SCENE 单框八行面；CITY ↑锚面+卷188 第二对锚；
--   WORLD 复业面；PERSON 卷189 送元錫楊凌锚对[复用 189]）+ 4 background_line（八行律诗 **2/2/2/2**：
--   scene→1,2 city→3,4 world→5,6 person→7,8，绑 text-work-t300-284-ws 的 8 行）+ **零枚新建 source**
--   （第十三例——回滚零删源）+ 不碰 poetry_text_line。
-- 不做：**不裁决黯黯/忽忽**（照登 V018 取第一枝）；**不并友人通讯录**（贈/送/寄/酬题面各归各卷）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下；
--   **不重开 V115 寄全椒锚对/题面**（同卷双锚互指不引）；**不重开 V112/V113/V110/V114 已立面**（互指不引）；
--   **不新建任何 source**（四源全复用——回滚零删源）。
--
-- 诚实边界（这首的边界是「流亡在史书里是政绩在诗里是愧，寄题里两个名字都在而他们的名面各归各卷」）：
--   * **框不裁决**：黯黯/忽忽——V018 取了第一枝，本迁移照登其选择；不判哪个对；
--   * **骨架不对称不猜因**：63 标题锚/64 收录锚——差一枚是文库收录方式，只登账；
--   * **名面不并传**：贈/送/寄/酬诸题不并成一张友人通讯录——不坐实同人；
--   * **异域不挪**：流亡九卷各归各年——曲環的陈许不是韦应物的邑；西樓满库各归各楼；
--   * KNOWN 零如实记录（第七十二例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V115
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 115，不含 116
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-284-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-284',
--     'source-zizhi-tongjian-events','source-quantangshi-188','source-quantangshi-189');  -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-284-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-284-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-284';                                  -- 8（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-284-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-284-%';  -- 5
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-284'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-284';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-284-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V116_rollback.sql（按 id 全枚举删除；**零删 source（本迁移零新建——四复用源
--   ws-t300-284/tongjian-events/quantangshi-188/quantangshi-189 系 V018/V015/V115/V114 所立——绝不删）**；
--   work-t300-284 本体及其 text_line 是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：零枚新建（第十三例——四源全复用：V018 页源/V015 通鑑/V115 立 188/V114 立 189） ----------
-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-284-scene' AS id, 'BACKGROUND' AS entity_type, '284-scene' AS slug, '眼前：春愁的写法留着两个' AS title, '四层处境背景（阶段 D 第 97 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**单框谱系续枚**：本页框恰一枚（春愁{{另|黯黯|忽忽}}獨成眠）——剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决）；邑有流亡/世事茫茫/愧俸錢 ws恰一余全零诗语零史面断言；**底本回环第七例·同卷双锚第一例**：与 V115 同指卷188（该卷 V115 补立已在复用池·域[V115]）——本页引该纸第二对锚恰一入引+fetch 在册恰一行（2140 chars）+63/64 骨架+本体五针全零断言；**零枚新建源第十三例（V110 后首次）**：四源全复用（V018 页源/V015 通鑑/V115 立 188/V114 立 189——补立源复用第二例+第三例）——回滚零删源断言；**流亡九卷**：通鑑流亡恰九卷+史部六见大词登账·貞元二年曲環陳許流亡復業面入引（window 貞元·只立该段纪年）——政绩面与自责面坐标对照不坐实（西樓 1/25/1/1 登账不挪）；系年第九十一次判决·零铸造不变量；**寄题有主对照判例**：题面双名（V115 寄题无主的对照面）——李儋 2/10/0/0·元錫 2/6/0/0（vol189 送元錫楊凌锚对入引——复用 189）·楊凌 0/4 随行名·贈/送/寄/酬诸题面不并成友人通讯录不坐实同人；**互指零重开**：V115 寄全椒锚对域[V115]/V112 传面域[V112]/V113 书志面域[V113]/V110 自白面域[V110]/V114 假消息面域[V114]；署名 PENDING 照登；正文第二引第六十四例零重开；KNOWN 零如实记录第七十二例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-284-city' AS id, 'BACKGROUND' AS entity_type, '284-city' AS slug, '这条链：同一张回环纸的第二对锚' AS title, '四层处境背景（阶段 D 第 97 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**单框谱系续枚**：本页框恰一枚（春愁{{另|黯黯|忽忽}}獨成眠）——剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决）；邑有流亡/世事茫茫/愧俸錢 ws恰一余全零诗语零史面断言；**底本回环第七例·同卷双锚第一例**：与 V115 同指卷188（该卷 V115 补立已在复用池·域[V115]）——本页引该纸第二对锚恰一入引+fetch 在册恰一行（2140 chars）+63/64 骨架+本体五针全零断言；**零枚新建源第十三例（V110 后首次）**：四源全复用（V018 页源/V015 通鑑/V115 立 188/V114 立 189——补立源复用第二例+第三例）——回滚零删源断言；**流亡九卷**：通鑑流亡恰九卷+史部六见大词登账·貞元二年曲環陳許流亡復業面入引（window 貞元·只立该段纪年）——政绩面与自责面坐标对照不坐实（西樓 1/25/1/1 登账不挪）；系年第九十一次判决·零铸造不变量；**寄题有主对照判例**：题面双名（V115 寄题无主的对照面）——李儋 2/10/0/0·元錫 2/6/0/0（vol189 送元錫楊凌锚对入引——复用 189）·楊凌 0/4 随行名·贈/送/寄/酬诸题面不并成友人通讯录不坐实同人；**互指零重开**：V115 寄全椒锚对域[V115]/V112 传面域[V112]/V113 书志面域[V113]/V110 自白面域[V110]/V114 假消息面域[V114]；署名 PENDING 照登；正文第二引第六十四例零重开；KNOWN 零如实记录第七十二例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-284-world' AS id, 'BACKGROUND' AS entity_type, '284-world' AS slug, '这些年：史书里的流亡是政绩，诗里的流亡是愧' AS title, '四层处境背景（阶段 D 第 97 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**单框谱系续枚**：本页框恰一枚（春愁{{另|黯黯|忽忽}}獨成眠）——剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决）；邑有流亡/世事茫茫/愧俸錢 ws恰一余全零诗语零史面断言；**底本回环第七例·同卷双锚第一例**：与 V115 同指卷188（该卷 V115 补立已在复用池·域[V115]）——本页引该纸第二对锚恰一入引+fetch 在册恰一行（2140 chars）+63/64 骨架+本体五针全零断言；**零枚新建源第十三例（V110 后首次）**：四源全复用（V018 页源/V015 通鑑/V115 立 188/V114 立 189——补立源复用第二例+第三例）——回滚零删源断言；**流亡九卷**：通鑑流亡恰九卷+史部六见大词登账·貞元二年曲環陳許流亡復業面入引（window 貞元·只立该段纪年）——政绩面与自责面坐标对照不坐实（西樓 1/25/1/1 登账不挪）；系年第九十一次判决·零铸造不变量；**寄题有主对照判例**：题面双名（V115 寄题无主的对照面）——李儋 2/10/0/0·元錫 2/6/0/0（vol189 送元錫楊凌锚对入引——复用 189）·楊凌 0/4 随行名·贈/送/寄/酬诸题面不并成友人通讯录不坐实同人；**互指零重开**：V115 寄全椒锚对域[V115]/V112 传面域[V112]/V113 书志面域[V113]/V110 自白面域[V110]/V114 假消息面域[V114]；署名 PENDING 照登；正文第二引第六十四例零重开；KNOWN 零如实记录第七十二例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-284-person' AS id, 'BACKGROUND' AS entity_type, '284-person' AS slug, '这两人：名字都在题里，名面各归各卷' AS title, '四层处境背景（阶段 D 第 97 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**单框谱系续枚**：本页框恰一枚（春愁{{另|黯黯|忽忽}}獨成眠）——剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决）；邑有流亡/世事茫茫/愧俸錢 ws恰一余全零诗语零史面断言；**底本回环第七例·同卷双锚第一例**：与 V115 同指卷188（该卷 V115 补立已在复用池·域[V115]）——本页引该纸第二对锚恰一入引+fetch 在册恰一行（2140 chars）+63/64 骨架+本体五针全零断言；**零枚新建源第十三例（V110 后首次）**：四源全复用（V018 页源/V015 通鑑/V115 立 188/V114 立 189——补立源复用第二例+第三例）——回滚零删源断言；**流亡九卷**：通鑑流亡恰九卷+史部六见大词登账·貞元二年曲環陳許流亡復業面入引（window 貞元·只立该段纪年）——政绩面与自责面坐标对照不坐实（西樓 1/25/1/1 登账不挪）；系年第九十一次判决·零铸造不变量；**寄题有主对照判例**：题面双名（V115 寄题无主的对照面）——李儋 2/10/0/0·元錫 2/6/0/0（vol189 送元錫楊凌锚对入引——复用 189）·楊凌 0/4 随行名·贈/送/寄/酬诸题面不并成友人通讯录不坐实同人；**互指零重开**：V115 寄全椒锚对域[V115]/V112 传面域[V112]/V113 书志面域[V113]/V110 自白面域[V110]/V114 假消息面域[V114]；署名 PENDING 照登；正文第二引第六十四例零重开；KNOWN 零如实记录第七十二例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-284-scene' AS id, 'bg-284-scene' AS subject_id, 'context' AS property_key, '单框择枝：框恰一枚（春愁{{另|黯黯|忽忽}}獨成眠）+剥框取第一枝拆半==存储八行逐字全同断言（照登不裁决——V111 单框谱系续枚）；邑有流亡/世事茫茫/愧俸錢 ws恰一余全零诗语断言；黯黯 ws2/qts2 框词账；V018 句读式零重开——正文第二引第六十四例；八行律诗 2/2/2/2' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-284-city' AS id, 'bg-284-city' AS subject_id, 'context' AS property_key, '底本回环第七例·同卷双锚第一例：页 ↑卷188 锚（寄李儋元錫面）恰一入引+复用 V115 补立的 source-quantangshi-188（域[V115]断言——复用池）+该卷第二对锚（==[[寄李儋元錫]]==/{{:寄李儋元錫}}恰一入引）+fetch 在册恰一行+63/64 骨架+本体五针全零断言；本迁移零枚新建源（第十三例——V110 后首次）——回滚零删源' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-284-world' AS id, 'bg-284-world' AS subject_id, 'context' AS property_key, '流亡九卷坐标判例：通鑑流亡恰九卷+史部六见大词登账；貞元二年曲環陳許流亡復業面入引（window 貞元·只立该段纪年·流亡復業/曲環以勤儉率下各恰一）；政绩面与自责面坐标对照不坐实；西樓 1/25/1/1 异域登账；系年第九十一次判决·零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-284-person' AS id, 'bg-284-person' AS subject_id, 'context' AS property_key, '寄题有主对照判例：题面双名在册——李儋 ws2/qts10/tj0/hist0（188/189/190 三面只登账各恰一）·元錫 ws2/qts6（vol189 送元錫楊凌锚对恰一入引——复用 V114 补立源 189 域[V114]断言）·楊凌 ws0/qts4 随行名；諸题面不并成友人通讯录不坐实同人；署名 PENDING 照登；互指零重开（V115[V115]/V112[V112]/V113[V113]/V110[V110]/V114[V114]）；KNOWN 零如实记录第七十二例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-284-scene' AS subject_id, 'context' AS property_key, 'claim-bg-284-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-284-city' AS subject_id, 'context' AS property_key, 'claim-bg-284-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-284-world' AS subject_id, 'context' AS property_key, 'claim-bg-284-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-284-person' AS subject_id, 'context' AS property_key, 'claim-bg-284-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-284-scene' AS id, 'work-t300-284' AS work_id, 'SCENE' AS layer, '**单框谱系续枚**：本页 <poem> 校记框**恰一枚**断言（「春愁{{另|黯黯|忽忽}}獨成眠」两读）；V018 存储「春愁黯黯獨成眠」——剥框取第一枝后拆半==存储八行逐字全同断言（照登不裁决——V111 单框谱系续枚；「黯黯」ws2/qts2 框词账断言）；「邑有流亡」「世事茫茫」「愧俸錢」ws 恰一/余域全零断言——诗语零史面；V018 句读式在册零重开不碰——**正文第二引第六十四例**。八行律诗形制 **2/2/2/2**' AS body_text, 'PRIMARY' AS audience, 'claim-bg-284-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-284-city' AS id, 'work-t300-284' AS work_id, 'CITY' AS layer, '**底本回环第七例·同卷双锚第一例**：页注自书 ↑[[全唐詩/卷188#寄李儋元錫|全唐詩·卷188]] 恰一入引断言；本页与 V115《寄全椒山中道士》**同指卷188**——该卷已在复用池（V115 补立·恰一域[V115]断言——**补立源复用第二例**），本迁移复用该纸引第二对锚「==[[寄李儋元錫]]==+{{:寄李儋元錫}}」恰一入引断言（**同一张回环纸上的双锚——同卷双锚第一例**）；卷188 在册（fetch 恰一行 2140 chars）63/64 骨架断言+本体五针（去年花裏/世事茫茫/愧俸錢/幾廻圓/邑有流亡）全零断言；**本迁移零枚新建源（第十三例——V110 之后首次）**：四源全复用——回滚零删源断言' AS body_text, 'JUNIOR' AS audience, 'claim-bg-284-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-284-world' AS id, 'work-t300-284' AS work_id, 'WORLD' AS layer, '**流亡九卷（坐标判例）**：邑有流亡愧俸錢——刺史自责句。通鑑流亡恰九卷断言+史部六见断言（大词只登账）；貞元二年曲環陳許面「（曲環以勤儉率下……）數年之間，流亡復業」入引断言（window 貞元断言·各恰一断言·只立该段纪年——流亡在史书里是**招抚复业的政绩面**）；自责面与政绩面**坐标对照不坐实**：曲環的陈许不是韦应物的邑；「西樓」ws1/qts25/tj1/hist1 断言（楼名满库各归各楼不挪）。系年第九十一次判决：本诗零窗口立年——复业面只立该段纪年，诗不借——**零铸造不变量**' AS body_text, 'SENIOR' AS audience, 'claim-bg-284-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-284-person' AS id, 'work-t300-284' AS work_id, 'PERSON' AS layer, '**寄题有主（寄题谱系对照判例）+不坐实同人**：V115 立「寄题无主」（道士不名）——本页题面**两个名字都在题里**：李儋、元錫；名面网络断言：李儋 ws2/qts10/tj0/hist0（vol188 贈李儋侍御锚对·vol189 送李儋/寄別李儋·vol190 酬李儋锚对——各恰一只登账）；元錫 ws2/qts6/tj0/hist0（vol188 郡中對雨贈元錫兼簡楊凌·vol189 送元錫楊凌锚对恰一入引——**复用 V114 补立的 source-quantangshi-189**）；楊凌 ws0/qts4 随行名断言；**贈/送/寄/酬诸题面不并成友人通讯录**——各归各卷不坐实同人（引一枚，余只登账）；署名 person-tang-wei-yingwu V018 已立 PENDING 照登零重开断言；**互指零重开**：V115 寄全椒锚对域[V115]/V112 传面域[V112]/V113 书志面域[V113]/V110 自白面域[V110]/V114 假消息面域[V114] 各零重开断言。KNOWN 零如实记录第七十二例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-284-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 单框八行面；CITY ↑锚面+卷188 第二对锚；WORLD 复业面；PERSON 卷189 锚对[复用 189]） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-284-scene' AS claim_id, 'source-ws-t300-284' AS source_id, '选本页 <poem> 八行标点面（单框「春愁{{另|黯黯|忽忽}}獨成眠」——单框续枚硬卡；剥框拆半==存储八行断言在生成段；页源 V018 已立——复用零新建）' AS locator, '<poem>
去年花裏逢君別，今日花開已一年。
世事茫茫難自料，春愁{{另|黯黯|忽忽}}獨成眠。
身多疾病思田里，邑有流亡愧俸錢。
聞道欲來相問訊，西樓望月幾廻圓。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-284-city' AS claim_id, 'source-ws-t300-284' AS source_id, '页注 ↑底本锚面（↑[[全唐詩/卷188#寄李儋元錫|全唐詩·卷188]]——链在且卷在自证恰一；与 V115 寄全椒面同卷不同锚——同卷双锚第一例；fetch 恰一行与 63/64 骨架+本体零枚账在生成段）' AS locator, '↑ [[全唐詩/卷188#寄李儋元錫|全唐詩·卷188]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-284-city' AS claim_id, 'source-quantangshi-188' AS source_id, '卷188 题锚+收录锚对（==[[寄李儋元錫]]==+{{:寄李儋元錫}}——同一张回环纸的第二对锚恰一；V115 已引该卷寄全椒锚对——**补立源复用第二例**；骨架 63/64 断言在生成段）' AS locator, '==[[寄李儋元錫]]==
{{:寄李儋元錫}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-284-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑貞元二年 曲環陳許流亡復業面（「曲環以勤儉率下」+「數年之間，流亡復業」——招抚政绩面恰一；window 貞元断言·只立该段纪年；流亡 tj9/hist6 大词只登账断言在生成段；与诗的邑有流亡自责只作坐标对照不坐实断言；本源 V015 已立——复用零新建）' AS locator, '曲環以勤儉率下，政令寬簡，賦役平均，數年之間，流亡復業' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-284-person' AS claim_id, 'source-quantangshi-189' AS source_id, '卷189 送元錫楊凌锚对（==[[送元錫楊凌]]==+收录锚——元錫名面恰一入引；**本源 V114 补立——补立源复用第三例**；李儋三面/元錫 188 面只登账不引断言在生成段——不坐实同人）' AS locator, '==[[送元錫楊凌]]==
{{:送元錫楊凌}}' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（八行律诗 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-284-scene' AS background_id, 'text-work-t300-284-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-284-scene' AS background_id, 'text-work-t300-284-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-284-city' AS background_id, 'text-work-t300-284-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-284-city' AS background_id, 'text-work-t300-284-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-284-world' AS background_id, 'text-work-t300-284-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-284-world' AS background_id, 'text-work-t300-284-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-284-person' AS background_id, 'text-work-t300-284-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-284-person' AS background_id, 'text-work-t300-284-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 116, 'The "Sent to Li Dan and Yuan Xi" (work-t300-284, Wei Yingwu) background layers (stage-D poem 97; eight-line regulated verse, bgline 2/2/2/2). Dating verdict ninety-first: zero windows for the poem — the repopulation face carries only its own segment-year, the poem borrows none — zero minting. ZERO NEW SOURCES, THIRTEENTH TIME (first since V110): all four sources reused — V018''s page source, V015''s Tongjian, juan-188 enthroned by V115 and juan-189 enthroned by V114 (second and third reuse of migration-enthroned sources); the reuse pool is now routine; rollback deletes zero sources. THE CIRCLE, SEVENTH TIME — FIRST DOUBLE ANCHOR ON ONE PAGE: this poem points up to the very same juan-188 sheet V115 already reuses; here the second anchor pair on that sheet (==[[寄李儋元錫]]== / {{:寄李儋元錫}}, exactly once, asserted), on the same 63/64 transclusion skeleton with zero body tokens (five needles asserted). SINGLE-FRAME LINEAGE: one collation frame (春愁{{另|黯黯|忽忽}}獨成眠 — asserted); V018 stored the first branch and strip-and-split is byte-identical to all eight stored lines; registered, not adjudicated. LIUWANG ACROSS NINE SCROLLS: the Tongjian speaks of displaced people in nine scrolls and the histories six times (ledgered); in 貞元 2 Qu Huan governs Chen-Xu frugally and within years 流亡復業 (window, quoted, only that segment dated — in the histories flight-and-return is a governance score; in the poem the same word is a magistrate''s shame: 邑有流亡愧俸錢) — coordinates side by side, never glued; 西樓 1/25/1/1 stays put. A SENDING-TITLE WITH ADDRESSEES (contrast with V115''s addressee-less sending): both names sit in the title, and each carries faces on other volume title-anchors (李儋 2/10/0/0; 元錫 2/6/0/0 — one pair quoted from juan-189, the rest ledgered; 楊凌 0/4 trailing name); gift/farewell/sending/reply titles are never merged into one friends'' directory. Cross-pointed, never reopened: V115 [V115], V112 [V112], V113 [V113], V110 [V110], V114 [V114]. Person node PENDING since V018. Body use-ceiling sixty-fourth. KNOWN zero honestly recorded (seventy-second instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 116);
COMMIT;
