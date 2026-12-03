-- V102：秦韜玉《貧女》(work-t300-189) 四层背景（阶段 D 第 83 首·有标校记取首读拆半判例·断链如实第二例）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V101 已执行
--       （work-t300-189 与其 text-work-t300-189-ws 八行（version_code=ws-raw——V018 立此诗走**页面路**：
--       source-ws-t300-189（V018 立·本页）与八行同立；存储八行=页面 <poem> 校记取首读拆半行**逐字全同**
--       断言=选本 json 四段两两相连断言（生成时硬断言）；claim-t300-189-text 之 KNOWN 句读式「蓬門未識綺羅
--       香，……爲他人作嫁衣裳。」在册零重开不碰；source-zizhi-tongjian-events（V015 立——复用乾寧時世面）
--       既有；**source-quantangshi-018 未立——本迁移恰新建一枚**；person-tang-qin-taoyu（V018 挂名 LIKELY
--       ——页面 author 行断言照 V018）；判例在册句（V018 诸首句读式含本诗、V015 本紀馬嵬段、V016/V031/
--       V038 传面名位圈、V041 两面、V047 三面、V065 綠珠怨面、V076 王之渙编者附记面、V081「蓬門」邻引计数面、
--       V087、V089 輪臺城頭面、V090–V101 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v102.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/貧女_秦韜玉_.txt（<poem> 四联标点面含 {{另|偏|纖}} 恰一断言·页头 from=全唐詩/卷670 断链声称面·
--   页尾 {{詩|唐七律人}} 诗谱线 6 页闭域恰一·本页类目零行断言）+全唐詩快照卷018（橫吹曲辭·紫騮馬同题锚×4
--   取相连三首恰一块断言——恰新建源之本）+选本 json（第 189 首）+V018 存储面重建（八行=页面取首读拆半逐字
--   全同=json 四段断言）+fetch.log（卷018 在册行断言·**670 零行断言**——断链凭证）+通鑑 75 卷（乾寧「民間
--   訛言時世將變…時至我自為之」面 window 乾寧断言；「時世」恰一·秦韜玉零面断言）+全唐詩负证（壓金線/良媒/
--   嫁衣裳全零·綺羅 15·偏巧/纖巧零面断言）+既有迁移引文域逐句查重——在册零重开、复用源在册前提全部生成时
--   断言。**系年第七十七次判决**：本诗零窗口立年——作者通鑑零面无身历可系——零铸造不变量——不主张本诗作于
--   任何年。
--
-- 做：4 BACKGROUND content/claim/background + 4 组逐字引用（SCENE 页面校记原面；CITY 页头+页尾；WORLD 通鑑
--   乾寧時世面；PERSON vol018 三首相连块）+ 8 background_line（七律八行 **2/2/2/2**：scene→1,2 city→3,4
--   world→5,6 person→7,8，绑 text-work-t300-189-ws 的 8 行）+ **恰一枚新建 source**
--   （source-quantangshi-018）+ 不碰 poetry_text_line。
-- 不做：**不新建其余 source**（audit 断言恰一枚、回滚恰删此枚；ws-t300-189/tongjian-events 绝不删）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「底本不在快照、意象不在史部、人在集部不在史部、校记标了就照标注走」）：
--   * **断链如实**：V018 自引的底本卷670 不在 12-03 快照——底本声称照登、不可再核如实说，不假补不他引；
--   * **校记取首读是重演 V018 的账**，不是我们裁决偏/纖优劣——两读都在标记里照登（{{另|偏|纖}} 原面入引）；
--   * **词面对照不混账**：通鑑「時世將變」是世运语，诗「時世儉梳妝」是妆饰语——引它是给「時世」一词立
--     史面坐标，不是说这首诗写越昌事；
--   * **意象负账**：本诗语汇在史部全零——找不到史事就直说找不到，不硬配；
--   * **「两传零面/通鑑零面」严格限于本地快照**——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第五十八例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V101
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 101，不含 102
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-189-%';             -- 空
--   SELECT id FROM poetry_source WHERE id='source-quantangshi-018';     -- 空（一枚新建）
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-189','source-zizhi-tongjian-events');
--                                                                        -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-189-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-189-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-189';                                  -- 8（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-189-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id='source-quantangshi-018';  -- 恰 1（本迁移新建）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-189'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-189';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-189-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V102_rollback.sql（按 id 全枚举删除；**恰删 source-quantangshi-018 一枚**——本迁移唯一
--   新建；ws-t300-189 系 V018 所立、tongjian-events 系 V015 所立——绝不删；
--   work-t300-189 本体与其 text_line 8 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：恰新建一枚（页面路之作者集部面补立——vol018 乐府源） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-quantangshi-018' AS id, '《全唐詩》全唐詩/卷018（维基文库录入本）' AS title, NULL AS author, '全唐詩/卷018（维基文库《全唐詩》录入本）' AS edition, 'https://zh.wikisource.org/wiki/全唐詩/卷018' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v102.py 对 /tmp/src-dl 快照逐字定位。此诗正文走页面路（source-ws-t300-189 与八行同立），本卷源承载的不是本诗而是**作者面**：秦韜玉页面之外在快照中的唯一面即本卷乐府《橫吹曲辭·紫騮馬》——vol018 同题锚×4（断言），本行入引取李白/李益/秦韜玉相连三首恰一块（三手同题相竞）。卷头 {{Textquality 无标注照登与否不在断言内。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-189-scene' AS id, 'BACKGROUND' AS entity_type, '189-scene' AS slug, '眼前：八行与一枚标注了的校记' AS title, '四层处境背景（阶段 D 第 83 首·七律八行 **2/2/2/2**——V096 八行先例）；史实句均有逐字引证；**存储即页面取首读拆半面（判例第一枚）**：页面 {{另|偏|纖}} 校记恰一（ws 全快照恰一断言）取首读（偏）后按句末标点拆半行=存储八行逐字全同断言·页面四联=json 四段断言——V018 遇有标校记即取标注首读，账在面里可机器重演（V096/V097 标记面谱系回接·V099/V101 零校记裸面判例的对照面）；**底本断链如实第二例**：页 from 与 V018 同声称底本全唐詩/卷670，而快照无 vol670（缺卷断言+fetch 670 零行断言）——V018 自引底本不可再核如实登记不假补（V101 vol696 同型之加强例）；形制闭域账（75% 页 162/唐朝作品 313/{{詩| 6 页闭域·唐七律人恰一/无类目页 19 页闭域·from 空格样式3 页闭域断言——类目有无皆不升格 V048）；**意象自足+词面对照**（壓金線/良媒/嫁衣裳 qts/tj/hist全零断言·綺羅 qts15/tj0 拆账·蓬門两页拆账——意象不在史部不硬找；通鑑「時世」恰一面入引 window 乾寧断言·只立该段纪年——史面世运≠诗面时世妆·词面对照不混账断言）；**系年第七十七次判决**（本诗零窗口立年——作者通鑑零面无身历可系——零铸造不变量）；**名在集部而史面全零（谱系第六制）**（秦韜玉 tj0/hist0 断言——有名无传 V098/有名无史 V100/有史无传 V101 之外第三角：连入史以职亦无；页面之外恰一面上榜 vol018 乐府《橫吹曲辭·紫騮馬》——恰新建一枚 source-quantangshi-018 承载（同题锚×4 取相连三首恰一块断言——三手同题相竞）·qts1/ws1 拆账）；正文第二引第五十例零重开；KNOWN 零如实记录第五十八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-189-city' AS id, 'BACKGROUND' AS entity_type, '189-city' AS slug, '这座城：页声称的底本不在快照里' AS title, '四层处境背景（阶段 D 第 83 首·七律八行 **2/2/2/2**——V096 八行先例）；史实句均有逐字引证；**存储即页面取首读拆半面（判例第一枚）**：页面 {{另|偏|纖}} 校记恰一（ws 全快照恰一断言）取首读（偏）后按句末标点拆半行=存储八行逐字全同断言·页面四联=json 四段断言——V018 遇有标校记即取标注首读，账在面里可机器重演（V096/V097 标记面谱系回接·V099/V101 零校记裸面判例的对照面）；**底本断链如实第二例**：页 from 与 V018 同声称底本全唐詩/卷670，而快照无 vol670（缺卷断言+fetch 670 零行断言）——V018 自引底本不可再核如实登记不假补（V101 vol696 同型之加强例）；形制闭域账（75% 页 162/唐朝作品 313/{{詩| 6 页闭域·唐七律人恰一/无类目页 19 页闭域·from 空格样式3 页闭域断言——类目有无皆不升格 V048）；**意象自足+词面对照**（壓金線/良媒/嫁衣裳 qts/tj/hist全零断言·綺羅 qts15/tj0 拆账·蓬門两页拆账——意象不在史部不硬找；通鑑「時世」恰一面入引 window 乾寧断言·只立该段纪年——史面世运≠诗面时世妆·词面对照不混账断言）；**系年第七十七次判决**（本诗零窗口立年——作者通鑑零面无身历可系——零铸造不变量）；**名在集部而史面全零（谱系第六制）**（秦韜玉 tj0/hist0 断言——有名无传 V098/有名无史 V100/有史无传 V101 之外第三角：连入史以职亦无；页面之外恰一面上榜 vol018 乐府《橫吹曲辭·紫騮馬》——恰新建一枚 source-quantangshi-018 承载（同题锚×4 取相连三首恰一块断言——三手同题相竞）·qts1/ws1 拆账）；正文第二引第五十例零重开；KNOWN 零如实记录第五十八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-189-world' AS id, 'BACKGROUND' AS entity_type, '189-world' AS slug, '这个天下：意象自足，时世有词' AS title, '四层处境背景（阶段 D 第 83 首·七律八行 **2/2/2/2**——V096 八行先例）；史实句均有逐字引证；**存储即页面取首读拆半面（判例第一枚）**：页面 {{另|偏|纖}} 校记恰一（ws 全快照恰一断言）取首读（偏）后按句末标点拆半行=存储八行逐字全同断言·页面四联=json 四段断言——V018 遇有标校记即取标注首读，账在面里可机器重演（V096/V097 标记面谱系回接·V099/V101 零校记裸面判例的对照面）；**底本断链如实第二例**：页 from 与 V018 同声称底本全唐詩/卷670，而快照无 vol670（缺卷断言+fetch 670 零行断言）——V018 自引底本不可再核如实登记不假补（V101 vol696 同型之加强例）；形制闭域账（75% 页 162/唐朝作品 313/{{詩| 6 页闭域·唐七律人恰一/无类目页 19 页闭域·from 空格样式3 页闭域断言——类目有无皆不升格 V048）；**意象自足+词面对照**（壓金線/良媒/嫁衣裳 qts/tj/hist全零断言·綺羅 qts15/tj0 拆账·蓬門两页拆账——意象不在史部不硬找；通鑑「時世」恰一面入引 window 乾寧断言·只立该段纪年——史面世运≠诗面时世妆·词面对照不混账断言）；**系年第七十七次判决**（本诗零窗口立年——作者通鑑零面无身历可系——零铸造不变量）；**名在集部而史面全零（谱系第六制）**（秦韜玉 tj0/hist0 断言——有名无传 V098/有名无史 V100/有史无传 V101 之外第三角：连入史以职亦无；页面之外恰一面上榜 vol018 乐府《橫吹曲辭·紫騮馬》——恰新建一枚 source-quantangshi-018 承载（同题锚×4 取相连三首恰一块断言——三手同题相竞）·qts1/ws1 拆账）；正文第二引第五十例零重开；KNOWN 零如实记录第五十八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-189-person' AS id, 'BACKGROUND' AS entity_type, '189-person' AS slug, '这个人：传与通鉴都没有他' AS title, '四层处境背景（阶段 D 第 83 首·七律八行 **2/2/2/2**——V096 八行先例）；史实句均有逐字引证；**存储即页面取首读拆半面（判例第一枚）**：页面 {{另|偏|纖}} 校记恰一（ws 全快照恰一断言）取首读（偏）后按句末标点拆半行=存储八行逐字全同断言·页面四联=json 四段断言——V018 遇有标校记即取标注首读，账在面里可机器重演（V096/V097 标记面谱系回接·V099/V101 零校记裸面判例的对照面）；**底本断链如实第二例**：页 from 与 V018 同声称底本全唐詩/卷670，而快照无 vol670（缺卷断言+fetch 670 零行断言）——V018 自引底本不可再核如实登记不假补（V101 vol696 同型之加强例）；形制闭域账（75% 页 162/唐朝作品 313/{{詩| 6 页闭域·唐七律人恰一/无类目页 19 页闭域·from 空格样式3 页闭域断言——类目有无皆不升格 V048）；**意象自足+词面对照**（壓金線/良媒/嫁衣裳 qts/tj/hist全零断言·綺羅 qts15/tj0 拆账·蓬門两页拆账——意象不在史部不硬找；通鑑「時世」恰一面入引 window 乾寧断言·只立该段纪年——史面世运≠诗面时世妆·词面对照不混账断言）；**系年第七十七次判决**（本诗零窗口立年——作者通鑑零面无身历可系——零铸造不变量）；**名在集部而史面全零（谱系第六制）**（秦韜玉 tj0/hist0 断言——有名无传 V098/有名无史 V100/有史无传 V101 之外第三角：连入史以职亦无；页面之外恰一面上榜 vol018 乐府《橫吹曲辭·紫騮馬》——恰新建一枚 source-quantangshi-018 承载（同题锚×4 取相连三首恰一块断言——三手同题相竞）·qts1/ws1 拆账）；正文第二引第五十例零重开；KNOWN 零如实记录第五十八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-189-scene' AS id, 'bg-189-scene' AS subject_id, 'context' AS property_key, '存储即页面取首读拆半面（判例第一枚）：页面 {{另|偏|纖}} 恰一（ws 全快照恰一断言）取首读（偏）按句末拆半=存储八行逐字全同断言；页面四联=json 四段断言；存储两两相连=json 断言——V018 遇标校记取标注首读账在面里（V096/V097 标记谱系回接·V099/V101 裸面判例的对照面）；八行 2/2/2/2（V096 先例）；正文第二引第五十例零重开（V018 句读式不重开断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-189-city' AS id, 'bg-189-city' AS subject_id, 'context' AS property_key, '底本断链如实（第二例）：页 from=全唐詩/卷670（空格样式 3 页闭域）与 V018 同声称——快照无 vol670（缺卷+fetch 670 零行断言）：V018 自引底本不可再核如实登记不假补（V101 vol696 同型之加强例）；75% 162/唐朝作品 313/{{詩| 6 页闭域·唐七律人恰一/无类目页 19 页闭域断言（有无皆不升格 V048）；页源 source-ws-t300-189 复用零新建断言' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-189-world' AS id, 'bg-189-world' AS subject_id, 'context' AS property_key, '意象自足+词面对照：壓金線/良媒/嫁衣裳 qts/tj/hist 全零断言·綺羅 qts15/tj0/hist0 拆账·蓬門 qts2/两页拆账（V081 邻引只计数）——意象不在史部不硬找；通鑑「時世」恰一面入引（乾寧 window 断言·只立该段纪年）——只作词面对照（史面世运≠诗面时世妆）不混账断言；系年第七十七次判决（零铸造不变量）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-189-person' AS id, 'bg-189-person' AS subject_id, 'context' AS property_key, '名在集部而史面全零（谱系第六制）：秦韜玉 tj0/hist0 断言（连入史以职亦无——V098/V100/V101 三制之外第三角）；页面之外恰一面上榜 vol018 乐府紫騮馬——恰新建 source-quantangshi-018 承载（同题锚×4 取相连三首恰一块断言——三手同题相竞账）；qts1/ws1 拆账；V018 署名 LIKELY 零重开；KNOWN 零如实记录第五十八例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-189-scene' AS subject_id, 'context' AS property_key, 'claim-bg-189-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-189-city' AS subject_id, 'context' AS property_key, 'claim-bg-189-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-189-world' AS subject_id, 'context' AS property_key, 'claim-bg-189-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-189-person' AS subject_id, 'context' AS property_key, 'claim-bg-189-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-189-scene' AS id, 'work-t300-189' AS work_id, 'SCENE' AS layer, '**存储即页面取首读拆半面（判例第一枚）**：存储八行与页面 <poem> 四联面的关系机器可重演——页面校记{{另|偏|纖}}（恰一断言·ws 全快照恰一断言）取**首读（偏）**后按句末标点拆半行，与存储八行**逐字全同**断言；页面四联=选本 json 四段断言；存储两两相连=json 四段断言——V018 当年遇有标校记即取标注首读，账在面里（V096/V097 标记面谱系的回接——与 V099/V101「零校记裸面变体」恰成对照：这里编者标了，我们照标注走）。{{另|}} 恰一断言。八行律诗形制 **2/2/2/2**（V096 先例）。**正文第二引第五十例**：V018 句读式「蓬門未識綺羅香，……爲他人作嫁衣裳。」一引在先零重开硬断言——本迁移引页面四联带校记原面。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-189-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-189-city' AS id, 'work-t300-189' AS work_id, 'CITY' AS layer, '**底本断链如实（第二例）**：页 from 行「| from = 全唐詩/卷670」（from 空格样式 3 页闭域断言）与 V018 声称同指卷670——而 12-03 快照**无 vol670**（缺卷断言+fetch 无 670 行断言）：V018 自引的底本本身不可再核——断链如实登记，不假补不他引（V101 vol696 同型，此处断的是 V018 的底本声称面——页面仍是唯一可核面）。页头 notes {{Textquality|75%}}（162 页闭域）；页尾 {{唐朝作品}}（313 页闭域）+{{詩|唐七律人}} 诗谱线（{{詩| 6 页闭域·唐七律人恰一断言）——本页**类目零行**断言（无类目页 19 页闭域对照：别页有类目、本页无——整理者动作不升格 V048，有无皆不升格）。复用 source-ws-t300-037 同族页源账：此页源 source-ws-t300-189 系 V018 已立——复用零新建断言。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-189-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-189-world' AS id, 'work-t300-189' AS work_id, 'WORLD' AS layer, '**意象自足+一词之史面（咏怀诗的 WORLD）**：本诗语汇簇**自足负账**——「壓金線」「良媒」「嫁衣裳」在 qts/tj/hist **全零面**断言、「綺羅」qts15/tj0/hist0 拆账、「蓬門」qts2/tj0/hist0 拆账（ws 两页拆账——V081 邻引只计数断言）：这首诗的意象不在史部，不硬找史事。通鑑「時世」恰一面入引（乾寧越昌事「民間訛言時世將變…天時未至，時至我自為之」——window 乾寧断言·只立该段纪年断言）——**只作「時世」一词的词面对照**：史面之时世=将变之世运，诗面之時世=时世妆之妆——词面对照不混账断言。系年第七十七次判决：本诗零通鑑窗口立年——作者通鑑零面无身历可系——**零铸造不变量**。' AS body_text, 'SENIOR' AS audience, 'claim-bg-189-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-189-person' AS id, 'work-t300-189' AS work_id, 'PERSON' AS layer, '**名在集部而史面全零（人物面谱系第六制）**：鄭畋有名无传（V098）/張旭有名无史（V100）/韋莊有史无传（V101）/秦韜玉**两传零面+通鑑零面断言**（「秦韜玉」tj0/hist0——连 V101 那种「入史以职」也不有）——页面之外全集部**恰一面上榜**：《全唐詩》vol018 乐府《橫吹曲辭·紫騮馬》，**恰新建一枚** source-quantangshi-018 承载（vol018 同题锚**×4**断言——slice 取李白/李益/秦韜玉相连三首为恰一块断言：三手同题相竞，秦韜玉以乐府上榜而非以《貧女》）。「秦韜玉」qts1/ws1/tj0/hist0 拆账断言。V018 署名 claim 挂 LIKELY 零重开断言。KNOWN 零如实记录第五十八例（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-189-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 页面校记原面；CITY 页头+页尾；WORLD 乾寧時世面；PERSON vol018 块） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-189-scene' AS claim_id, 'source-ws-t300-189' AS source_id, '选本页 <poem> 四联标点面（含 {{另|偏|纖}} 校记原面——**有标校记恰一断言面在面内**；存储即取首读拆半断言在生成段；句读式在册零重开不碰；本源 V018 已立——复用零新建）' AS locator, '<poem>
蓬門未識綺羅香，擬託良媒益自傷。
誰愛風流高格調，共憐時世儉梳妝。
敢將十指誇{{另|偏|纖}}巧，不把雙眉鬬畫長。
苦恨年年壓金線，爲他人作嫁衣裳。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-189-city' AS claim_id, 'source-ws-t300-189' AS source_id, '页头（title/author/times/from=全唐詩/卷670 断链声称面·空格样式 3 页闭域/notes 75% 162 页闭域）+页尾（{{唐朝作品}} 313 页闭域+{{詩|唐七律人}} 6 页闭域恰一·本页类目零行断言 19 页闭域对照——有无皆**不升格** V048；vol670 缺卷+fetch 670 零行断链如实断言在生成段）' AS locator, '{{header
| title    = 貧女
| section  = 
| author   = 秦韜玉
| times = 唐
| from = 全唐詩/卷670
| previous =
| next     =
| notes    = {{Textquality|75%}}
}}{{唐詩三百首}}……{{唐朝作品}}
{{詩|唐七律人}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-189-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑乾寧「時世將變」面（越昌事——「時世」一词的史面·window 乾寧断言·只立该段纪年；与诗面「時世儉梳妝」只作**词面对照**不混账断言；本源 V015 已立——复用零新建）' AS locator, '民間訛言時世將變，競相帥填門喧噪，請昌為帝。昌大喜，遣人謝之曰：「天時未至，時至我自為之。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-189-person' AS claim_id, 'source-quantangshi-018' AS source_id, 'vol018 紫騮馬三首相连块（李白/李益/秦韜玉——作者页面之外唯一面；同题锚 vol018 内×4 只取相连三首断言在生成段；**恰新建一枚源承载**——两传零面+通鑑零面断言在生成段）' AS locator, '== 橫吹曲辭·紫騮馬 ==

李白

紫騮行且嘶，雙翻碧玉蹄。臨流不肯渡，似惜錦障泥。
白雪關山遠，黃雲海樹迷。揮鞭萬里去，安得念春閨。



== 橫吹曲辭·紫騮馬 ==

李益

爭場看鬥雞，白鼻紫騧嘶。漳水春歸晚，叢臺日向低。
歇鞍珠作汗，試劍玉如泥。為謝紅梁燕，年年妾獨棲。



== 橫吹曲辭·紫騮馬 ==

秦韜玉

渥洼奇骨本難求，況是豪家重紫騮。膘大宜懸銀壓銙。
力渾欺卻玉銜頭。生獰弄影風隨起，躞蹀衝塵汗滿溝。
若遇丈夫皆調禦，任從騎取覓封侯。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七律八行 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-189-scene' AS background_id, 'text-work-t300-189-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-189-scene' AS background_id, 'text-work-t300-189-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-189-city' AS background_id, 'text-work-t300-189-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-189-city' AS background_id, 'text-work-t300-189-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-189-world' AS background_id, 'text-work-t300-189-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-189-world' AS background_id, 'text-work-t300-189-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-189-person' AS background_id, 'text-work-t300-189-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-189-person' AS background_id, 'text-work-t300-189-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 102, 'Qin Zhaoyu''s "The Poor Girl" (work-t300-189) background layers (stage-D poem 83; regulated verse, eight lines, bgline mapping 2/2/2/2 — V096 precedent). Dating verdict seventy-seventh: zero windows — the author has zero Tongjian face — zero minting. STORED EQUALS PAGE-WITH-FIRST-READING, LINE-SPLIT (first precedent): the page carries a MARKED variant {{另|偏|纖}} (exactly one in the whole ws snapshot — the marked-mark lineage of V096/V097 returning, the mirror of V099/V101''s unmarked bare faces); resolving the mark to its first reading (偏) and splitting at line-final punctuation reproduces the eight stored lines byte-for-byte — V018''s collation policy is re-enactable from the faces themselves. BASE-VOLUME BROKEN CHAIN, recorded honestly (second instance): the page''s from-line and V018 both cite juan 670, yet juan 670 is absent from the 12-03 snapshot (asserted, with zero fetch-log lines) — the claimed base is unverifiable, so we register the break and invent nothing. The page is the only verifiable face. WORLD = self-contained imagery: the poem''s image words (pressed gold thread, good matchmaker, dowry robes) have zero face in the collection and the histories (asserted); the single Tongjian occurrence of the word "shishi" (the changing-times rumor around Liu Chang, Jingning year, quoted with a window assertion) is registered as a WORD-FACE contrast only — the histories'' "times" is not the poem''s "fashion". PERSON = name-in-the-collection, zero history faces (lineage''s sixth regime): zero biography in both Tang books AND zero Tongjian mentions (asserted) — beyond V098/V100/V101''s regimes, he does not even enter the Tongjian by office; his only non-page face is a yuefu "Purple colt mare" in juan 018, carried by exactly one new source (source-quantangshi-018; the same-title anchor occurs four times in the volume — the slice takes the three consecutive poems by Li Bai, Li Yi and Qin Zhaoyu as one unique block: three poets competing on one title). Closed-domain ledgers: 75%-quality 162, {{唐朝作品}} 313, poetry-taxonomy tag {{詩|}} 6 pages (the 唐七律人 tag unique), 19 pages carry no category lines at all (presence or absence both not promoted, V048), spaced from= style 3 pages. KNOWN zero honestly recorded (fifty-eighth instance); body use-ceiling fiftieth instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 102);
COMMIT;
