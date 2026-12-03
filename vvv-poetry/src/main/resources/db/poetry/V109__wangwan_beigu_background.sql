-- V109：《次北固山下》(work-t300-052·王灣) 四层背景（阶段 D 第 90 首·整本异文在注·底本回环·名句入史面）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V108 已执行
--       （work-t300-052 与其 text-work-t300-052-ws 八行（version_code=ws-raw——V018 立此诗走**页面路**：
--       页源 source-ws-t300-052 已 V018 立（复用零新建）；**本迁移恰一枚补立** source-quantangshi-115
--       （既往零域——单源补立第十六例：V104 页源补立同族而此为**卷源补立**——edition 字段记快照卷面为
--       transclusion 骨架）；claim-t300-052-text 之 KNOWN 句读式「客路青山外，……歸雁洛陽邊。」在册
--       零重开不碰（正文第二引第五十七例）；person-tang-wang-wan（V018 立——PENDING 照登零重开）；
--       source-zizhi-tongjian-events（V015 立——复用上元元年北固两面）；V049 秦中页河嶽题异 ref 面在册
--       零重开只对照；判例在册句（V018 009/047 句读式、045/028/036/037/189/048 句读式、V077 梨花段与
--       金昌緒诸面、V101–V108 诸面、V015 本紀馬嵬段、类目针 V053/V076/V090/V092/V095——只对照不重开）。
--
-- 数据源（可复现）：emit_v109.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/次北固山下.txt（<poem> 主文四联面+{{*| 江南意整本别本面+↑全唐詩·卷115 上指面——三面对入引）
--   +全唐詩快照卷115（小传面+收录锚对+{{注|一作祖詠詩面——骨架账 24/24+本体零枚断言）
--   +通鑑 tj-221（上元元年北固兵場/疑兵瓜洲面——window 上元断言）+选本 json（第 052 首）
--   +V018 存储面重建（存储两两相连==json 四段+主文拆半==存储断言）+fetch.log（卷115 在册恰一行）
--   +负证（王灣 qts5/tj0/hist0/ws1·联句 qts恰一/ws恰两见·江南意与异本五句 qts全零·北固 qts2/tj2/hist1/
--   ws2·兵场面各恰一·装置闭域 41/76/26/313 与 51/56/8·河嶽引页 3 页闭域）+既有迁移引文域逐句查重——
--   在册零重开、复用两源在册前提全部生成时断言。**系年第八十四次判决**：本诗零窗口立年——通鑑面自有年
--   （上元元年），诗不借——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 6 组逐字引用（SCENE 江南意整本面；CITY 上指面+收录锚对；
--   WORLD 小传面+通鑑两面；PERSON 一作祖詠詩面）+ 恰一枚补立 source-quantangshi-115（骨架性质入
--   edition）+ 8 background_line（八句律诗 **2/2/2/2**：scene→1,2 city→3,4 world→5,6 person→7,8，
--   绑 text-work-t300-052-ws 的 8 行）+ 不碰 poetry_text_line。
-- 不做：**不新建诗源页**（ws-052 复用）；**不铸 time.span、不写 event.name、不挂 written_during、
--   零 poetry_relation 行**——见下；**不裁决江南意/次北固山下谁是原本**——见下；**不引页主文八句**
--   （V018 句读式在册零重开——本迁移引注面/锚面/传面不引正文）。
--
-- 诚实边界（这首的边界是「正文归 V018，这首自己只剩三面：注面、锚面、传面」）：
--   * **两本并存不裁决**：江南意/次北固山下——河嶽/选本各收一本，照登两本断言，不判孰原孰衍；
--   * **骨架源照登不升格**：卷源补立但 edition 明记其为 transclusion 骨架——骨架也是源，引用只引锚面；
--   * **回环不无中生有**：页指卷、卷引页的环如实登——环不是证据链，是版本学的地形；
--   * **楷式语照登**：張說題政事堂语出集部小传——照登标源，不引为本事；
--   * **通鑑两面不坐实诗的江面**：兵场坐标与诗坐标并立不胶合；
--   * KNOWN 零如实记录（第六十五例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V108
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 108，不含 109
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-052-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-052','source-zizhi-tongjian-events');
--                                                                       -- 各恰一行（既有——复用）
--   SELECT id FROM poetry_source WHERE id='source-quantangshi-115';     -- 空（本迁移补立）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-052-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-052-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-052';                                  -- 8（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-052-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-052-%';  -- 6
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-052'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-052';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-052-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V109_rollback.sql（按 id 全枚举删除；**只删一枚 source**——source-quantangshi-115 系
--   本迁移补立；ws-t300-052/tongjian-events 系 V018/V015 所立——绝不删；
--   work-t300-052 本体及其 text_line 是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：恰一枚补立（卷源——快照卷115 为 transclusion 骨架，edition 照登） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-quantangshi-115' AS id, '全唐詩·卷115（維基文庫卷页——快照内为 transclusion 骨架）' AS title, NULL AS author, '全唐詩卷一百十五（维基文库卷页；快照 vol115.txt 1994 chars——24 个===标题锚+24 个{{: 收录锚，诗文本体零枚：卷面即骨架断言见 emit_v109.py 生成段）' AS edition, 'https://zh.wikisource.org/wiki/全唐詩/卷115' AS url, '维基文库《全唐詩》卷页，公有领域。本行由 emit_v109.py 对 /tmp/src-dl 快照逐字定位（fetch 在册恰一行断言）。V018 立本诗走页面路未立此卷源——本迁移补立承载**收录锚对面+卷内小传面+一作祖詠詩注面**；页↔卷回环如实登记（edition 记骨架性质）。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'POETRY_COLLECTION_VOL' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-052-scene' AS id, 'BACKGROUND' AS entity_type, '052-scene' AS slug, '眼前：页注里抄着整首另一本' AS title, '四层处境背景（阶段 D 第 90 首·八句律诗 **2/2/2/2**）；史实句均有逐字引证；**整本异文在注（判例）**：页 {{*| 注整抄《河嶽英靈集》题作《江南意》整首别本（六句异+全联同——海日生殘夜联页内恰两见断言；异本句全 qts 零面断言——整本只活在页注里；江南意qts0/tj0/hist0）——异文谱系三层各有一判例（V099 裸面/V105 他书引诗/此整本页注）；主文拆半==存储八行断言（注不入存储）；**底本回环（判例）**：页注上指↑全唐詩·卷115 恰一入引+卷115 fetch 在册恰一行+快照卷115 为 24/24 锚骨架（本体词零枚断言——{{:次北固山下}}指回的就是这张页）——断链谱系的反面：链不断但链两头是同一张纸；source-quantangshi-115 补立（单源补立第十六例）；**名句入史面**：小传自引「海日生殘夜，江春入舊年」當時稱最令爲楷式入引（引句式「…江春入舊年」之句全 qts 恰一只在小传）；**兵场北固**：通鑑上元元年辟北固為兵場+設疑兵於瓜洲入引（window 上元·各恰一·只立该段纪年）——诗里潮平一帆，史里插木塞江，坐标对照不坐实（北固 qts2/tj2/hist1/ws2；京口 tj5/潤州 tj44/hist8 只登账）；系年第八十四次判决·零铸造不变量；**传面在集部**：王灣 qts恰5/tj0/hist0——正史无传，小传面恰一枚在全唐詩卷内（入引）——V098/V102 谱系；一作注在他诗（觀搊箏恰一入引——疑词不在此诗；{{注|一作 8 卷闭域登账）；本诗卷侧无一作疑面（疑面=题异归 SCENE）；署名 PENDING 照登零重开；正文第二引第五十七例零重开；KNOWN 零如实记录第六十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-052-city' AS id, 'BACKGROUND' AS entity_type, '052-city' AS slug, '这座城：底本卷指回来的就是这张页' AS title, '四层处境背景（阶段 D 第 90 首·八句律诗 **2/2/2/2**）；史实句均有逐字引证；**整本异文在注（判例）**：页 {{*| 注整抄《河嶽英靈集》题作《江南意》整首别本（六句异+全联同——海日生殘夜联页内恰两见断言；异本句全 qts 零面断言——整本只活在页注里；江南意qts0/tj0/hist0）——异文谱系三层各有一判例（V099 裸面/V105 他书引诗/此整本页注）；主文拆半==存储八行断言（注不入存储）；**底本回环（判例）**：页注上指↑全唐詩·卷115 恰一入引+卷115 fetch 在册恰一行+快照卷115 为 24/24 锚骨架（本体词零枚断言——{{:次北固山下}}指回的就是这张页）——断链谱系的反面：链不断但链两头是同一张纸；source-quantangshi-115 补立（单源补立第十六例）；**名句入史面**：小传自引「海日生殘夜，江春入舊年」當時稱最令爲楷式入引（引句式「…江春入舊年」之句全 qts 恰一只在小传）；**兵场北固**：通鑑上元元年辟北固為兵場+設疑兵於瓜洲入引（window 上元·各恰一·只立该段纪年）——诗里潮平一帆，史里插木塞江，坐标对照不坐实（北固 qts2/tj2/hist1/ws2；京口 tj5/潤州 tj44/hist8 只登账）；系年第八十四次判决·零铸造不变量；**传面在集部**：王灣 qts恰5/tj0/hist0——正史无传，小传面恰一枚在全唐詩卷内（入引）——V098/V102 谱系；一作注在他诗（觀搊箏恰一入引——疑词不在此诗；{{注|一作 8 卷闭域登账）；本诗卷侧无一作疑面（疑面=题异归 SCENE）；署名 PENDING 照登零重开；正文第二引第五十七例零重开；KNOWN 零如实记录第六十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-052-world' AS id, 'BACKGROUND' AS entity_type, '052-world' AS slug, '这个天下：诗里的山，史里是兵场' AS title, '四层处境背景（阶段 D 第 90 首·八句律诗 **2/2/2/2**）；史实句均有逐字引证；**整本异文在注（判例）**：页 {{*| 注整抄《河嶽英靈集》题作《江南意》整首别本（六句异+全联同——海日生殘夜联页内恰两见断言；异本句全 qts 零面断言——整本只活在页注里；江南意qts0/tj0/hist0）——异文谱系三层各有一判例（V099 裸面/V105 他书引诗/此整本页注）；主文拆半==存储八行断言（注不入存储）；**底本回环（判例）**：页注上指↑全唐詩·卷115 恰一入引+卷115 fetch 在册恰一行+快照卷115 为 24/24 锚骨架（本体词零枚断言——{{:次北固山下}}指回的就是这张页）——断链谱系的反面：链不断但链两头是同一张纸；source-quantangshi-115 补立（单源补立第十六例）；**名句入史面**：小传自引「海日生殘夜，江春入舊年」當時稱最令爲楷式入引（引句式「…江春入舊年」之句全 qts 恰一只在小传）；**兵场北固**：通鑑上元元年辟北固為兵場+設疑兵於瓜洲入引（window 上元·各恰一·只立该段纪年）——诗里潮平一帆，史里插木塞江，坐标对照不坐实（北固 qts2/tj2/hist1/ws2；京口 tj5/潤州 tj44/hist8 只登账）；系年第八十四次判决·零铸造不变量；**传面在集部**：王灣 qts恰5/tj0/hist0——正史无传，小传面恰一枚在全唐詩卷内（入引）——V098/V102 谱系；一作注在他诗（觀搊箏恰一入引——疑词不在此诗；{{注|一作 8 卷闭域登账）；本诗卷侧无一作疑面（疑面=题异归 SCENE）；署名 PENDING 照登零重开；正文第二引第五十七例零重开；KNOWN 零如实记录第六十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-052-person' AS id, 'BACKGROUND' AS entity_type, '052-person' AS slug, '这个人：正史没他的传，选本替他写了' AS title, '四层处境背景（阶段 D 第 90 首·八句律诗 **2/2/2/2**）；史实句均有逐字引证；**整本异文在注（判例）**：页 {{*| 注整抄《河嶽英靈集》题作《江南意》整首别本（六句异+全联同——海日生殘夜联页内恰两见断言；异本句全 qts 零面断言——整本只活在页注里；江南意qts0/tj0/hist0）——异文谱系三层各有一判例（V099 裸面/V105 他书引诗/此整本页注）；主文拆半==存储八行断言（注不入存储）；**底本回环（判例）**：页注上指↑全唐詩·卷115 恰一入引+卷115 fetch 在册恰一行+快照卷115 为 24/24 锚骨架（本体词零枚断言——{{:次北固山下}}指回的就是这张页）——断链谱系的反面：链不断但链两头是同一张纸；source-quantangshi-115 补立（单源补立第十六例）；**名句入史面**：小传自引「海日生殘夜，江春入舊年」當時稱最令爲楷式入引（引句式「…江春入舊年」之句全 qts 恰一只在小传）；**兵场北固**：通鑑上元元年辟北固為兵場+設疑兵於瓜洲入引（window 上元·各恰一·只立该段纪年）——诗里潮平一帆，史里插木塞江，坐标对照不坐实（北固 qts2/tj2/hist1/ws2；京口 tj5/潤州 tj44/hist8 只登账）；系年第八十四次判决·零铸造不变量；**传面在集部**：王灣 qts恰5/tj0/hist0——正史无传，小传面恰一枚在全唐詩卷内（入引）——V098/V102 谱系；一作注在他诗（觀搊箏恰一入引——疑词不在此诗；{{注|一作 8 卷闭域登账）；本诗卷侧无一作疑面（疑面=题异归 SCENE）；署名 PENDING 照登零重开；正文第二引第五十七例零重开；KNOWN 零如实记录第六十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-052-scene' AS id, 'bg-052-scene' AS subject_id, 'context' AS property_key, '整本异文在注判例：{{*| 注整抄河嶽英靈集题作江南意别本入引断言（题行+整首）；六句异+全联同（页内恰两见断言）；异本句全 qts 零面断言（五句各零——整本只活在页注里）；江南意 qts0/tj0/hist0；异文谱系续枚（V099 裸面/V105 他书引诗/此整本页注）；主文拆半==存储八行断言（注不入存储）；正文第二引第五十七例（V018 句读式在册零重开）；八句律诗 2/2/2/2' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-052-city' AS id, 'bg-052-city' AS subject_id, 'context' AS property_key, '底本回环判例：页注上指锚恰一入引断言；卷115 fetch 在册恰一行断言+快照卷115 为骨架断言（24/24 锚+本体词零枚——{{: 锚指回本页）——链两头同一张纸；source-quantangshi-115 补立（既往零域——单源补立第十六例）；卷面闭域 51/56/8+页装置 41/76/26/313 只登账断言（千家詩五迁移已引只对照）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-052-world' AS id, 'bg-052-world' AS subject_id, 'context' AS property_key, '名句入史面：小传引联句入引断言（引句式「…江春入舊年」之句全 qts 恰一只在小传——页内另两见归 SCENE）；通鑑上元元年两面入引（兵場/插木/疑兵瓜洲——window 上元·各恰一·只立该段纪年）；北固 qts2/tj2/hist1/ws2 两世坐标账断言；京口 tj5/潤州 tj44/hist8 只登账；坐标对照不坐实断言；系年第八十四次判决·零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-052-person' AS id, 'bg-052-person' AS subject_id, 'context' AS property_key, '传面在集部判例：王灣 qts恰5/tj0/hist0/ws恰一断言（正史零面）；卷内小传面入引断言（集部自传——V098/V102 谱系·连名句品评都在集部）；一作注在他诗（觀搊箏一作祖詠詩恰一入引——疑词不在此诗断言+{{注|一作 8 卷闭域登账）；本诗卷侧无一作疑面断言（疑面=题异归 SCENE）；署名 PENDING 照登零重开；KNOWN 零如实记录第六十五例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-052-scene' AS subject_id, 'context' AS property_key, 'claim-bg-052-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-052-city' AS subject_id, 'context' AS property_key, 'claim-bg-052-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-052-world' AS subject_id, 'context' AS property_key, 'claim-bg-052-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-052-person' AS subject_id, 'context' AS property_key, 'claim-bg-052-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-052-scene' AS id, 'work-t300-052' AS work_id, 'SCENE' AS layer, '**整本异文在注（判例）**：页 {{*| 注整抄《河嶽英靈集》题作《江南意》的**整首别本**——题行+十句入引断言；六句与主文异（潮平兩岸**失**/風正**數**帆懸 vs 闊/一）+全联同（海日生殘夜，江春入舊年页内**恰两见**断言）；异本句全 qts **零面**断言（南國多新意/東行伺早天/潮平兩岸失/風正數帆懸/從來觀氣象各零——**整本只活在页注里**）；江南意 qts0/tj0/hist0 题面零面断言。异文谱系续枚：V099 裸面变体/V105 異句在他书引诗里/**本迁移 整本在页注里**——异文的三个层级各有一判例。<poem> 主文面与注面分离断言（存储八行==主文拆半——注不入存储）；V018 句读式在册零重开不碰——**正文第二引第五十七例**。八句律诗形制 **2/2/2/2**' AS body_text, 'PRIMARY' AS audience, 'claim-bg-052-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-052-city' AS id, 'work-t300-052' AS work_id, 'CITY' AS layer, '**底本回环（判例）**：页注上指「↑ [[全唐詩/卷115#…|全唐詩·卷115]]」恰一入引断言；卷115 在册（fetch 恰一行 1994 chars 断言）——但快照里的卷115 是 **transclusion 骨架**：24 个 === 锚+24 个 {{: 收录锚断言，诗文本体**零枚**断言（客路/綠水/潮平/歸雁 卷内全零）——而 {{:次北固山下}} 指回的就是这张页。**页指卷、卷引页**：底本与选本在同一快照里互为镜像——断链谱系的反面：链不断，但链两头是同一张纸。本源**补立**（source-quantangshi-115 既往零域——单源补立第十六例；edition 字段记骨架性质）。卷面装置闭域只登账：noauthor 空欄 51 卷/75%+Collection 56 卷/{{注|一作 8 卷；页装置账：{{*| 41 页/五言律詩 76 页/千家詩 26 页（V053/V076/V090/V092/V095 已引在先只对照）/唐朝作品 313 页' AS body_text, 'JUNIOR' AS audience, 'claim-bg-052-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-052-world' AS id, 'work-t300-052' AS work_id, 'WORLD' AS layer, '**名句入史面 + 兵场北固**：全唐詩卷115 小传自己引「其『海日生殘夜，江春入舊年』之句，當時稱最。張說手題於政事堂…令爲楷式」入引断言——引句式「海日生殘夜，江春入舊年」之句全 qts **恰一**（只在小传）断言：诗在选本的当代就被品为楷式，**传里带着诗**。通鑑上元元年入引：「李峘辟北固為兵場，插木以塞江口」+「設疑兵於瓜洲」（劉展之乱——window 上元断言·各恰一断言·只立该段纪年）：同一座北固山，诗里潮平一帆，史里插木塞江、疑火满洲——**两世坐标对照不坐实**：诗的江面不是通鑑那一行的注脚。词账：北固 qts2/tj2/hist1/ws2 断言；京口 tj5/潤州 tj44/hist8 大词只登账断言。系年第八十四次判决：本诗零窗口立年——**零铸造不变量**（通鑑面自有年，诗不借）' AS body_text, 'SENIOR' AS audience, 'claim-bg-052-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-052-person' AS id, 'work-t300-052' AS work_id, 'PERSON' AS layer, '**传面在集部（判例·V098/V102 谱系）**：王灣词账 qts恰5/tj全零/hist全零/ws恰一断言——**正史无传面**；其传记面恰一枚在**全唐詩卷内小传**（洛陽人，登先天進士第…終洛陽尉——集部自传的）入引断言：人在集部有脸、在史部无脸——与 V102（名在集部史面全零）同族而更进一步：这里连**名句品评**都在集部传里。卷内一作注在他诗：《觀搊箏》{{注|一作祖詠詩}}恰一入引断言（{{注|一作 8 卷闭域只登账）——本诗在卷侧**无一作疑面**，它的疑面是题异（河嶽题江南意——归 SCENE 层）。署名 person-tang-wang-wan V018 已立 PENDING 照登零重开断言。KNOWN 零如实记录第六十五例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-052-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 江南意整本面；CITY 上指面+收录锚对；WORLD 小传面+兵场两面；PERSON 一作面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-052-scene' AS claim_id, 'source-ws-t300-052' AS source_id, '页 {{*| 注整抄面（河嶽英靈集題作江南意——题行+整首别本；六句异+全联同账与异本 qts 零面断言在生成段；V049 秦中页题异 ref 面已引在先零重开只对照；页源 V018 已立——复用零新建）' AS locator, '{{*|《河嶽英靈集》題作《江南意》，詩云：
南國多新意，東行伺早天。
潮平兩岸失，風正數帆懸。
海日生殘夜，江春入舊年。
從來觀氣象，惟向此中偏。}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-052-city' AS claim_id, 'source-ws-t300-052' AS source_id, '页注上指锚面（↑[[全唐詩/卷115#次北固山下|全唐詩·卷115]]——底本回环的页侧一半恰一断言；75% 页级评级在册只对照；装置闭域账见生成段）' AS locator, '| notes    = {{Textquality|75%}}↑ [[全唐詩/卷115#次北固山下|全唐詩·卷115]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-052-city' AS claim_id, 'source-quantangshi-115' AS source_id, 'vol115 本诗收录锚对（=== 标题锚+{{: 收录锚——骨架判例硬面：卷面 24/24 锚+本体零枚断言在生成段；{{: 锚指回的就是 SCENE/CITY 引的那张页——链两头同一张纸；本源本迁移补立——edition 记骨架性质）' AS locator, '=== [[次北固山下]] ===
{{:次北固山下}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-052-world' AS claim_id, 'source-quantangshi-115' AS source_id, 'vol115 王灣小传面（洛陽人…登先天進士第…其「海日生殘夜，江春入舊年」之句當時稱最…令爲楷式——名句入史面恰一断言在生成段；集部传照登+史部零面对照见 PERSON 层）' AS locator, '== 王灣 ==
王灣，洛陽人，登先天進士第。開元初，爲滎陽主簿。馬懷素請校正羣籍，召學涉之士，分部譔次，灣在選，中祕書罷譔。又與陸紹伯等同校麗正院書，終洛陽尉。灣詞翰早著，其「海日生殘夜，江春入舊年」之句，當時稱最。張說手題於政事堂，每示能文，令爲楷式。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-052-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑上元元年 劉展之乱北固两面（辟北固為兵場插木塞江口+設疑兵於瓜洲——window 上元断言·只立该段纪年；与诗的潮平一帆只作坐标对照不坐实断言；本源 V015 已立——复用零新建）' AS locator, '李峘辟北固為兵場，插木以塞江口。展軍於白沙，設疑兵於瓜洲' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-052-person' AS claim_id, 'source-quantangshi-115' AS source_id, 'vol115 觀搊箏 {{注|一作祖詠詩}} 面（卷内一作注在他诗——疑词不在此诗判例恰一断言；{{注|一作 8 卷闭域只登账断言见生成段；本诗署名 PENDING 照登见生成段）' AS locator, '=== [[觀搊箏]] ===
{{注|一作祖詠詩}}' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（八句律诗 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-052-scene' AS background_id, 'text-work-t300-052-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-052-scene' AS background_id, 'text-work-t300-052-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-052-city' AS background_id, 'text-work-t300-052-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-052-city' AS background_id, 'text-work-t300-052-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-052-world' AS background_id, 'text-work-t300-052-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-052-world' AS background_id, 'text-work-t300-052-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-052-person' AS background_id, 'text-work-t300-052-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-052-person' AS background_id, 'text-work-t300-052-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 109, 'The "Mooring Below Beigu Mountain" (work-t300-052, Wang Wan) background layers (stage-D poem 90; regulated octave, bgline 2/2/2/2). Dating verdict eighty-fourth: zero windows for the poem — the Tongjian face carries its own year (上元 1), the poem borrows none — zero minting. A WHOLE ALTERNATE TEXT INSIDE A NOTE (precedent): the page''s star-note copies the complete River-岳 version titled 江南意 — six lines differ from the anthology text, one couplet (海日生殘夜，江春入舊年) is identical and appears exactly twice on the page; every alternate-only line has ZERO faces in the whole quantangshi — this whole poem lives only in a page note. Third tier of the variant genealogy: bare variant (V099), variant-line inside another book''s quotation (V105), whole alternate inside the page note (this). THE SOURCE-LOOP (precedent): the page points upward to 全唐詩 juan-115, and juan-115 IS in the fetch log (one line, 1994 chars) — but in the snapshot juan-115 is a transclusion skeleton: 24 title anchors, 24 {{: includes, zero poem body; the include 指向 back is this very page. The chain is unbroken, and both ends of the chain are the same sheet. The volume source is enthroned here (sixteenth single-source enthronement). THE FAMOUS LINE ENTERS THE RECORD: juan-115''s own mini-bio quotes 其「海日生殘夜…」之句當時稱最，張說手題於政事堂…令爲楷式 — that couplet appears exactly once in all of quantangshi, inside the biography: the collection canonized the line while claiming to merely collect it. WORLD: the same mountain in 上元 1 Tongjian — Li Huan made Beigu a battlefield, drove timbers to block the river, decoy fires at Guazhou (window, each exactly one, only that segment dated): the poem''s single sail hanging in level tide versus history''s timber-blocked channel — coordinates side by side, never glued. PERSON: Wang Wan has exactly five faces — all in the collection, zero in both histories and the Tongjian; his biography is one of the collection''s own volume-head mini-bios (V098/V102 lineage), and even the famous-line verdict lives there. The volume''s one 一作 note points at a different poem (觀搊箏 ascribed alternatively to Zu Yong) — this poem carries no signature doubt on the volume side; its doubt-face is the alternate title (SCENE). Person node PENDING since V018. Body use-ceiling fifty-seventh. KNOWN zero honestly recorded (sixty-fifth instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 109);
COMMIT;
