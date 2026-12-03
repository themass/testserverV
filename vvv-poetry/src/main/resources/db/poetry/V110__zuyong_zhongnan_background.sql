-- V110：《終南望餘雪》(work-t300-157·祖詠) 四层背景（阶段 D 第 91 首·注事面·FAILED 态底本·史家自白）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V109 已执行
--       （work-t300-157 与其 text-work-t300-157-ws 四行（version_code=ws-raw——V018 立此诗走**页面路**：
--       页源 source-ws-t300-157 已 V018 立（复用——本迁移**零枚新建**（第十二例））；
--       claim-t300-157-text 之 KNOWN 句读式「終南陰嶺秀，……城中增暮寒。」在册零重开不碰；
--       source-jiutangshu-wenyuan / source-xintangshu-wenyi（V016 立——复用两张史面）；
--       source-zizhi-tongjian-events（V015 立——复用太和九年投宗密面；疾徑面 V047/V054 引尽零重开）；person-tang-zu-yong（V018 立——
--       PENDING 照登零重开）；**V109「一作祖詠詩」面在册零重开**（域[V109]——本迁移互指不引）；
--       判例在册句（V018 诸句读式、V077 梨花段与金昌緒诸面、V101–V109 诸面、V015 本紀馬嵬段——
--       只对照不重开）。
--
-- 数据源（可复现）：emit_v110.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/終南望餘雪.txt（<poem> 四行零标记面+注记事面（有司試此題…曰意盡）+↑卷131 锚面——三面对入引）
--   +通鑑 tj-245（太和九年 李訓奔終南投宗密面——window 太和断言；疾徑面 V047/V054 引尽对后来关闭零重开）
--   +旧唐書 jts-190中（張浚传座客面）
--   +新唐書 xts-201（文藝傳序自白面）+选本 json（第 157 首）+V018 存储面重建（拆半==存储=json 两段）
--   +fetch.log（卷131 echo×2+FAILED 恰一+vol131 缺席——断链凭证；缺卷两态闭域 16+16）
--   +负证（意盡/試此題全四库各恰一·終南望餘雪 qts/tj/hist 零面·祖詠 qts恰1/tj0/hist2/ws2·一作祖詠詩
--   qts恰一=V109 面·終南 qts64/tj8/hist10/ws10·疾徑面恰一·Category:詠雪詩 2 页·notes-↑ 80 页闭域）
--   +既有迁移引文域逐句查重——在册零重开、复用四源在册前提全部生成时断言。**系年第八十五次判决**：
--   本诗零窗口立年——试題记事无年，诗不借——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（SCENE <poem> 面+注记事面合引；CITY ↑锚面；
--   WORLD 疾徑面；PERSON 座客面+自白面）+ 4 background_line（四句绝句 **1/1/1/1**：scene→1 city→2
--   world→3 person→4，绑 text-work-t300-157-ws 的 4 行）+ **零枚新建 source**（第十二例——四源复用）
--   + 不碰 poetry_text_line。
-- 不做：**不新建任何 source**（ws-157/jts/xts/tongjian 四源复用）；**不给诗铸 time.span、不写 event.name、
--   不挂 written_during、零 poetry_relation 行**——见下；**不替祖詠编传记**——见下；**不重开 V109 疑面**
--   （一作祖詠詩域[V109]互指不引）。
--
-- 诚实边界（这首的边界是「底本在抓取里死了，注里有个没年份的故事，史书自己说没他的传」）：
--   * **注事照登不本事**：四句即納/意盡是页载之说——无年、不可系、照登；不把故事铸成诗的年；
--   * **断链照登不猜因**：FAILED both name forms 是抓取史的一行——不猜为什么失败，只登账；
--   * **自白不升格**：「史家逸其行事」是史部自我陈述——它证明的是史部，不是祖詠无事；
--   * **寄生面不拼传**：座客一面是張浚故事的一角——不拿它缝传记；
--   * **两世坐标不胶合**：城的寒与疾徑的讥刺各归各账；
--   * KNOWN 零如实记录（第六十六例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V109
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 109，不含 110
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-157-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-157','source-jiutangshu-wenyuan',
--     'source-xintangshu-wenyi','source-zizhi-tongjian-events');        -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-157-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-157-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-157';                                  -- 4（1/1/1/1 绑四行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-157-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-157-%';  -- 5
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-157'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-157';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-157-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V110_rollback.sql（按 id 全枚举删除；**零 source 删除**——本迁移零枚新建（第十二例），
--   ws-157/jts/xts/tongjian-events 诸源系 V018/V016/V015 所立——绝不删；
--   work-t300-157 本体及其 text_line 是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：零枚新建（第十二例——四源全复用） ----------

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-157-scene' AS id, 'BACKGROUND' AS entity_type, '157-scene' AS slug, '眼前：注里记着他只写了四句' AS title, '四层处境背景（阶段 D 第 91 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**注事面（判例）**：页注直书完整记事「有司試此題，詠賦四句即納，或詰之，曰意盡」入引——意盡/試此題全四库各恰一断言（只在此页）——注面谱系续枚（V107 署名存疑/V109 整本异文/此完整记事）；页面零校记+拆半==存储四行断言；**FAILED 态底本**：页 ↑卷131 锚入引+fetch echo×2+FAILED 恰一+vol131 缺席断言（V106 404 同态/V107 410 无行态——三页三态各立）；缺卷两态闭域断言（FAILED 恰 16 卷枚举）；**底本缺则题面缺**：終南望餘雪 qts/tj/hist 全零面断言——诗只活在选本页+文库页；**終南两世**：疾徑面 V047/V054 引尽对后来关闭（零重开机器断言）——另立太和九年李訓投終南僧宗密面入引（window 太和·只立该段纪年）对诗之城中望雪——坐标对照不坐实（終南 64/8/10/10；宗密 ws零；有司同词异域不挪）；系年第八十五次判决·零铸造不变量；**史家自白（判例）**：新唐書「史家逸其行事故弗得而述云」入引——史部自认没材料，照登不替他编传；寄生面：旧唐書座客面入引；祖詠词账 qts恰1（恰一=V109 疑面）/tj0/hist2/ws2——V109 一作祖詠詩域[V109] 零重开互指断言；署名 PENDING 照登；正文第二引第五十八例零重开；**零枚新建源（第十二例）**（四源复用——回滚零删源断言）；KNOWN 零如实记录第六十六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-157-city' AS id, 'BACKGROUND' AS entity_type, '157-city' AS slug, '这座城：底本那一卷没抓下来' AS title, '四层处境背景（阶段 D 第 91 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**注事面（判例）**：页注直书完整记事「有司試此題，詠賦四句即納，或詰之，曰意盡」入引——意盡/試此題全四库各恰一断言（只在此页）——注面谱系续枚（V107 署名存疑/V109 整本异文/此完整记事）；页面零校记+拆半==存储四行断言；**FAILED 态底本**：页 ↑卷131 锚入引+fetch echo×2+FAILED 恰一+vol131 缺席断言（V106 404 同态/V107 410 无行态——三页三态各立）；缺卷两态闭域断言（FAILED 恰 16 卷枚举）；**底本缺则题面缺**：終南望餘雪 qts/tj/hist 全零面断言——诗只活在选本页+文库页；**終南两世**：疾徑面 V047/V054 引尽对后来关闭（零重开机器断言）——另立太和九年李訓投終南僧宗密面入引（window 太和·只立该段纪年）对诗之城中望雪——坐标对照不坐实（終南 64/8/10/10；宗密 ws零；有司同词异域不挪）；系年第八十五次判决·零铸造不变量；**史家自白（判例）**：新唐書「史家逸其行事故弗得而述云」入引——史部自认没材料，照登不替他编传；寄生面：旧唐書座客面入引；祖詠词账 qts恰1（恰一=V109 疑面）/tj0/hist2/ws2——V109 一作祖詠詩域[V109] 零重开互指断言；署名 PENDING 照登；正文第二引第五十八例零重开；**零枚新建源（第十二例）**（四源复用——回滚零删源断言）；KNOWN 零如实记录第六十六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-157-world' AS id, 'BACKGROUND' AS entity_type, '157-world' AS slug, '这个天下：他望的雪，别人说的捷径' AS title, '四层处境背景（阶段 D 第 91 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**注事面（判例）**：页注直书完整记事「有司試此題，詠賦四句即納，或詰之，曰意盡」入引——意盡/試此題全四库各恰一断言（只在此页）——注面谱系续枚（V107 署名存疑/V109 整本异文/此完整记事）；页面零校记+拆半==存储四行断言；**FAILED 态底本**：页 ↑卷131 锚入引+fetch echo×2+FAILED 恰一+vol131 缺席断言（V106 404 同态/V107 410 无行态——三页三态各立）；缺卷两态闭域断言（FAILED 恰 16 卷枚举）；**底本缺则题面缺**：終南望餘雪 qts/tj/hist 全零面断言——诗只活在选本页+文库页；**終南两世**：疾徑面 V047/V054 引尽对后来关闭（零重开机器断言）——另立太和九年李訓投終南僧宗密面入引（window 太和·只立该段纪年）对诗之城中望雪——坐标对照不坐实（終南 64/8/10/10；宗密 ws零；有司同词异域不挪）；系年第八十五次判决·零铸造不变量；**史家自白（判例）**：新唐書「史家逸其行事故弗得而述云」入引——史部自认没材料，照登不替他编传；寄生面：旧唐書座客面入引；祖詠词账 qts恰1（恰一=V109 疑面）/tj0/hist2/ws2——V109 一作祖詠詩域[V109] 零重开互指断言；署名 PENDING 照登；正文第二引第五十八例零重开；**零枚新建源（第十二例）**（四源复用——回滚零删源断言）；KNOWN 零如实记录第六十六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-157-person' AS id, 'BACKGROUND' AS entity_type, '157-person' AS slug, '这个人：史书自己说他没传记' AS title, '四层处境背景（阶段 D 第 91 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**注事面（判例）**：页注直书完整记事「有司試此題，詠賦四句即納，或詰之，曰意盡」入引——意盡/試此題全四库各恰一断言（只在此页）——注面谱系续枚（V107 署名存疑/V109 整本异文/此完整记事）；页面零校记+拆半==存储四行断言；**FAILED 态底本**：页 ↑卷131 锚入引+fetch echo×2+FAILED 恰一+vol131 缺席断言（V106 404 同态/V107 410 无行态——三页三态各立）；缺卷两态闭域断言（FAILED 恰 16 卷枚举）；**底本缺则题面缺**：終南望餘雪 qts/tj/hist 全零面断言——诗只活在选本页+文库页；**終南两世**：疾徑面 V047/V054 引尽对后来关闭（零重开机器断言）——另立太和九年李訓投終南僧宗密面入引（window 太和·只立该段纪年）对诗之城中望雪——坐标对照不坐实（終南 64/8/10/10；宗密 ws零；有司同词异域不挪）；系年第八十五次判决·零铸造不变量；**史家自白（判例）**：新唐書「史家逸其行事故弗得而述云」入引——史部自认没材料，照登不替他编传；寄生面：旧唐書座客面入引；祖詠词账 qts恰1（恰一=V109 疑面）/tj0/hist2/ws2——V109 一作祖詠詩域[V109] 零重开互指断言；署名 PENDING 照登；正文第二引第五十八例零重开；**零枚新建源（第十二例）**（四源复用——回滚零删源断言）；KNOWN 零如实记录第六十六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-157-scene' AS id, 'bg-157-scene' AS subject_id, 'context' AS property_key, '注事面判例：页注完整记事入引断言（有司試此題…詠賦四句即納…曰意盡）；意盡/試此題全四库各恰一断言（只在此页）；页面零校记标记+拆半==存储四行断言（存储=json[156] 断言在册）；V018 句读式在册零重开——正文第二引第五十八例；四句绝句 1/1/1/1——恰四句即納之四句' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-157-city' AS id, 'bg-157-city' AS subject_id, 'context' AS property_key, 'FAILED 态底本：页 ↑卷131 锚恰一入引+fetch echo×2+FAILED 恰一+vol131 不在快照断言（与 V106 404同态/V107 410 无行态——三页三态）；缺卷两态闭域断言（FAILED 恰 16 卷枚举+零行态含 410/162/670）；底本缺则题面缺：終南望餘雪 qts/tj/hist 全零面断言；詠雪詩 2 页闭域+notes-↑ 80 页闭域登账；零枚新建源（第十二例——四源复用回滚零删源）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-157-world' AS id, 'bg-157-world' AS subject_id, 'context' AS property_key, '終南两世坐标判例（引用预算在册）：疾徑面 V047 一引/V054 第二引上限用满对后来关闭——本迁移零重开（机器断言）；另立通鑑太和九年面入引（李訓投終南僧宗密/剃發匿之其徒不可——window 太和·各恰一·只立该段纪年——山有史六面各归各年断言）；坐标对照不坐实断言；大词只登账（終南 64/8/10/10；宗密 qts3/tj3/hist1/ws零；有司同词异域不挪不并）；系年第八十五次判决·试題记事无年·零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-157-person' AS id, 'bg-157-person' AS subject_id, 'context' AS property_key, '史家自白判例：新唐書「史家逸其行事故弗得而述云」入引断言（照登不升格不编传）；寄生面：旧唐書座客面入引断言；词账祖詠 qts恰1（恰一=V109 疑面 vol115 注内）/tj0/hist2/ws2 断言；V109 一作祖詠詩域[V109] 零重开互指断言；署名 PENDING 照登零重开；KNOWN 零如实记录第六十六例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-157-scene' AS subject_id, 'context' AS property_key, 'claim-bg-157-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-157-city' AS subject_id, 'context' AS property_key, 'claim-bg-157-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-157-world' AS subject_id, 'context' AS property_key, 'claim-bg-157-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-157-person' AS subject_id, 'context' AS property_key, 'claim-bg-157-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-157-scene' AS id, 'work-t300-157' AS work_id, 'SCENE' AS layer, '**注事面（判例）**：页注在 ↑底本锚后直书完整记事「有司試此題，詠賦四句即納，或詰之，曰意盡。」入引断言——注里也有故事（注面谱系续枚：V107 注面署名存疑/V109 注面整本异文/本迁移 注面完整记事）；「意盡」「試此題」全四库**各恰一**（只在此页）断言——存止美学四字在册。本页 <poem> 面零校记标记断言+拆半==存储四行断言（存储=选本 json[156] 两段两两相连断言在册不重做）；V018 句读式在册零重开不碰——**正文第二引第五十八例**。四句绝句形制 **1/1/1/1**——恰是那「四句即納」的四句' AS body_text, 'PRIMARY' AS audience, 'claim-bg-157-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-157-city' AS id, 'work-t300-157' AS work_id, 'CITY' AS layer, '**FAILED 态底本（断链谱系补账）**：页注自书 ↑[[全唐詩/卷131#…|全唐詩·卷131]] 恰一入引断言；fetch 卷131 echo×2+「FAILED both name forms」恰一断言+vol131 不在快照断言——与 V106 卷404 同态（V107 卷410 无行态——三页三态各立）；**缺卷两态全账闭域**：FAILED 恰 16 卷断言（130/131/133/135/155/173/174/177/180/195/251/256/357/404/435/742）+声明零行态恰含 410/162/670 断言。**底本缺则题面缺**：「終南望餘雪」全 qts/tj/hist **零面**断言——底本没抓下来，这诗只活在选本页+文库页上。Category:詠雪詩 恰 2 页闭域断言；notes-↑锚式 80 页闭域只登账断言。**零枚新建源（第十二例）**：四源复用（回滚零删源断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-157-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-157-world' AS id, 'work-t300-157' AS work_id, 'WORLD' AS layer, '**終南两世（坐标判例·引用预算在册）**：诗是**从城中望山**——林表明霽色，城中增暮寒（山与城两个观察点各一本账）。「仕宦之疾徑」面 V047 一引在先、**V054 第二引上限用满对后来关闭**（全库查重机器断言）——本迁移不重开旧面，另立一面：通鑑太和九年甘棠之变后「李訓素與終南僧宗密善，往投之。宗密欲剃其發而匿之，其徒不可」入引断言（window 太和断言·恰一断言·只立该段纪年）——同一座山在史部第三张脸：**藏叛的寺院**（山有史脸：营宫/亡入/修宫/杀太子/隐宦捷径/投僧匿发——六面各归各年）。**坐标对照不坐实**：李訓的败局不是诗的注脚。大词只登账：終南 qts64/tj8/hist10/ws10 断言；宗密 qts3/tj3/hist1/**ws零**断言（僧面全库无一入诗页）；「有司」注面一词与通鑑史部百级同词异域断言（不挪不并）。系年第八十五次判决：本诗零窗口立年——试題记事无年、诗不借史年——**零铸造不变量**' AS body_text, 'SENIOR' AS audience, 'claim-bg-157-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-157-person' AS id, 'work-t300-157' AS work_id, 'PERSON' AS layer, '**史家自白（判例）+寄生面**：新唐書文藝傳自书「若韋應物、沈亞之、閻防、祖詠、薛能、鄭穀等…**史家逸其行事，故弗得而述云**」入引断言——史部当面自认没材料（自白面：照登不升格，也不替他编传记）。旧唐書里祖詠只在**張浚传里做座客**（「文士祖詠、杜華常在座」入引断言——寄生面：人在别人的故事里在场）。词账：祖詠 qts恰1（只在 vol115 王灣卷的 {{注|一作}} 里——**恰一是 V109 的疑面**）/tj全零/hist恰2/ws恰2 断言——互指不重开断言：V109 已立「一作祖詠詩」域[V109] 零重开前提硬卡。署名 person-tang-zu-yong V018 已立 PENDING 照登零重开断言。KNOWN 零如实记录第六十六例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-157-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 两面；CITY ↑锚面；WORLD 疾徑面；PERSON 座客面+自白面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-157-scene' AS claim_id, 'source-ws-t300-157' AS source_id, '选本页两面合引（「……」相连）：<poem> 四行标点面（零 {{另|}} 标记断言见生成段——拆半==存储断言在生成段；V018 句读式在册零重开不碰）+页注记事面（有司試此題…四句即納…曰意盡——注事面判例；意盡/試此題全四库各恰一断言在生成段——注里的故事照登不升格：页载之说非本事；页源 V018 已立——复用零新建）' AS locator, '<poem>
終南陰嶺秀，積雪浮雲端。
林表明霽色，城中增暮寒。
</poem>……有司試此題，詠賦四句即納，或詰之，曰意盡。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-157-city' AS claim_id, 'source-ws-t300-157' AS source_id, '页注 ↑底本锚面（↑[[全唐詩/卷131#終南望餘雪|全唐詩·卷131]]——底本自证恰一；FAILED both name forms凭证与缺卷两态 16+16 闭域账在生成段；题面 qts/tj/hist 零面断言在生成段）' AS locator, '↑ [[全唐詩/卷131#終南望餘雪|全唐詩·卷131]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-157-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑太和九年 甘棠变後李訓奔終南面（「李訓素與終南僧宗密善，往投之」+剃發匿之其徒不可——window 太和断言·只立该段纪年；疾徑面 V047/V054 引尽对后来关闭——本迁移零重开断言见生成段；与诗的望雪只作坐标对照不坐实断言；本源 V015 已立——复用零新建）' AS locator, '李訓素與終南僧宗密善，往投之。宗密欲剃其發而匿之，其徒不可' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-157-person' AS claim_id, 'source-jiutangshu-wenyuan' AS source_id, '旧唐書張浚传内祖詠座客面（「文士祖詠、杜華常在座」——寄生面恰一断言；祖詠在史部只在别人的故事里在场；本源 V016 已立——复用零新建）' AS locator, '文士祖詠、杜華常在座，於是貶道州司馬，卒。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-157-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, '新唐書文藝傳序史家自白面（「…祖詠…皆班班有文在人間，史家逸其行事，故弗得而述云」——自白判例恰一；照登不升格断言见生成段；本源 V016 已立——复用零新建）' AS locator, '若韋應物、沈亞之、閻防、祖詠、薛能、鄭穀等，其類尚多，皆班班有文在人間，史家逸其行事，故弗得而述云' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（四句绝句 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-157-scene' AS background_id, 'text-work-t300-157-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-157-city' AS background_id, 'text-work-t300-157-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-157-world' AS background_id, 'text-work-t300-157-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-157-person' AS background_id, 'text-work-t300-157-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 110, 'The "Watching the Remaining Snow on Zhongnan" (work-t300-157, Zu Yong) background layers (stage-D poem 91; quatrain, bgline 1/1/1/1). Dating verdict eighty-fifth: zero windows for the poem — the exam-anecdote on the page carries no year, and the poem borrows none — zero minting. A STORY INSIDE THE NOTE (precedent): right after the upward source-link the page note narrates: the bureau set this title as an exam topic; Yong composed four lines and handed in; pressed, he said the meaning was exhausted — 意盡 and 試此題 each appear exactly once in all four corpora, on this page alone. The note-face genealogy grows: signature doubt (V107), a whole alternate text (V109), a complete anecdote (this). THE FAILED-STATE SOURCE: the page points to juan-131, and the fetch log shows two echo lines plus exactly one FAILED-both-name-forms line, and vol131 is absent from the snapshot (same state as juan-404 in V106; contrast the no-line state of 410 in V107). The full missing-volume ledger closes: exactly 16 FAILED volumes (enumerated). And where the volume is missing the title is missing: 終南望餘雪 has ZERO faces in the collection, the Tongjian and the histories — this poem lives only on the anthology page and the library page. TWO WORLDS OF ZHONGNAN: the poem watches snow from the city; the 疾徑 face (office-seekers'' express path) was quoted out by V047 and V054 — second-quotation ceiling closed to later migrations (machine-checked, zero reopen); this migration enthrones instead the 太和 9 face: after the Gan-tang coup Li Xun, close to the Zhongnan monk Zongmi, fled to him, and Zongmi tried to shave and hide him, but his disciples refused (window, exactly one, only that segment dated) — the mountain''s sixth historical face, each face in its own year; coordinates side by side, never glued; 終南 64/8/10/10 big-word ledger, 宗密 3/3/1/0 (the monk never enters a poem-page). THE HISTORIAN''S SELF-CONFESSION (precedent): the New Tangshu arts chapter admits of Zu Yong and his kind that the historians lost their deeds and so cannot record them — the history department confessing it has no material (registered, not promoted, and no biography invented for him); in the Old Tangshu he is only a guest at Zhang Jun''s table (parasitic face). His word-ledger: exactly one face in the whole collection — and that one face is V109''s ascription doubt (觀搊箏 一作祖詠詩, zero-reopen, two migrations pointing at each other). Person node PENDING since V018. Body use-ceiling fifty-eighth. ZERO NEW SOURCES (twelfth instance; rollback deletes no source). KNOWN zero honestly recorded (sixty-sixth instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 110);
COMMIT;
