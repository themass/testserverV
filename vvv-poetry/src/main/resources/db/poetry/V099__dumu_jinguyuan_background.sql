-- V099：杜牧《金谷園》(work-t300-079) 四层背景（阶段 D 第 80 首·恰新建两枚 source 判例）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052、V053、V055–V098 已执行
--       （work-t300-079 与其 text-work-t300-079-ws 四行（version_code=ws-raw——V018 立此诗正文走
--       **《全唐詩》卷面路**：source-quantangshi-525（V018 立·锚点「===金谷園===」）；存储四行与 vol525
--       卷面标点面**去行逐字全同**（卷面一行一联；此诗连括记都不需——041 剥括记对照面·生成断言）；
--       =选本 json 两联断言；
--       claim-t300-079-text 之 KNOWN 句读式「繁華事散逐香塵，……落花猶似墮樓人。」在册零重开不碰；
--       source-quantangshi-523（V018 立·vol523 泊秦淮诸首之本——复用互文旁证面）、
--       source-jiutangshu-wenyuan（V016 立·旧唐書文苑 190上/中/下——复用綠珠面）、
--       source-dushi-xiangzhu-03（V089 立）/-05（V025 立）（仇注两卷——复用注家隶事面）、
--       source-zizhi-tongjian-events（V015 立）既有——复用；source-xintangshu-wenyi（V016 立·只 201–203）
--       既有但**本传卷166 不在其内**——**恰新建两枚 source（判例第一枚）**：source-ws-t300-079（页源）+
--       source-xintangshu-166（本传源：传有其面无其源——郑畋有名无传的对偶面）；
--       person-tang-du-mu（V018 挂名 LIKELY——卷面锚不含署名断言照 V018）；判例在册句（V018 诸首句读式
--       含本诗句读式、V015 本紀馬嵬段、V024 西川不救面、V029 宋之問诸面、V031/V038 名位圈两面、V033 辨面、
--       V065 綠珠怨面（通鑑碧玉案——只对照不重开）、V090–V098 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v099.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/金谷園__杜牧_.txt（<poem> 裸四行面无标点而末句「墜樓」实读异于存储/卷面「墮樓」——
--   {{另|}} 零枚·判例第二枚；notes 行三百首前置 2 页闭域；category 四行块——简体「分类」320 页唯一
--   1 页闭域；页头无 times/edition 行）；全唐詩快照卷525（===金谷園=== 锚+两行标点面——与存储逐字
--   全同断言）+卷523（題桃花夫人{{*|即息夫人}}廟「可憐金谷墜樓人」——**同作者互文旁证面**恰一断言）
--   +卷242（張繼《金谷園》转录面——**題同詩異**只登拆账恰一断言）+选本 json（第 79 首）+V018 存储面
--   重建（四行=json=vol525 标点面断言）+fetch.log（523/525 在册凭证只断言不入引）+通鑑 75 卷
--   （**太和制策面**「賢良方正裴休、李郃、李甘、杜牧…二十二人中第」tj 恰一·window 太和断言；**大中
--   遺愛碑面**「詔史館修撰杜牧撰《丹遺愛碑》以紀之」恰一·window 大中断言；綠珠怨面 V065 已引只对照；
--   石崇 tj 零面断言+金谷 tj2 皆财计无关拆账；杜牧 tj4 拆账）+史部 14 文件（**xts-卷166 本传面**
--   「==從郁子 牧==…牧，字牧之，善屬文。第進士，復舉賢良方正。…拜殿中侍御史內供奉。」——恰新建源
--   之本；**jts-卷190中 喬知之綠珠篇面**入引复用 jts-wenyuan；仇注 qss-03/05 石崇隶事两面复用
--   xiangzhu-03/-05；名位圈 xts-201 譎怪面/xts-203 阿房宮面 V095 域占只对照；xts-119「而杜牧謂」
--   无源即不引断言；杜牧 hist6 拆账）+全唐詩负证（两读面拆账各恰一）+既有迁移引文域逐句查重——在册
--   零重开、复用源在册前提全部生成时断言。**系年第七十四次判决**：怀古之作零窗口立年——作者身历两面
--   只立该段纪年——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 9 组逐字引用（SCENE 三源：页面裸面+卷面标点面+互文旁证面；
--   WORLD 三源：jts 綠珠面+仇注两面；PERSON 两源：xts-166 本传面+通鑑两面）+ 4 background_line（七绝四行
--   **1/1/1/1**：scene→1 city→2 world→3 person→4，绑 text-work-t300-079-ws 的 4 行）
--   + **恰两枚新建 source**（source-ws-t300-079+source-xintangshu-166）+ 不碰 poetry_text_line。
-- 不做：**不新建其余 source**（audit 断言恰二枚、回滚恰删此二枚；525/523/jts-wenyuan/xiangzhu-03/05/
--   tongjian-events/wenyi 绝不删）；**不给诗铸 time.span、不写 event.name、不挂 written_during、零
--   poetry_relation 行**——见下。
--
-- 诚实边界（这首的边界是「页面未标校记却实读异、旁证不裁决、典面在注不在史、传在而源无」）：
--   * **实读异照登不裁决**：墮/墜两读各照其面登记——vol523 同作者自用是旁证面不是裁定面；
--   * **注家隶事非本诗用事**：仇注引石崇在杜甫注系统——不假装它注过本诗；本诗用事的历史面（綠珠案）
--     在 jts 有其文——通鑑同案异辞 V065 已引只对照，婢名两说并登；
--   * **类目即类目**：简体「分类」1 页闭域/三行块/notes 异形序闭域都是整理者动作——不升格（V048）；
--   * **同名卷面只登不引**：vol242 張繼《金谷園》是快照事实——非本诗——只拆账；
--   * **太和/大中两通鑑面只立该段纪年**：作者身历之事——与本诗（咏金谷）写作年代无一字可系；
--   * **本传面是 xts 家传编次**：「從郁子 牧」——列传位次也是史料；xts-119 杜牧评白居易面无源即不引——
--     不假装有源；
--   * 「通鑑无名面/石崇零面」严格限于本地快照——不排除他书另有记载（无快照即不能说）；
--   * KNOWN 零如实记录（第五十五例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V042/V047–V049/V052/V053/V055–V098
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 98，不含 99
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-079-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-079','source-xintangshu-166');  -- 空（两枚新建）
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-525','source-quantangshi-523',
--          'source-jiutangshu-wenyuan','source-dushi-xiangzhu-03','source-dushi-xiangzhu-05',
--          'source-zizhi-tongjian-events');                             -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-079-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-079-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-079';                                  -- 4（1/1/1/1 绑四行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-079-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_source WHERE id IN ('source-quantangshi-525','source-quantangshi-523',
--          'source-ws-t300-079','source-xintangshu-166');               -- 各恰 1（525/523 未增——两枚新立）
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-079'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-079';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-079-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V099_rollback.sql（按 id 全枚举删除；**恰删 source-ws-t300-079+source-xintangshu-166
--   两枚**——本迁移唯一新建；525/523 系 V018 所立、jts-wenyuan/xintangshu-wenyi 系 V016 所立、
--   xiangzhu-03/-05 系 V089/V025 所立、tongjian-events 系 V015 所立——绝不删；
--   work-t300-079 本体与其 text_line 4 行都是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：恰新建两枚（V095/V098 一页一枚的对偶升级——判例第一枚） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-ws-t300-079' AS id, '维基文库《唐詩三百首》页面：金谷園' AS title, NULL AS author, '全唐詩' AS edition, 'https://zh.wikisource.org/wiki/金谷園__杜牧_.txt' AS url, '维基文库录入本，公有领域古籍。本行由 emit_v099.py 对 /tmp/src-dl 快照逐字定位。此诗 V018 立正文用的是《御定全唐詩》卷525（source-quantangshi-525，version_code vol-raw，锚点「===金谷園===」）——三面账：存储面（=选本 json 两联）与 vol525 卷面标点面**去行逐字全同**断言（卷面一行一联；此诗连括记都不需）；选本页 <poem> 面是**裸四行无标点+实读异面**（「落花猶似墜樓人」vs 存储「墮樓」——页面 {{另|}} 零枚·判例第二枚；「墜樓」形另有 vol523 同作者杜牧自用旁证面——照登不裁决）。notes 行三百首前置（2 页闭域）、category 四行含简体「分类」320 页唯一（1 页闭域）——整理者动作只登记。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'ANTHOLOGY_PAGE' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-xintangshu-166' AS id, '《新唐書》列傳第九十一 賈杜令狐（卷166）' AS title, '歐陽修、宋祁等' AS author, '维基文库录入本（页头 {{textquality|25%}} 标注照登；引文逐字摘自 wikitext）' AS edition, 'https://zh.wikisource.org/wiki/新唐書/卷166' AS url, '公有领域正史。本卷不在 V016 source-xintangshu-wenyi（卷201–203 文艺）覆盖内——杜牧本传（==從郁子 牧==）在卷166 家传编次里，**本传有其面而快照源系统无其源**——本迁移恰新建此枚（郑畋「通鑑有名而史部无传」的对偶面：史部有传而快照无源）。25% 页面标注照登——录入质量如实记账。核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'OFFICIAL_HISTORY' AS source_kind, 'HIGH' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-079-scene' AS id, 'BACKGROUND' AS entity_type, '079-scene' AS slug, '眼前：四行与一枚未标异字' AS title, '四层处境背景（阶段 D 第 80 首·七绝四行 **1/1/1/1**——V088/V095/V098 同形制谱系）；史实句均有逐字引证；**恰新建两枚 source（判例第一枚）**：source-ws-t300-079 页源（V018 走卷面路 source-quantangshi-525 复用）+ source-xintangshu-166（杜牧本传在卷166 而 V016 文艺源只 201–203——传有其面无其源·郑畋有名无传的对偶面）·audit 恰二 INSERT/回滚恰删二枚·复用六枚（525/523/jts-wenyuan/仇注 03/05/通鑑）零新建；**页面零校记而正文实读异（判例第二枚）**（页面裸四行无标点+「落花猶似墜樓人」异于存储/vol525「墮樓」·{{另|}} 零枚断言·两读面各只一面拆账）+**互文旁证面（判例第一枚）**（vol523 杜牧《題桃花夫人廟》自用「可憐金谷墜樓人」恰一断言——照登不裁决）；存储四句连读=vol525 标点面（一行一联）去行逐字全同断言=json 两联断言（连括记都不需——041 对照面）；**用事零面**（石崇通鑑零面断言——tj 金谷×2 皆财计无关只登拆账·石崇 tj0/hist2（皆仇注引）/qts1 拆账；綠珠案 jts《綠珠篇》面入引复用 jts-wenyuan+通鑑綠珠怨面 V065 域占同案异辞只对照不重开断言·窈娘/碧玉两说并登不裁决；仇注隶事两面复用 xiangzhu-03/-05——注家隶事非本诗用事断言）；**本传面三制第三制**（崔顥锚在面 V097/鄭畋有名无传 V098/杜牧传在而该卷从未源化——xts-166 新立源入引·字牧之锚恰一断言）；**两源并登一事**（xts 传復舉賢良方正 vs 通鑑太和制策二十二人中第·window 太和）+大中遺愛碑面（window 大中·史館修撰官位面）；名位圈 xts-201/203 V095 域占只对照·xts-119 无源即不引断言·杜牧 tj4/hist6/qts13/ws12 拆账；**題同詩異只登拆账**（vol242 張繼同名转录面恰一断言只登不引）；notes 行三百首前置 2 页闭域·简体「分类」320 页唯一 1 页闭域·三行块5 页/七绝 42/怀古 10/{{唐朝作品}} 313 页闭域·页头无 times/edition 行断言（整理者动作不升格 V048）；**系年第七十四次判决**（怀古之作零窗口立年·作者身历两面只立该段纪年——零铸造不变量）；正文第二引第四十七例零重开；KNOWN 零如实记录第五十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-079-city' AS id, 'BACKGROUND' AS entity_type, '079-city' AS slug, '这座城：两枚新源与同名卷面' AS title, '四层处境背景（阶段 D 第 80 首·七绝四行 **1/1/1/1**——V088/V095/V098 同形制谱系）；史实句均有逐字引证；**恰新建两枚 source（判例第一枚）**：source-ws-t300-079 页源（V018 走卷面路 source-quantangshi-525 复用）+ source-xintangshu-166（杜牧本传在卷166 而 V016 文艺源只 201–203——传有其面无其源·郑畋有名无传的对偶面）·audit 恰二 INSERT/回滚恰删二枚·复用六枚（525/523/jts-wenyuan/仇注 03/05/通鑑）零新建；**页面零校记而正文实读异（判例第二枚）**（页面裸四行无标点+「落花猶似墜樓人」异于存储/vol525「墮樓」·{{另|}} 零枚断言·两读面各只一面拆账）+**互文旁证面（判例第一枚）**（vol523 杜牧《題桃花夫人廟》自用「可憐金谷墜樓人」恰一断言——照登不裁决）；存储四句连读=vol525 标点面（一行一联）去行逐字全同断言=json 两联断言（连括记都不需——041 对照面）；**用事零面**（石崇通鑑零面断言——tj 金谷×2 皆财计无关只登拆账·石崇 tj0/hist2（皆仇注引）/qts1 拆账；綠珠案 jts《綠珠篇》面入引复用 jts-wenyuan+通鑑綠珠怨面 V065 域占同案异辞只对照不重开断言·窈娘/碧玉两说并登不裁决；仇注隶事两面复用 xiangzhu-03/-05——注家隶事非本诗用事断言）；**本传面三制第三制**（崔顥锚在面 V097/鄭畋有名无传 V098/杜牧传在而该卷从未源化——xts-166 新立源入引·字牧之锚恰一断言）；**两源并登一事**（xts 传復舉賢良方正 vs 通鑑太和制策二十二人中第·window 太和）+大中遺愛碑面（window 大中·史館修撰官位面）；名位圈 xts-201/203 V095 域占只对照·xts-119 无源即不引断言·杜牧 tj4/hist6/qts13/ws12 拆账；**題同詩異只登拆账**（vol242 張繼同名转录面恰一断言只登不引）；notes 行三百首前置 2 页闭域·简体「分类」320 页唯一 1 页闭域·三行块5 页/七绝 42/怀古 10/{{唐朝作品}} 313 页闭域·页头无 times/edition 行断言（整理者动作不升格 V048）；**系年第七十四次判决**（怀古之作零窗口立年·作者身历两面只立该段纪年——零铸造不变量）；正文第二引第四十七例零重开；KNOWN 零如实记录第五十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-079-world' AS id, 'BACKGROUND' AS entity_type, '079-world' AS slug, '这个天下：金谷典面的有与无' AS title, '四层处境背景（阶段 D 第 80 首·七绝四行 **1/1/1/1**——V088/V095/V098 同形制谱系）；史实句均有逐字引证；**恰新建两枚 source（判例第一枚）**：source-ws-t300-079 页源（V018 走卷面路 source-quantangshi-525 复用）+ source-xintangshu-166（杜牧本传在卷166 而 V016 文艺源只 201–203——传有其面无其源·郑畋有名无传的对偶面）·audit 恰二 INSERT/回滚恰删二枚·复用六枚（525/523/jts-wenyuan/仇注 03/05/通鑑）零新建；**页面零校记而正文实读异（判例第二枚）**（页面裸四行无标点+「落花猶似墜樓人」异于存储/vol525「墮樓」·{{另|}} 零枚断言·两读面各只一面拆账）+**互文旁证面（判例第一枚）**（vol523 杜牧《題桃花夫人廟》自用「可憐金谷墜樓人」恰一断言——照登不裁决）；存储四句连读=vol525 标点面（一行一联）去行逐字全同断言=json 两联断言（连括记都不需——041 对照面）；**用事零面**（石崇通鑑零面断言——tj 金谷×2 皆财计无关只登拆账·石崇 tj0/hist2（皆仇注引）/qts1 拆账；綠珠案 jts《綠珠篇》面入引复用 jts-wenyuan+通鑑綠珠怨面 V065 域占同案异辞只对照不重开断言·窈娘/碧玉两说并登不裁决；仇注隶事两面复用 xiangzhu-03/-05——注家隶事非本诗用事断言）；**本传面三制第三制**（崔顥锚在面 V097/鄭畋有名无传 V098/杜牧传在而该卷从未源化——xts-166 新立源入引·字牧之锚恰一断言）；**两源并登一事**（xts 传復舉賢良方正 vs 通鑑太和制策二十二人中第·window 太和）+大中遺愛碑面（window 大中·史館修撰官位面）；名位圈 xts-201/203 V095 域占只对照·xts-119 无源即不引断言·杜牧 tj4/hist6/qts13/ws12 拆账；**題同詩異只登拆账**（vol242 張繼同名转录面恰一断言只登不引）；notes 行三百首前置 2 页闭域·简体「分类」320 页唯一 1 页闭域·三行块5 页/七绝 42/怀古 10/{{唐朝作品}} 313 页闭域·页头无 times/edition 行断言（整理者动作不升格 V048）；**系年第七十四次判决**（怀古之作零窗口立年·作者身历两面只立该段纪年——零铸造不变量）；正文第二引第四十七例零重开；KNOWN 零如实记录第五十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-079-person' AS id, 'BACKGROUND' AS entity_type, '079-person' AS slug, '这个人：传在而源无的那一卷' AS title, '四层处境背景（阶段 D 第 80 首·七绝四行 **1/1/1/1**——V088/V095/V098 同形制谱系）；史实句均有逐字引证；**恰新建两枚 source（判例第一枚）**：source-ws-t300-079 页源（V018 走卷面路 source-quantangshi-525 复用）+ source-xintangshu-166（杜牧本传在卷166 而 V016 文艺源只 201–203——传有其面无其源·郑畋有名无传的对偶面）·audit 恰二 INSERT/回滚恰删二枚·复用六枚（525/523/jts-wenyuan/仇注 03/05/通鑑）零新建；**页面零校记而正文实读异（判例第二枚）**（页面裸四行无标点+「落花猶似墜樓人」异于存储/vol525「墮樓」·{{另|}} 零枚断言·两读面各只一面拆账）+**互文旁证面（判例第一枚）**（vol523 杜牧《題桃花夫人廟》自用「可憐金谷墜樓人」恰一断言——照登不裁决）；存储四句连读=vol525 标点面（一行一联）去行逐字全同断言=json 两联断言（连括记都不需——041 对照面）；**用事零面**（石崇通鑑零面断言——tj 金谷×2 皆财计无关只登拆账·石崇 tj0/hist2（皆仇注引）/qts1 拆账；綠珠案 jts《綠珠篇》面入引复用 jts-wenyuan+通鑑綠珠怨面 V065 域占同案异辞只对照不重开断言·窈娘/碧玉两说并登不裁决；仇注隶事两面复用 xiangzhu-03/-05——注家隶事非本诗用事断言）；**本传面三制第三制**（崔顥锚在面 V097/鄭畋有名无传 V098/杜牧传在而该卷从未源化——xts-166 新立源入引·字牧之锚恰一断言）；**两源并登一事**（xts 传復舉賢良方正 vs 通鑑太和制策二十二人中第·window 太和）+大中遺愛碑面（window 大中·史館修撰官位面）；名位圈 xts-201/203 V095 域占只对照·xts-119 无源即不引断言·杜牧 tj4/hist6/qts13/ws12 拆账；**題同詩異只登拆账**（vol242 張繼同名转录面恰一断言只登不引）；notes 行三百首前置 2 页闭域·简体「分类」320 页唯一 1 页闭域·三行块5 页/七绝 42/怀古 10/{{唐朝作品}} 313 页闭域·页头无 times/edition 行断言（整理者动作不升格 V048）；**系年第七十四次判决**（怀古之作零窗口立年·作者身历两面只立该段纪年——零铸造不变量）；正文第二引第四十七例零重开；KNOWN 零如实记录第五十五例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-079-scene' AS id, 'bg-079-scene' AS subject_id, 'context' AS property_key, '三面账+页面零校记而正文实读异（判例第二枚）：存储四句连读=vol525 标点面去行逐字全同断言=json 两联断言；页面裸四行无标点+「墜樓」实读断言（{{另|}} 零枚）；两读面拆账各恰一断言；互文旁证面（判例第一枚：vol523 同作者杜牧自用「可憐金谷墜樓人」恰一断言——照登不裁决）；正文第二引第四十七例零重开（V018 句读式不重开断言）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-079-city' AS id, 'bg-079-city' AS subject_id, 'context' AS property_key, '恰新建两枚 source（判例第一枚）：source-ws-t300-079 页源+source-xintangshu-166 本传源（本传有面而无其源——V016 文艺源只 201–203 断言）；audit 恰二 INSERT/回滚恰删二枚+复用六枚零删除断言；題同詩異只登拆账（vol242 張繼同名转录面恰一断言）；notes 三百首前置 2 页闭域断言；简体「分类」320 页唯一 1 页闭域断言（整理者动作不升格 V048）；三行块 5/七绝 42/怀古 10/{{唐朝作品}} 313 页闭域+页头无 times/edition 行断言' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-079-world' AS id, 'bg-079-world' AS subject_id, 'context' AS property_key, '用事零面（咏史诗的 WORLD=典的历史）：石崇通鑑零面断言（tj 金谷×2 皆财计无关只登拆账）；石崇 tj0/hist2（皆仇注引面）/qts1 拆账；綠珠案 jts 喬知之《綠珠篇》面入引（复用 jts-wenyuan·域空首引）+通鑑綠珠怨面 V065 域占同案异辞只对照不重开断言（窈娘/碧玉两说并登不裁决）；仇注隶事两面复用 xiangzhu-03/-05——注家隶事非本诗用事断言；系年第七十四次判决（怀古之作零窗口立年——零铸造不变量）' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-079-person' AS id, 'bg-079-person' AS subject_id, 'context' AS property_key, '本传面（三制第三制：崔顥锚在面/鄭畋有名无传/杜牧传在卷166 而该卷从未被源化）：source-xintangshu-166 恰新建之另一半断言；传「復舉賢良方正」与通鑑太和制策面两源并登一事不裁决断言（window 太和）；大中遺愛碑面入引（window 大中——史館修撰官位面）；xts-201/203 名位圈 V095 域占只对照断言；xts-119「而杜牧謂」无源即不引断言；杜牧 tj4/hist6/qts13/ws12 拆账；V018 署名 LIKELY 零重开；KNOWN 零如实记录第五十五例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-079-scene' AS subject_id, 'context' AS property_key, 'claim-bg-079-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-079-city' AS subject_id, 'context' AS property_key, 'claim-bg-079-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-079-world' AS subject_id, 'context' AS property_key, 'claim-bg-079-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-079-person' AS subject_id, 'context' AS property_key, 'claim-bg-079-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-079-scene' AS id, 'work-t300-079' AS work_id, 'SCENE' AS layer, '**三面账+页面零校记而正文实读异（判例第二枚）**：存储四句连读=vol525 卷面标点面（一行一联）**去行逐字全同**断言（041 须剥括记方全同——此诗连括记都不需）=选本 json 两联断言；页面 <poem> 面是**裸四行无标点面**+末句「落花猶似**墜**樓人」异于存储/卷面「**墮**樓」——页面 {{另|}} **零枚**断言。拆账：页面读「落花猶似墜樓人」只此页（qts/tj/hist 全零断言）、正读「落花猶似墮樓人」只 vol525 断言。**互文旁证面（判例第一枚：同作者他诗在快照内为异读作旁证）**：vol523 杜牧《題桃花夫人{{*|即息夫人}}廟》「至竟息亡緣底事，可憐金谷墜樓人。」恰一断言——「墜樓」形快照内有杜牧自用一面，**照登不裁决**（旁证不是裁定）。**正文第二引第四十七例**：V018 句读式「繁華事散逐香塵，……落花猶似墮樓人。」一引在先零重开硬断言——本迁移引存原样两面（页面裸面+卷面标点面）。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-079-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-079-city' AS id, 'work-t300-079' AS work_id, 'CITY' AS layer, '**恰新建两枚 source（判例第一枚）**：source-ws-t300-079（选本页·V018 走《全唐詩》卷面路——source-quantangshi-525 V018 立复用——页面无源，本迁移立页源）+ source-xintangshu-166（新唐書卷166 列傳第九十一 賈杜令狐——**杜牧本传在而 V016 文艺源只覆盖 201–203——本传有其面而无其源**；郑畋「有名无传」的对偶面）。audit 断言恰二枚 source INSERT、回滚恰删此二枚；复用六枚（525/523/jts-wenyuan/仇注 03/05/通鑑）零新建零删除。**題同詩異只登拆账**：vol242 張繼《金谷園》转录面恰一断言（只登不引）；「金谷」qts9（020/021/027/028/242×3/523/525）拆账。形制异形面：notes 行 {{唐詩三百首}}在前+{{Textquality|50%}}在后 **2 页闭域**（另一页何滿子張祜）断言；category 四行块——第四行「[[分类:洛陽相關作品]]」为 320 页**唯一简体「分类」**（1 页闭域断言——整理者动作不升格 V048）；三行块 5 页闭域/七绝 42/怀古 10 断言；{{唐朝作品}} 313 页闭域断言；页头无 times/edition 行断言。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-079-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-079-world' AS id, 'work-t300-079' AS work_id, 'WORLD' AS layer, '**用事零面（咏史诗的 WORLD=典的历史）**：金谷園为西晋石崇别墅——**石崇通鑑零面**断言：tj「金谷」×2 皆无关（tj-244 宰相不宜兼金谷瑣碎财计面+tj-264 善治金谷——只登拆账断言）；「石崇」tj0/hist2（皆仇注引面）/qts1（vol539）拆账断言。**綠珠案两史有面**：旧唐書文苑喬知之面入引（「知之有侍婢曰窈娘…因作《綠珠篇》以寄情…婢感憤自殺。」——复用 source-jiutangshu-wenyuan断言·域空首引）；通鑑「知之作《綠珠怨》詩以寄之，碧玉赴井死。」V065 已引——**同案异辞只对照不重开**断言（婢名窈娘/碧玉两说并登不裁决；jts 恰一/tj 恰一拆账）。**仇注注面**：快照石崇唯一正面是仇兆鰲杜甫注两处隶事（《思歸引》/《大雅吟》复用 source-dushi-xiangzhu-03/-05 断言）——**注家隶事非本诗用事断言**只登；同一注系统还引杜牧（樂游原望昭陵句）。**系年第七十四次判决**：本诗怀古之作零通鑑窗口立年（典在唐前）——作者身历两通鑑面在 PERSON 层只立该段纪年——**零铸造不变量**。' AS body_text, 'SENIOR' AS audience, 'claim-bg-079-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-079-person' AS id, 'work-t300-079' AS work_id, 'PERSON' AS layer, '**本传面（三制第三制）**：崔顥锚在面（V097）、鄭畋有名无传（V098）、杜牧**传在而该卷从未被源化**——恰新建 source-xintangshu-166 之另一半：「==從郁子 牧==…牧，字牧之，善屬文。第進士，復舉賢良方正。…拜殿中侍御史內供奉。」（本传在卷166 賈餞杜牧令狐家传——「從郁子 牧」编次面断言·域空首引）。**两源并登一事**：xts 传「復舉賢良方正」与通鑑太和制策面「賢良方正裴休、李郃、李甘、杜牧…二十二人中第」（window 太和断言）一事两录——并登不裁决断言；大中遺愛碑面「詔史館修撰杜牧撰《丹遺愛碑》以紀之」（window 大中断言——作者史館修撰官位面）。**只登不引面**：xts-201「譎怪則李賀、杜牧、李商隱」/xts-203 阿房宮面 V095 已引域占只对照断言；xts-119 白居易传「而杜牧謂」评点面——卷119 无源即不引断言。「杜牧」tj4/hist6/qts13/ws12 拆账断言。V018 署名 claim 挂 LIKELY 零重开（卷面锚不含署名断言照 V018）。KNOWN 零如实记录第五十五例（audit 反向断言）。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-079-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 三源：页面裸面+卷面标点面+互文旁证面；WORLD 三源；PERSON 两源） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-079-scene' AS claim_id, 'source-ws-t300-079' AS source_id, '选本页 <poem> 裸四行面（无标点+末句「墜樓」——**页面零校记而正文实读异**判例面在面内；V018 句读式零重开不碰；此页源本迁移新立——两枚恰新建之一）' AS locator, '<poem>
繁華事散逐香塵
流水無情草自春
日暮東風怨啼鳥
落花猶似墜樓人
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-079-scene' AS claim_id, 'source-quantangshi-525' AS source_id, 'vol525 卷面两联标点面（一行一联；「墮樓」正读——与存储四句连读去行全同断言在生成段；V018 立正文即取此卷面——复用零新建；句读式在册零重开）' AS locator, '繁華事散逐香塵，流水無情草自春。
日暮東風怨啼鳥，落花猶似墮樓人。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-079-scene' AS claim_id, 'source-quantangshi-523' AS source_id, 'vol523 杜牧《題桃花夫人{{*|即息夫人}}廟》面（**互文旁证面**：同作者他诗自用「墜樓」形恰一断言——照登不裁决；本源 V018 已立——复用零新建）' AS locator, '細腰宮裏露桃新，脈脈無言度幾春。
至竟息亡緣底事，可憐金谷墜樓人。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-079-city' AS claim_id, 'source-ws-t300-079' AS source_id, '页头（title/author 行域空首引/notes 行三百首在前+50% 在后——2 页闭域异形制断言）+category 四行（第四行简体「分类」320 页唯一 1 页闭域断言/三行块 5 页/七绝 42/怀古 10 闭域断言——整理者动作不升格 V048；vol242 張繼同名转录面只登拆账在生成段）' AS locator, '{{header
| title    = 金谷園
| section  = 
| author   = 杜牧
| previous = 
| next     = 
| notes    = {{唐詩三百首}}{{Textquality|50%}}……[[Category:唐詩]]
[[Category:七言絕句]]
[[Category:懷古詩]]
[[分类:洛陽相關作品]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-079-world' AS claim_id, 'source-jiutangshu-wenyuan' AS source_id, '旧唐書文苑喬知之面（《綠珠篇》寄情婢死——jts 路；通鑑綠珠怨面 V065 已引**同案异辞只对照**不重开断言在生成段：婢名窈娘/碧玉两说并登不裁决；本源 V016 已立——复用零新建）' AS locator, '知之有侍婢曰窈娘，美麗善歌舞，爲武承嗣所奪。知之怨惜，因作《綠珠篇》以寄情，密送與婢，婢感憤自殺。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-079-world' AS claim_id, 'source-dushi-xiangzhu-03' AS source_id, '仇注 qss-卷03 石崇《思歸引》隶事面（**注家隶事非本诗用事断言**——石崇通鑑零面对照面；本源 V089 已立——复用零新建）' AS locator, '石崇思歸引高歌凌雲兮樂餘年' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-079-world' AS claim_id, 'source-dushi-xiangzhu-05' AS source_id, '仇注 qss-卷05 石崇《大雅吟》隶事面……同一注系统引杜牧面（杜甫注里杜牧被引——只登；本源 V025 已立——复用零新建）' AS locator, '石崇大雅吟啟土萬里志在翼亮……後來杜牧亦有樂游原上望昭陵之句葢昭陵之時士無不遇之歎也' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-079-person' AS claim_id, 'source-xintangshu-166' AS source_id, '新唐書卷166 本传面（==從郁子 牧== 锚+「牧，字牧之…復舉賢良方正」——**本传在而 V016 文艺源只 201–203：传有其面无其源**——恰新建两枚之二·域空首引；家传编次面断言在生成段）' AS locator, '==從郁子 牧==

牧，字牧之，善屬文。第進士，復舉賢良方正。沈傳師表為江西團練府巡官，又為牛僧孺淮南節度府掌書記。擢監察御史，移疾分司東都，以弟顗病棄官。復為宣州團練判官，拜殿中侍御史內供奉。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-079-person' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑身历两面：太和制策面（与 xts 传「復舉賢良方正」**两源并登一事**不裁决·window 太和断言）……大中遺愛碑面（史館修撰官位面·window 大中断言）；名位圈 xts-201/203 V095 域占只对照在生成段；本源 V015 已立——复用零新建' AS locator, '賢良方正裴休、李郃、李甘、杜牧、馬植、崔璵、王式、崔慎由等二十二人中第……詔史館修撰杜牧撰《丹遺愛碑》以紀之' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七绝四行 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-079-scene' AS background_id, 'text-work-t300-079-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-079-city' AS background_id, 'text-work-t300-079-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-079-world' AS background_id, 'text-work-t300-079-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-079-person' AS background_id, 'text-work-t300-079-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 99, 'Du Mu''s "Golden Garden Valley" (work-t300-079) background layers (stage-D poem 80; seven-character quatrain, four lines, bgline mapping 1/1/1/1 — same lineage as V088/V095/V098). Dating verdict seventy-fourth: a historical-reflection poem mints no year at all (the allusion predates Tang); the author''s two Tongjian faces establish only their own segments (Taihe zhice listing; Dazhong stele commission) — zero minting. NEW SOURCES, exactly TWO (first instance of the shape): source-ws-t300-079 (anthology page — V018 established the poem via Quanshi volume 525, reused) and source-xintangshu-166 (New Tang Book juan 166, the贾-Du-令狐 cluster biography — Du Mu HAS a transmitted biography but V016''s literary-biographies source covers only juan 201-203: biography present, source absent — the mirror of Zheng Tian''s name-present-biography-absent face in V098). PAGE WITHOUT COLLATION MARKERS YET THE BODY TEXT DIFFERS (second instance): stored lines are byte-identical to vol525 WITH punctuation (no bracket-stripping even needed, unlike 041) and to the json couplets; the page is a bare four-line face without punctuation and reads "落花猶似墜樓人" vs stored/volume "墮樓" — zero {{另|}} markers. INTERTEXTUAL CORROBORATION (first precedent): vol523, Du Mu''s own "Inscribing the Temple of the Peach-Blossom Lady", uses "可憐金谷墜樓人" — the variant form has a same-author witness inside the snapshot; registered, not adjudicated. ALLUSION ZERO-FACE WORLD: Shi Chong appears zero times in the Tongjian (both "金谷" hits are unrelated finance passages); the Green Pearl case exists in both histories — the Old Tang Book Qiao Zhizhi "Pearl Song" face is quoted (source-jiutangshu-wenyuan reused) while the Tongjian "Green Pearl Lament" face is already V065''s (same affair, variant wording, ledgered comparison only; the maid''s name 窈娘/碧玉 registered both ways without ruling); the only Shi Chong faces in the snapshot are two Chou Shaozhao commentary allusions inside Du Fu''s annotations (reused xiangzhu-03/-05) — a commentator''s register, not a claim about this poem. PERSON: three-regime completion — Cui Hao anchor-present (V097), Zheng Tian name-without-biography (V098), Du Mu biography-present-but-that-juan-never-sourced (new xts-166 source); juan-166 biography face quoted (字牧之 anchor unique) and the Tongjian Taihe zhice face is a second source for the same event the biography mentions (两源并登 without ruling); Dazhong stele face gives the Historiographical Office role; the V095 rank-circle faces are domain-occupied comparison only, and the juan-119 Bai Juyi chapter face quoting Du Mu is not quoted because that juan has no source (source-absent non-quotation). KNOWN zero honestly recorded (fifty-fifth instance); body use-ceiling forty-seventh instance.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 99);
COMMIT;
