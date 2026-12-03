-- V100：張旭《桃花谿》(work-t300-053) 四层背景（阶段 D 第 81 首·转录占位面判例·恰新建一枚 source）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V099 已执行
--       （work-t300-053 与其 text-work-t300-053-ws 四行（version_code=ws-raw——V018 立此诗走**页面路**：
--       source-ws-t300-053（V018 立·本页）与四行同立；存储四行与页面上面**去行逐字全同**断言=选本 json
--       两联断言（生成时硬断言）；claim-t300-053-text 之 KNOWN 句读式「隱隱飛橋隔野煙，……洞在清谿
--       何處邊。」在册零重开不碰；source-jiutangshu-wenyuan / source-xintangshu-wenyi（V016 立——复用
--       两附传面·202 在 wenyi 201–203 覆盖内断言）、source-dushi-xiangzhu-03（V089 立）/-05（V025 立）
--       （复用桃源注面）、source-zizhi-tongjian-events（V015 立）（复用天台两面）既有；
--       **source-quantangshi-117 未立——本迁移恰新建一枚**（V018 立的 45 卷全唐詩源恰无 117——断言）；
--       person-tang-zhang-xu（V018 挂名 LIKELY——页面 author 行断言照 V018）；判例在册句（V018 诸首句读式
--       含本诗句读式、V015 本紀馬嵬段、V024 西川不救面、V029 宋之問诸面、V031/V038 名位圈两面、V033 辨面、
--       V041 酒八仙人面+文宗三絕诏面、V047 何必天台/仕宦疾徑面、V065 綠珠怨面、V076 王之渙编者附记面
--       （含「詩六首。」——本迁移切片避域）、V087、V090–V099 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v100.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/桃花谿.txt（<poem> 标点两联面与存储去行全同断言·{{另|}} 零枚·notes 行 75%+自引底本精确针
--   320 页唯一·类目两行块/vi 跨维闭域·本页 {{唐朝作品}} 零面断言）；全唐詩快照卷117（== 張旭 == 编者小传
--   两行面+=== [[桃花谿]] === {{:桃花谿}} 转录占位面恰一+六首目次面——恰新建源之本·「時以李白歌詩，旭
--   草書，及裴旻劒舞爲三絕」qts 恰一断言）+卷216（飲中八仙「張旭{{*|善草書}}」注面恰一只登无源）+卷222
--   （杜甫劒器行序「往者吳人張旭」面无源即不引只登）+选本 json（第 53 首·作者張旭断言）+V018 存储面重建
--   （四行=页面去行全同=json 两联断言）+fetch.log（117 卷 1597 chars/222 卷在册行只断言不入引）+通鑑 75 卷
--   （**景雲司馬承禎面**「上召天台山道士司馬承禎…承禎固請還山」window 景雲断言；**元和柳泌面**「柳泌言
--   於上曰…以泌權知台州刺史」window 元和断言；天台三处拆账断言；張旭 tj 零面断言）+史部 14 文件（jts-卷
--   190中 ==附 張旭== 面复用 wenyuan；xts-卷202 ===附 張旭=== 面复用 wenyi；qss-03/05 桃源注两面复用
--   xiangzhu-03/-05；劉晨/阮肇全零断言）+全唐詩负证（本诗四句全零面断言）+既有迁移引文域逐句查重——在册
--   零重开、复用源在册前提全部生成时断言。**系年第七十五次判决**：本诗零窗口立年——作者通鑑零面无身历可系
--   ——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 10 组逐字引用（SCENE 两源：页面标点面+底本占位面；CITY 两源：
--   页面形制+目次面；WORLD 三源：通鑑天台两面+仇注两面；PERSON 三源：编者小传+两史附传）+ 4 background_line
--   （七绝四行 **1/1/1/1**：scene→1 city→2 world→3 person→4，绑 text-work-t300-053-ws 的 4 行）
--   + **恰一枚新建 source**（source-quantangshi-117）+ 不碰 poetry_text_line。
-- 不做：**不新建其余 source**（audit 断言恰一枚、回滚恰删此枚；ws-053/jts-wenyuan/xts-wenyi/xiangzhu-03/
--   05/tongjian-events 绝不删）；**不给诗铸 time.span、不写 event.name、不挂 written_during、零
--   poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「底本无正文面、典在文学不在史、人在附传不在本传、名在通鉴零面」）：
--   * **占位面不是文本面**：vol117 对这首诗只有 {{:桃花谿}} 转录指针——底本源的价值在目次/小传/占位账，
--     不在正文（正文只页面一面——不假装有第二文本面）；
--   * **史实天台≠文学桃源**：通鑑两面是真天台（司馬承禎/柳泌）——只立该段纪年；本诗的桃源典全快照无史面
--     （劉晨阮肇零面断言）——不混账；
--   * **三传异文并登不裁决**：吴郡/苏州各归其侧；「三絕」编者记与文宗诏同实异文只对照（V041 域在先）；
--   * **笔法链无源即不引**：vol222/ws 公孫页未立源——只拆账不引文（该页 {{另|}} 校记断言只作对照）；
--   * **类目即类目**：notes 自引样式/vi 跨维/两行类目块闭域都是整理者动作——不升格（V048）；
--   * 「通鑑无名面/桃源零面」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第五十六例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V099
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 99，不含 100
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-053-%';             -- 空
--   SELECT id FROM poetry_source WHERE id='source-quantangshi-117';     -- 空（一枚新建）
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-053','source-jiutangshu-wenyuan',
--          'source-xintangshu-wenyi','source-dushi-xiangzhu-03','source-dushi-xiangzhu-05',
--          'source-zizhi-tongjian-events');                             -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-053-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-053-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-053';                                  -- 4（1/1/1/1 绑四行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-053-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id='source-quantangshi-117';  -- 恰 1（本迁移新建）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-053'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-053';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-053-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V100_rollback.sql（按 id 全枚举删除；**恰删 source-quantangshi-117 一枚**——本迁移唯一
--   新建；ws-t300-053 系 V018 所立、jts-wenyuan/xintangshu-wenyi 系 V016 所立、xiangzhu-03/-05 系
--   V089/V025 所立、tongjian-events 系 V015 所立——绝不删；
--   work-t300-053 本体与其 text_line 4 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：恰新建一枚（页面路之底本卷源补立——V099 卷面路的镜像） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-quantangshi-117' AS id, '《全唐詩》全唐詩/卷117（维基文库录入本）' AS title, NULL AS author, '全唐詩/卷117（维基文库《全唐詩》录入本）' AS edition, 'https://zh.wikisource.org/wiki/全唐詩/卷117' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v100.py 对 /tmp/src-dl 快照逐字定位。此诗 V018 立正文走的是**页面路**（source-ws-t300-053 与四行同立）——本卷源承载的不是正文而是底本账：本诗在卷面只有「=== [[桃花谿]] === {{:桃花谿}}」**转录占位**（四句正文 qts 全零面断言——判例第一枚），另有張旭编者小传两行（含三絕句 qts 恰一面）与六首目次（「詩六首」编次证据）。页头 {{Textquality|75%}} 标注照登。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-053-scene' AS id, 'BACKGROUND' AS entity_type, '053-scene' AS slug, '眼前：四行与一个没有正文的底本面' AS title, '四层处境背景（阶段 D 第 81 首·七绝四行 **1/1/1/1**——V088/V095/V098/V099 同形制谱系）；史实句均有逐字引证；**底本卷面即转录占位面（判例第一枚）**：存储四行=页面标点面去行逐字全同断言=json 两联断言（存储即页面面——V018 页面路 source-ws-t300-053 复用）；本诗四句在 qts/tj/hist 全零面断言——vol117 只有「=== [[桃花谿]] === {{:桃花谿}}」占位恰一断言·本页 {{另|}} 零枚（无异可校——079 零校记而实读异的镜像对照面）；**恰新建一枚 source**（source-quantangshi-117——V018 的 45 卷源恰无 117 断言·fetch 117 在册行断言）承载 TOC 六首目次+编者小传+三絕 qts 恰一面；notes 自引底本精确针 1 页闭域+样式 146 页闭域/75% 页 162/类目两行块 39/vi 8 页闭域断言·本页 {{唐朝作品}} 零面断言（313 页闭域对照）——整理者动作不升格 V048；**史实天台/文学桃源两张账**（劉晨/阮肇全零断言+通鑑桃源零面断言·桃源 qts12/hist2 拆账；通鑑天台两面入引：景雲司馬承禎+元和柳泌——window 各断言·只立该段纪年·V047 何必天台面域占只对照不重开；仇注桃源两面复用 xiangzhu-03/-05——注家隶事非本诗用事断言）；**三传并登谱系第四制**（崔顥锚在面 V097/鄭畋有名无传 V098/杜牧传在有源新立 V099/張旭通鑑零面有名无史断言而 jts「吳郡」+xts「蘇州吳人」两附传入引——复用 jts-wenyuan/xts-wenyi·202 覆盖内断言·籍贯异文并登不裁决；vol117 编者附记新源承载——三絕 qts 恰一与 V041 xts 诏面同实异文只对照断言·jts 之問父三絕别案只登·避 V076「詩六首。」在册域断言）；**笔法链拆账**（公孫大娘 qts4/ws3/tj0/hist0 断言——vol222 杜甫劒器行序面与 ws 該页序面（含 {{另|昔|往}} 校记——079 对照面）无源即不引断言；vol216 飲中八仙注面恰一只登；V041 域占只对照断言·張旭 tj0/hist7/qts10/ws2+張顛 qts1/hist2 拆账）；**系年第七十五次判决**（本诗零窗口立年——作者通鑑零面无身历可系——零铸造不变量）；正文第二引第四十八例零重开；KNOWN 零如实记录第五十六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-053-city' AS id, 'BACKGROUND' AS entity_type, '053-city' AS slug, '这座城：卷117 立源与六首目次' AS title, '四层处境背景（阶段 D 第 81 首·七绝四行 **1/1/1/1**——V088/V095/V098/V099 同形制谱系）；史实句均有逐字引证；**底本卷面即转录占位面（判例第一枚）**：存储四行=页面标点面去行逐字全同断言=json 两联断言（存储即页面面——V018 页面路 source-ws-t300-053 复用）；本诗四句在 qts/tj/hist 全零面断言——vol117 只有「=== [[桃花谿]] === {{:桃花谿}}」占位恰一断言·本页 {{另|}} 零枚（无异可校——079 零校记而实读异的镜像对照面）；**恰新建一枚 source**（source-quantangshi-117——V018 的 45 卷源恰无 117 断言·fetch 117 在册行断言）承载 TOC 六首目次+编者小传+三絕 qts 恰一面；notes 自引底本精确针 1 页闭域+样式 146 页闭域/75% 页 162/类目两行块 39/vi 8 页闭域断言·本页 {{唐朝作品}} 零面断言（313 页闭域对照）——整理者动作不升格 V048；**史实天台/文学桃源两张账**（劉晨/阮肇全零断言+通鑑桃源零面断言·桃源 qts12/hist2 拆账；通鑑天台两面入引：景雲司馬承禎+元和柳泌——window 各断言·只立该段纪年·V047 何必天台面域占只对照不重开；仇注桃源两面复用 xiangzhu-03/-05——注家隶事非本诗用事断言）；**三传并登谱系第四制**（崔顥锚在面 V097/鄭畋有名无传 V098/杜牧传在有源新立 V099/張旭通鑑零面有名无史断言而 jts「吳郡」+xts「蘇州吳人」两附传入引——复用 jts-wenyuan/xts-wenyi·202 覆盖内断言·籍贯异文并登不裁决；vol117 编者附记新源承载——三絕 qts 恰一与 V041 xts 诏面同实异文只对照断言·jts 之問父三絕别案只登·避 V076「詩六首。」在册域断言）；**笔法链拆账**（公孫大娘 qts4/ws3/tj0/hist0 断言——vol222 杜甫劒器行序面与 ws 該页序面（含 {{另|昔|往}} 校记——079 对照面）无源即不引断言；vol216 飲中八仙注面恰一只登；V041 域占只对照断言·張旭 tj0/hist7/qts10/ws2+張顛 qts1/hist2 拆账）；**系年第七十五次判决**（本诗零窗口立年——作者通鑑零面无身历可系——零铸造不变量）；正文第二引第四十八例零重开；KNOWN 零如实记录第五十六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-053-world' AS id, 'BACKGROUND' AS entity_type, '053-world' AS slug, '这个天下：天台有史，桃源无史' AS title, '四层处境背景（阶段 D 第 81 首·七绝四行 **1/1/1/1**——V088/V095/V098/V099 同形制谱系）；史实句均有逐字引证；**底本卷面即转录占位面（判例第一枚）**：存储四行=页面标点面去行逐字全同断言=json 两联断言（存储即页面面——V018 页面路 source-ws-t300-053 复用）；本诗四句在 qts/tj/hist 全零面断言——vol117 只有「=== [[桃花谿]] === {{:桃花谿}}」占位恰一断言·本页 {{另|}} 零枚（无异可校——079 零校记而实读异的镜像对照面）；**恰新建一枚 source**（source-quantangshi-117——V018 的 45 卷源恰无 117 断言·fetch 117 在册行断言）承载 TOC 六首目次+编者小传+三絕 qts 恰一面；notes 自引底本精确针 1 页闭域+样式 146 页闭域/75% 页 162/类目两行块 39/vi 8 页闭域断言·本页 {{唐朝作品}} 零面断言（313 页闭域对照）——整理者动作不升格 V048；**史实天台/文学桃源两张账**（劉晨/阮肇全零断言+通鑑桃源零面断言·桃源 qts12/hist2 拆账；通鑑天台两面入引：景雲司馬承禎+元和柳泌——window 各断言·只立该段纪年·V047 何必天台面域占只对照不重开；仇注桃源两面复用 xiangzhu-03/-05——注家隶事非本诗用事断言）；**三传并登谱系第四制**（崔顥锚在面 V097/鄭畋有名无传 V098/杜牧传在有源新立 V099/張旭通鑑零面有名无史断言而 jts「吳郡」+xts「蘇州吳人」两附传入引——复用 jts-wenyuan/xts-wenyi·202 覆盖内断言·籍贯异文并登不裁决；vol117 编者附记新源承载——三絕 qts 恰一与 V041 xts 诏面同实异文只对照断言·jts 之問父三絕别案只登·避 V076「詩六首。」在册域断言）；**笔法链拆账**（公孫大娘 qts4/ws3/tj0/hist0 断言——vol222 杜甫劒器行序面与 ws 該页序面（含 {{另|昔|往}} 校记——079 对照面）无源即不引断言；vol216 飲中八仙注面恰一只登；V041 域占只对照断言·張旭 tj0/hist7/qts10/ws2+張顛 qts1/hist2 拆账）；**系年第七十五次判决**（本诗零窗口立年——作者通鑑零面无身历可系——零铸造不变量）；正文第二引第四十八例零重开；KNOWN 零如实记录第五十六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-053-person' AS id, 'BACKGROUND' AS entity_type, '053-person' AS slug, '这个人：三传并登而通鉴无名' AS title, '四层处境背景（阶段 D 第 81 首·七绝四行 **1/1/1/1**——V088/V095/V098/V099 同形制谱系）；史实句均有逐字引证；**底本卷面即转录占位面（判例第一枚）**：存储四行=页面标点面去行逐字全同断言=json 两联断言（存储即页面面——V018 页面路 source-ws-t300-053 复用）；本诗四句在 qts/tj/hist 全零面断言——vol117 只有「=== [[桃花谿]] === {{:桃花谿}}」占位恰一断言·本页 {{另|}} 零枚（无异可校——079 零校记而实读异的镜像对照面）；**恰新建一枚 source**（source-quantangshi-117——V018 的 45 卷源恰无 117 断言·fetch 117 在册行断言）承载 TOC 六首目次+编者小传+三絕 qts 恰一面；notes 自引底本精确针 1 页闭域+样式 146 页闭域/75% 页 162/类目两行块 39/vi 8 页闭域断言·本页 {{唐朝作品}} 零面断言（313 页闭域对照）——整理者动作不升格 V048；**史实天台/文学桃源两张账**（劉晨/阮肇全零断言+通鑑桃源零面断言·桃源 qts12/hist2 拆账；通鑑天台两面入引：景雲司馬承禎+元和柳泌——window 各断言·只立该段纪年·V047 何必天台面域占只对照不重开；仇注桃源两面复用 xiangzhu-03/-05——注家隶事非本诗用事断言）；**三传并登谱系第四制**（崔顥锚在面 V097/鄭畋有名无传 V098/杜牧传在有源新立 V099/張旭通鑑零面有名无史断言而 jts「吳郡」+xts「蘇州吳人」两附传入引——复用 jts-wenyuan/xts-wenyi·202 覆盖内断言·籍贯异文并登不裁决；vol117 编者附记新源承载——三絕 qts 恰一与 V041 xts 诏面同实异文只对照断言·jts 之問父三絕别案只登·避 V076「詩六首。」在册域断言）；**笔法链拆账**（公孫大娘 qts4/ws3/tj0/hist0 断言——vol222 杜甫劒器行序面与 ws 該页序面（含 {{另|昔|往}} 校记——079 对照面）无源即不引断言；vol216 飲中八仙注面恰一只登；V041 域占只对照断言·張旭 tj0/hist7/qts10/ws2+張顛 qts1/hist2 拆账）；**系年第七十五次判决**（本诗零窗口立年——作者通鑑零面无身历可系——零铸造不变量）；正文第二引第四十八例零重开；KNOWN 零如实记录第五十六例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-053-scene' AS id, 'bg-053-scene' AS subject_id, 'context' AS property_key, '三面账+转录占位面（判例第一枚）：存储四行=页面标点面去行逐字全同断言=json 两联断言；本页 {{另|}}零枚断言——四句在 qts/tj/hist 全零面断言（无异可校——079 判例镜像）；vol117 转录占位恰一断言；正文第二引第四十八例零重开（V018 句读式不重开断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-053-city' AS id, 'bg-053-city' AS subject_id, 'context' AS property_key, '恰新建一枚 source（一页一路谱系第九枚）：source-quantangshi-117——V018 的 45 卷源无 117 断言；notes 自引底本精确针 1 页闭域+自引样式 146 页闭域断言；TOC 六首目次面承载断言；fetch 117 在册行断言；75% 页 162/类目两行块 39/vi 8 页闭域断言（整理者动作不升格 V048）；本页 {{唐朝作品}} 零面断言（313 页闭域对照）+无 times/edition 行断言' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-053-world' AS id, 'bg-053-world' AS subject_id, 'context' AS property_key, '史实天台/文学桃源两张账：劉晨/阮肇全零断言+通鑑桃源零面断言（桃源 qts12/hist2 拆账）；通鑑天台两面入引（景雲司馬承禎 window 景雲+元和柳泌 window 元和断言——天台三处拆账）；V047 何必天台面域占只对照不重开断言；仇注桃源两面复用 xiangzhu-03/-05 各恰一断言——注家隶事非本诗用事断言；系年第七十五次判决（作者通鑑零面无身历可系——零铸造不变量）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-053-person' AS id, 'bg-053-person' AS subject_id, 'context' AS property_key, '三传并登（谱系第四制）：通鑑張旭零面断言（有名无史）；jts「吳郡」/xts「蘇州吳人」两附传入引（复用 jts-wenyuan/xts-wenyi·202 覆盖内断言）籍贯异文并登不裁决断言；vol117 编者小传新源承载——三絕句 qts 恰一断言与 V041 xts 诏面同实异文只对照断言+jts 之問父三絕别案只登断言+避 V076「詩六首。」在册域断言；公孫大娘链 qts4/ws3 拆账——vol222 与 ws 該页无源即不引断言（ws 序面{{另|昔|往}} 校记对照面）；飲中八仙注面恰一只登；V041 域占只对照断言；張旭 tj0/hist7/qts10/ws2拆账；V018 署名 LIKELY 零重开；KNOWN 零如实记录第五十六例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-053-scene' AS subject_id, 'context' AS property_key, 'claim-bg-053-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-053-city' AS subject_id, 'context' AS property_key, 'claim-bg-053-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-053-world' AS subject_id, 'context' AS property_key, 'claim-bg-053-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-053-person' AS subject_id, 'context' AS property_key, 'claim-bg-053-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-053-scene' AS id, 'work-t300-053' AS work_id, 'SCENE' AS layer, '**三面账+底本无正文面可比（判例第一枚：转录占位面）**：存储四行=选本页 <poem> 标点面**去行逐字全同**断言=选本 json 两联断言——存储面即页面面（V018 页面路：source-ws-t300-053 与四行同立）；本页 {{另|}} **零枚**断言——此处的零校记是**无异可校**：本诗四句在 qts/tj/hist **全零面**断言，底本 vol117 卷面只有「=== [[桃花谿]] === {{:桃花谿}}」**转录占位**恰一断言——底本没有独立文本面可与页面校异（079「零校记而实读异」判例的镜像对照面）。**正文第二引第四十八例**：V018 句读式「隱隱飛橋隔野煙，……洞在清谿何處邊。」一引在先零重开硬断言——本迁移引存原样两面（页面标点面+底本占位面）。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-053-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-053-city' AS id, 'work-t300-053' AS work_id, 'CITY' AS layer, '**恰新建一枚 source（一页一路谱系第九枚）**：source-quantangshi-117——V018 立的 45 卷全唐詩源里**恰没有 117**断言（本诗 notes 自引底本「全唐詩·卷117」精确针 320 页唯一 1 页闭域断言；自引底本样式 146 页闭域断言），本迁移立卷源承载 TOC 六首目次面（编者编次：清谿泛舟→桃花谿→山行留客→春遊值雨→春草→柳——「詩六首」的目次证据）；fetch.log 525 卷在册行断言。**形制闭域账**：75% 页 162/类目两行块 39 页闭域/vi 跨维链接 8 页闭域断言——整理者动作不升格（V048）；本页 **{{唐朝作品}}零面**断言（313 页闭域对照——079 页有、本页无）、无 times/edition 行断言；「桃花谿」题面 qts 只vol117 两处断言（题面+占位）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-053-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-053-world' AS id, 'work-t300-053' AS work_id, 'WORLD' AS layer, '**史实天台与文学桃源两张账（咏仙诗的 WORLD）**：题面「桃花/洞」是桃源典的文学语汇——**典面负账**：劉晨/阮肇全零断言、通鑑「桃源」零面断言（桃源 qts12/hist2 皆文学与注家面拆账）。**通鑑天台恰两面入引**（天台三处拆账断言）：景雲司馬承禎面「上召天台山道士司馬承禎，問以陰陽數術…承禎固請還山」（window 景雲断言——真修行人辞天台）……元和柳泌面「柳泌言於上曰：「天台山神仙所聚，多靈草…」以泌權知台州刺史」（window 元和断言——以神仙之地换刺史之位）——两案只立该段纪年断言；V047 已引「何必天台/仕宦之疾徑」面域占**只对照不重开**断言。仇注桃源两注面复用 source-dushi-xiangzhu-03/-05（「勝槩憶桃源」「思桃源内益歎身世拙」各恰一断言）——**注家隶事非本诗用事断言**。系年第七十五次判决：本诗零通鑑窗口立年（作者通鑑零面——无身历可系）——**零铸造不变量**。' AS body_text, 'SENIOR' AS audience, 'claim-bg-053-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-053-person' AS id, 'work-t300-053' AS work_id, 'PERSON' AS layer, '**三传并登（人物面谱系第四制）**：崔顥锚在面（V097）/鄭畋有名无传（V098）/杜牧传在有源新立（V099）/張旭**通鑑零面断言（有名无史）而两史附传+编者附记三面并登**：旧唐書文苑賀知章传附「時有**吳郡**張旭…時人號爲張顛」（复用 source-jiutangshu-wenyuan 断言·域空首引）……新唐書文藝李白传附「**蘇州吳人**…或以頭濡墨而書…常熟尉…觀倡公孫舞《劍器》…傳其法，惟崔邈、顏真卿云」（复用 source-xintangshu-wenyi·卷202 在其 201–203 覆盖内断言）——**籍贯吴郡/苏州异文并登不裁决断言**；vol117 编者小传面恰新建源承载（「時以李白歌詩，旭草書，及裴旻劒舞爲三絕」为 **qts 恰一**断言——与 V041 已引 xts-202 文宗诏三絕面**同实异文只对照**断言；jts 另有「之問父爲三絕」别案只登拆账断言；切片尾锚断在三絕句避 V076「詩六首。」在册域断言）。**笔法链拆账**：公孫大娘 qts4/ws3/tj0/hist0——杜甫《劒器行》序 vol222 面「往者吳人張旭…見公孫大娘舞西河劍器」与选本 page《觀公孫大娘弟子舞劍器行》序面（有 {{另|昔|往}} 校记——079 判例对照面）——vol222 无源即不引/ws 该页未立源即不引断言；vol216 杜甫飲中八仙歌「張旭{{*|善草書}}三杯草聖傳」注面恰一断言无源只登；V041 酒八仙人面域占只对照断言。「張旭」tj0/hist7/qts10/ws2+「張顛」qts1/hist2 拆账断言。V018 署名 claim 挂 LIKELY 零重开断言。KNOWN 零如实记录第五十六例（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-053-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 两源：页面标点面+底本占位面；CITY 两源；WORLD 三源；PERSON 三源） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-053-scene' AS claim_id, 'source-ws-t300-053' AS source_id, '选本页 <poem> 标点两联面（与存储去行逐字全同断言在生成段——存储即页面面；V018 立诗立源同页——复用零新建；句读式在册零重开不碰）' AS locator, '<poem>
隱隱飛橋隔野煙，石磯西畔問漁船。
桃花盡日隨流水，洞在清谿何處邊。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-053-scene' AS claim_id, 'source-quantangshi-117' AS source_id, 'vol117 转录占位面（=== [[桃花谿]] === {{:桃花谿}}——**底本卷面无此诗正文**判例面恰一断言在生成段；本源本迁移恰新建）' AS locator, '=== [[桃花谿]] ===
{{:桃花谿}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-053-city' AS claim_id, 'source-ws-t300-053' AS source_id, '页头（title/author 行域空首引/notes 行 75%+自引底本精确针 1 页闭域断言+自引样式 146 页闭域断言）+页尾（类目两行块 39 页闭域/vi 跨维 8 页闭域断言；本页 {{唐朝作品}} 零面 313 页闭域对照断言在生成段——整理者动作不升格 V048）' AS locator, '{{header
| title    = 桃花谿
| section  = 
| author   = 張旭
| previous = 
| next     = 
| notes    = {{Textquality|75%}}↑ [[全唐詩/卷117#桃花谿|全唐詩·卷117]]……[[Category:唐詩]]
[[Category:七言絕句]]

[[vi:Đào hoa khê]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-053-city' AS claim_id, 'source-quantangshi-117' AS source_id, 'vol117 張旭六首目次面（清谿泛舟→桃花谿→…→柳的编者编次——「詩六首」目次证据恰新建源承载；V076 「詩六首。」在册域避引断言在生成段）' AS locator, '=== [[清谿泛舟]] ===
{{:清谿泛舟}}

=== [[桃花谿]] ===
{{:桃花谿}}

=== [[山行留客]] ===
{{:山行留客}}

=== [[春遊值雨]] ===
{{:春遊值雨}}

=== [[春草]] ===
{{:春草}}

=== [[柳 (張旭)|柳]] ===
{{:柳 (張旭)}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-053-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑天台两面：景雲司馬承禎面（辞天台还山——window 景雲断言）……元和柳泌面（天台灵草换刺史——window 元和断言）——两案只立该段纪年；V047「何必天台/仕宦疾徑」面域占**只对照不重开**断言在生成段；本源 V015 已立——复用零新建' AS locator, '上召天台山道士司馬承禎，問以陰陽數術，對曰：「道者，損之又損，以至於無為，安肯勞心以學術數乎！」上曰：「理身無為則高矣，如理國何？」對曰：「國猶身也，順物自然而心無所私，則天下理矣。」上歎曰：「廣成之言，無以過也。」承禎固請還山……柳泌言於上曰：「天台山神仙所聚，多靈草，臣雖知之，力不能致，誠得為彼長吏，庶幾可求。」上信之。丁亥，以泌權知台州刺史' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-053-world' AS claim_id, 'source-dushi-xiangzhu-03' AS source_id, '仇注 qss-卷03 桃源注面（「勝槩憶桃源」——**注家隶事非本诗用事断言**；本源 V089 已立——复用零新建）' AS locator, '勝槩憶桃源葢有南遊之志矣與此詩扁舟之説相合' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-053-world' AS claim_id, 'source-dushi-xiangzhu-05' AS source_id, '仇注 qss-卷05 桃源注面（「思桃源内益歎身世拙」——各恰一断言在生成段；本源 V025 已立——复用零新建）' AS locator, '思桃源内益歎身世拙坡陀望鄜畤巖谷{{SK notes|郭作谷巖}}互出没我行已水濵' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-053-person' AS claim_id, 'source-quantangshi-117' AS source_id, 'vol117 编者小传面（嗜酒/張顛/常熟尉/擔夫爭道/鼓吹/公孫大娘六得+「三絕」句 qts 恰一断言——与 V041 xts 诏面**同实异文只对照**断言；切片尾锚断在三絕句避 V076 在册域断言；恰新建源承载）' AS locator, '== 張旭 ==
張旭，蘇州吳人。嗜酒，善草書。每醉後號呼狂走，乃下筆，或以頭濡墨而書，既醒，自視以爲神，世呼爲張顛。初仕爲常熟尉，自言始見公主擔夫爭道，又聞鼓吹而得筆法意，觀公孫大娘舞劒器，乃盡其神。時以李白歌詩，旭草書，及裴旻劒舞爲三絕。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-053-person' AS claim_id, 'source-jiutangshu-wenyuan' AS source_id, '旧唐書文苑賀知章传附張旭面（「吳郡張旭…時人號爲張顛」——两附传籍贯异文并登不裁决断言；jts 之問父三絕别案只登在生成段；本源 V016 已立——复用零新建）' AS locator, '==附 張旭==

時有吳郡張旭，亦與知章相善。旭善草書，而好酒，每醉後號呼狂走，索筆揮灑，變化無窮，若有神助，時人號爲張顛。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-053-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, '新唐書文藝李白传附張旭面（「蘇州吳人…或以頭濡墨而書…傳其法，惟崔邈、顏真卿云」——卷202 在本源 201–203 覆盖内断言；酒八仙人面 V041 已引域占只对照在生成段；本源 V016 已立——复用零新建）' AS locator, '===附 張旭===

　　旭，蘇州吳人。嗜酒，每大醉，呼叫狂走，乃下筆，或以頭濡墨而書，既醒自視，以為神，不可復得也，世呼「張顛」。

　　初，仕為常熟尉，有老人陳牒求判，宿昔又來，旭怒其煩，責之。老人曰：「觀公筆奇妙，欲以藏家爾。」旭因問所藏，盡出其父書，旭視之，天下奇筆也，自是盡其法。旭自言，始見公主擔夫爭道，又聞鼓吹，而得筆法意，觀倡公孫舞《劍器》，得其神。後人論書，歐、虞、褚、陸皆有異論，至旭，無非短者。傳其法，惟崔邈、顏真卿云。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七绝四行 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-053-scene' AS background_id, 'text-work-t300-053-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-053-city' AS background_id, 'text-work-t300-053-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-053-world' AS background_id, 'text-work-t300-053-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-053-person' AS background_id, 'text-work-t300-053-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 100, 'Zhang Xu''s "Peach-Blossom Creek" (work-t300-053) background layers (stage-D poem 81; seven-character quatrain, four lines, bgline mapping 1/1/1/1 — lineage with V088/V095/V098/V099). Dating verdict seventy-fifth: zero windows for this poem — the author has no Tongjian presence at all (name-without-history, asserted) — zero minting. THE BASE-VOLUME FACE IS A TRANSCCLUSION PLACEHOLDER (first precedent): stored lines are byte-identical (line-split-stripped) to the anthology page''s punctuated face and to the json couplets — V018 took the page route (source-ws-t300-053 reused); the four verse lines appear ZERO times in quantangshi/tongjian/histories (asserted) because volume 117 contains only "=== [[桃花谿]] === {{:桃花谿}}" — a transclusion placeholder pointing at this very page. Zero collation markers here mean nothing-to-collate, the mirror of V099''s markers-absent-while-readings-differ. Exactly one new source: source-quantangshi-117 (absent from V018''s 45 established volumes — asserted; fetch-log line asserted), carrying the six-poem table of contents and the editors'' two-line biography, whose "three绝" sentence is the sole quantangshi witness — registered as same-fact-different-wording against the xts-202 imperial-edict face V041 already quoted (comparison only). WORLD = two ledgers: the literary Peachspring allusion has zero Tongjian face (Liu Chen/Ruan Zhao zero everywhere — asserted), while the Tongjian holds two real Tiantai faces quoted with year-window assertions (Sima Chengzhen declining Tiantai, Jingyun; Liu Bi trading Tiantai for a prefectural post, Yuanhe) — each establishing only its own annal segment; V047''s face domain-occupied. Chou commentary Peachspring faces reused (xiangzhu-03/-05) — commentator register, not this poem''s allusion claim. PERSON = three biographies registered (lineage''s fourth regime): Old Tang Book appends "吴郡 Zhang Xu", New Tang Book appends "苏州吴人" (juan 202 inside V016''s source scope — asserted) — native-place variant registered without ruling; the anthology editors'' note quoted via the new source; the calligraphy lineage chain (Gongsun Daniao) decomposed — vol222 and the uncovered anthology page 观公孙大娘… have no source so are not quoted (that page carries a {{另|}} mark — contrast case), the Zuijiu poem annotation face registered only; V041''s Eight-Immortals face comparison-only. Closed-domain ledgers: notes self-citing-base-volume exact form 1 page / style 146 pages; 75%-quality 162; two-line category block 39; vi links 8; this page has no {{唐朝作品}} (313 pages closed domain, contrast with 079); no times/edition lines (curator actions not promoted, V048). KNOWN zero honestly recorded (fifty-sixth instance); body use-ceiling forty-eighth instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 100);
COMMIT;
