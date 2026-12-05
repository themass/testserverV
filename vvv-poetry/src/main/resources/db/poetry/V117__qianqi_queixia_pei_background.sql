-- V117：《贈闕下裴舍人》(work-t300-276·錢起) 四层背景（阶段 D 第 98 首·四框页第一例·回环第八例·两唐书有传对照判例）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V116 已执行
--       （work-t300-276 与其 text-work-t300-276-ws 八行（version_code=ws-raw——V018 立此诗走**页面路**：
--       页源 source-ws-t300-276 已 V018 立（复用——两面复用：POEM/↑锚）；
--       claim-t300-276-text 之 KNOWN 句读式「二月黃鶯飛上林，……羞將白髮對華簪。」在册零重开不碰——
--       本迁移引带框带一作注原面不引句读式；
--       source-zizhi-tongjian-events（V015 立——复用垂拱二年投匭面）；
--       source-xintangshu-wenyi（V016 立——复用 xts-203 附錢起传面）；
--       person-tang-qian-qi（V018 立——PENDING 照登零重开）；
--       **十才子目面「綸與…皆能詩齊名」已 V092 引在册零重开**（域[V092]——互指不引）；
--       **V112 传面/V113 书志面在册零重开**（各域——互指不引）；
--       **本迁移补立一枚 source-quantangshi-239（第二十例）**；
--       判例在册句（V018 诸句读式、V092 十才子面、V093/V097/V111/V112/V113/V114/V115/V116 校记诸面、V101–V116 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v117.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/贈闕下裴舍人.txt（<poem> 四框带一作注面+↑卷239 锚面——两面对入引）
--   +全唐詩 vol239（题锚/收录锚对——回环另一头+109/207 骨架最大不对称+本体四针全零断言）
--   +新唐書 xts-卷203（附錢起传——两唐书有传对照判例首例有传；复用 V016 文艺传源）
--   +通鑑 tj-203（垂拱二年 設匭求仕进面——window 垂拱断言）
--   +选本 json（第 276 首）+V018 存储面重建（剥一作注+剥框拆半==存储八行）
--   +fetch.log（vol239 在册恰一行——链在凭证）
--   +负证（贈闕下裴舍人 ws2/qts2/tj0/hist0·錢起 3/36/0/3·旧唐书錢起零见·闕下 2/16/11/8·
--   舍人 6/92/134/130·紫禁 1/0/0/0·獻賦 1/0/1/2·太后命鑄銅為匭/求仕進者投之/求仕進 tj恰一）
--   +既有迁移引文域逐句查重——在册零重开、复用源在册前提（含 V016 文艺传源）、新源 id 未立前提全部生成时断言。
--   **系年第九十二次判决**：本诗零窗口立年——投匭面只立该段纪年，诗不借——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（SCENE 四框带一作注八行面；CITY ↑锚面+卷239 锚对；
--   WORLD 投匭面；PERSON 附錢起传[复用 V016]）+ 4 background_line（七律 **2/2/2/2**：scene→1,2
--   city→3,4 world→5,6 person→7,8，绑 text-work-t300-276-ws 的 8 行）+ **一枚新建 source**
--   （quantangshi-239——第二十例）+ 不碰 poetry_text_line。
-- 不做：**不裁决四框两读**（照登 V018 取第一枝）；**不裁一作序**（整联倒序也是异文——只登账）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下；
--   **不重开 V092 十才子目面**（互指不引）；**不重开 V112/V113 已立面**（互指不引）；**不复用十才子目入引**。
--
-- 诚实边界（这首的边界是「四处置疑加一联倒序，献赋在史书里是设匭求进在诗里是十年未遇，这个人新史有传旧史无名」）：
--   * **框与一作不裁决**：四框两读、整联倒序异文——V018 取了存储序，本迁移照登其选择；不判哪个对；
--   * **骨架不对称不猜因**：109 标题锚/207 收录锚——差 98 枚是文库收录方式，只登账；
--   * **异域不挪**：投匭求仕进不是献赋未遇的注脚——两朝各归各年；闕下/舍人满库各归各人；
--   * **旧史零面如实**：錢起旧唐书零见——只登账不猜佚失之故；
--   * KNOWN 零如实记录（第七十三例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V116
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 116，不含 117
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-276-%';             -- 空
--   SELECT id FROM poetry_source WHERE id='source-quantangshi-239';     -- 空（本迁移补立）
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-276',
--     'source-zizhi-tongjian-events','source-xintangshu-wenyi');        -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-276-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-276-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-276';                                  -- 8（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-276-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-276-%';  -- 5
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-276'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-276';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-276-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V117_rollback.sql（按 id 全枚举删除；**恰删一枚 source（quantangshi-239——本迁移补立）**；
--   ws-t300-276/tongjian-events/xintangshu-wenyi 系 V018/V015/V016 所立——绝不删；
--   work-t300-276 本体及其 text_line 是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：一枚新建（quantangshi-239——第二十例；附传复用 V016 源） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-quantangshi-239' AS id, '全唐詩·卷239（維基文庫卷页——快照内为 transclusion 骨架）' AS title, NULL AS author, '全唐詩卷二百三十九（维基文库卷页；快照 vol239.txt 5688 chars——109 个==[[标题锚+207 个{{: 收录锚（差 98 枚——本谱系最大不对称——只登账不猜因），诗文本体零枚——正文各在独立页上；钱起传在新唐書卷203 附传（见 source-xintangshu-wenyi——复用））' AS edition, 'https://zh.wikisource.org/wiki/全唐詩/卷239' AS url, '御定全唐詩为公有领域古籍；维基文库卷页为整理层（骨架），录入本本身可能需据扫描版校对，核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'POETRY_COLLECTION_VOL' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-276-scene' AS id, 'BACKGROUND' AS entity_type, '276-scene' AS slug, '眼前：四处置疑加一联倒序' AS title, '四层处境背景（阶段 D 第 98 首·七律 **2/2/2/2**——n=8）；史实句均有逐字引证；**四框页第一例+整联倒序一作面第一例**：本页框恰四枚（鶯/鸝·禁/陌·陰陰/沈沈·懷/懸——V112/V115 三框后第一张四框页）+行内一作注恰一枚「一作「春城紫禁曉陰陰，二月黃鶯飛上林」」整联倒序（V114 整语倒序之外另一形制）——先剥一作注再剥框拆半==存储八行逐字全同断言（照登不裁决）；紫禁 ws恰一余全零诗语零史面断言；**底本回环第八例**：页 ↑卷239 锚入引+fetch 在册恰一行（5688 chars）+109/207 骨架（差 98 枚最大不对称如实登账不猜因）+本体四针全零断言（V109/V111/V112/V113/V114/V115/V116 后第八张回环纸）；**补立单源 source-quantangshi-239（第二十例）**——回滚恰删一枚；**垂拱投匭**：通鑑垂拱二年設匭求仕进面入引（window 垂拱·只立该段纪年·求仕進恰一）——朝廷设匭求献赋与诗里献赋十年未遇坐标对照不坐实（闕下 2/16/11/8·舍人 6/92/134/130 官称满库登账）；系年第九十二次判决·零铸造不变量；**两唐书有传对照判例（首例有传）**：V111 劉長卿/V112 韋應物皆两唐书零名——钱起 xts-203 附传有传（复用 V016 文艺传源·恰零新建）·旧唐书零见/xts 恰三见·十才子目面皆能詩齊名域[V092] 互指零重开；署名 PENDING 照登；正文第二引第六十五例零重开；KNOWN 零如实记录第七十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-276-city' AS id, 'BACKGROUND' AS entity_type, '276-city' AS slug, '这条链：底本已是第八张回环纸' AS title, '四层处境背景（阶段 D 第 98 首·七律 **2/2/2/2**——n=8）；史实句均有逐字引证；**四框页第一例+整联倒序一作面第一例**：本页框恰四枚（鶯/鸝·禁/陌·陰陰/沈沈·懷/懸——V112/V115 三框后第一张四框页）+行内一作注恰一枚「一作「春城紫禁曉陰陰，二月黃鶯飛上林」」整联倒序（V114 整语倒序之外另一形制）——先剥一作注再剥框拆半==存储八行逐字全同断言（照登不裁决）；紫禁 ws恰一余全零诗语零史面断言；**底本回环第八例**：页 ↑卷239 锚入引+fetch 在册恰一行（5688 chars）+109/207 骨架（差 98 枚最大不对称如实登账不猜因）+本体四针全零断言（V109/V111/V112/V113/V114/V115/V116 后第八张回环纸）；**补立单源 source-quantangshi-239（第二十例）**——回滚恰删一枚；**垂拱投匭**：通鑑垂拱二年設匭求仕进面入引（window 垂拱·只立该段纪年·求仕進恰一）——朝廷设匭求献赋与诗里献赋十年未遇坐标对照不坐实（闕下 2/16/11/8·舍人 6/92/134/130 官称满库登账）；系年第九十二次判决·零铸造不变量；**两唐书有传对照判例（首例有传）**：V111 劉長卿/V112 韋應物皆两唐书零名——钱起 xts-203 附传有传（复用 V016 文艺传源·恰零新建）·旧唐书零见/xts 恰三见·十才子目面皆能詩齊名域[V092] 互指零重开；署名 PENDING 照登；正文第二引第六十五例零重开；KNOWN 零如实记录第七十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-276-world' AS id, 'BACKGROUND' AS entity_type, '276-world' AS slug, '这朝代：朝廷设匭求献赋，诗里献赋十年未遇' AS title, '四层处境背景（阶段 D 第 98 首·七律 **2/2/2/2**——n=8）；史实句均有逐字引证；**四框页第一例+整联倒序一作面第一例**：本页框恰四枚（鶯/鸝·禁/陌·陰陰/沈沈·懷/懸——V112/V115 三框后第一张四框页）+行内一作注恰一枚「一作「春城紫禁曉陰陰，二月黃鶯飛上林」」整联倒序（V114 整语倒序之外另一形制）——先剥一作注再剥框拆半==存储八行逐字全同断言（照登不裁决）；紫禁 ws恰一余全零诗语零史面断言；**底本回环第八例**：页 ↑卷239 锚入引+fetch 在册恰一行（5688 chars）+109/207 骨架（差 98 枚最大不对称如实登账不猜因）+本体四针全零断言（V109/V111/V112/V113/V114/V115/V116 后第八张回环纸）；**补立单源 source-quantangshi-239（第二十例）**——回滚恰删一枚；**垂拱投匭**：通鑑垂拱二年設匭求仕进面入引（window 垂拱·只立该段纪年·求仕進恰一）——朝廷设匭求献赋与诗里献赋十年未遇坐标对照不坐实（闕下 2/16/11/8·舍人 6/92/134/130 官称满库登账）；系年第九十二次判决·零铸造不变量；**两唐书有传对照判例（首例有传）**：V111 劉長卿/V112 韋應物皆两唐书零名——钱起 xts-203 附传有传（复用 V016 文艺传源·恰零新建）·旧唐书零见/xts 恰三见·十才子目面皆能詩齊名域[V092] 互指零重开；署名 PENDING 照登；正文第二引第六十五例零重开；KNOWN 零如实记录第七十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-276-person' AS id, 'BACKGROUND' AS entity_type, '276-person' AS slug, '这个人：新史有传旧史无名' AS title, '四层处境背景（阶段 D 第 98 首·七律 **2/2/2/2**——n=8）；史实句均有逐字引证；**四框页第一例+整联倒序一作面第一例**：本页框恰四枚（鶯/鸝·禁/陌·陰陰/沈沈·懷/懸——V112/V115 三框后第一张四框页）+行内一作注恰一枚「一作「春城紫禁曉陰陰，二月黃鶯飛上林」」整联倒序（V114 整语倒序之外另一形制）——先剥一作注再剥框拆半==存储八行逐字全同断言（照登不裁决）；紫禁 ws恰一余全零诗语零史面断言；**底本回环第八例**：页 ↑卷239 锚入引+fetch 在册恰一行（5688 chars）+109/207 骨架（差 98 枚最大不对称如实登账不猜因）+本体四针全零断言（V109/V111/V112/V113/V114/V115/V116 后第八张回环纸）；**补立单源 source-quantangshi-239（第二十例）**——回滚恰删一枚；**垂拱投匭**：通鑑垂拱二年設匭求仕进面入引（window 垂拱·只立该段纪年·求仕進恰一）——朝廷设匭求献赋与诗里献赋十年未遇坐标对照不坐实（闕下 2/16/11/8·舍人 6/92/134/130 官称满库登账）；系年第九十二次判决·零铸造不变量；**两唐书有传对照判例（首例有传）**：V111 劉長卿/V112 韋應物皆两唐书零名——钱起 xts-203 附传有传（复用 V016 文艺传源·恰零新建）·旧唐书零见/xts 恰三见·十才子目面皆能詩齊名域[V092] 互指零重开；署名 PENDING 照登；正文第二引第六十五例零重开；KNOWN 零如实记录第七十三例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-276-scene' AS id, 'bg-276-scene' AS subject_id, 'context' AS property_key, '四框+一作剥离：框恰四枚（鶯/鸝·禁/陌·陰陰/沈沈·懷/懸——四框页第一例）+一作注恰一枚（整联倒序「春城紫禁曉陰陰，二月黃鶯飛上林」——V114 整语倒序之外另一形制）+先剥一作注再剥框拆半==存储八行逐字全同断言（照登不裁决）；紫禁 ws恰一余全零诗语断言；V018 句读式零重开——正文第二引第六十五例；七律 2/2/2/2' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-276-city' AS id, 'bg-276-city' AS subject_id, 'context' AS property_key, '底本回环第八例：页 ↑卷239 锚恰一入引+fetch 在册恰一行+卷239 109/207 骨架（差 98 枚最大不对称如实登账）+本体四针全零断言（{{:指回选本页——V109/V111/V112/V113/V114/V115/V116 后第八张）；补立单源 source-quantangshi-239（第二十例）——回滚恰删一枚其余零删除' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-276-world' AS id, 'bg-276-world' AS subject_id, 'context' AS property_key, '垂拱投匭坐标判例：通鑑垂拱二年設匭求仕进面入引（window 垂拱·只立该段纪年·太后命鑄銅為匭/求仕進者投之/求仕進各恰一）；献赋未遇与投匭求进坐标对照不坐实；闕下 2/16/11/8·舍人 6/92/134/130 官称满库登账；系年第九十二次判决·零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-276-person' AS id, 'bg-276-person' AS subject_id, 'context' AS property_key, '两唐书有传对照判例（首例有传）：xts-203 附錢起传锚+起句吳興人天寶舉進士+與郎士元齊名+終考功郎中入引（复用 V016 source-xintangshu-wenyi 恰零新建）；旧唐书零见/xts 恰三见断言；十才子目面皆能詩齊名域[V092] 零重开互指；署名 PENDING 照登；KNOWN 零如实记录第七十三例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-276-scene' AS subject_id, 'context' AS property_key, 'claim-bg-276-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-276-city' AS subject_id, 'context' AS property_key, 'claim-bg-276-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-276-world' AS subject_id, 'context' AS property_key, 'claim-bg-276-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-276-person' AS subject_id, 'context' AS property_key, 'claim-bg-276-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-276-scene' AS id, 'work-t300-276' AS work_id, 'SCENE' AS layer, '**四框页第一例+整联倒序一作面第一例**：本页 <poem> 校记框**恰四枚**断言（{{另|鶯|鸝}}/{{另|禁|陌}}/{{另|陰陰|沈沈}}/{{另|懷|懸}}——V112 三框/V115 三框之后的四框页第一例）+第二行行内 {{*|一作「春城紫禁曉陰陰，二月黃鶯飛上林」}}恰一枚断言（**整联倒序**异文——首联两句整体倒置；V114 是整语倒序框，此是整联倒序注面——不同形制）；V018 存储取四框第一枝+不用一作序——先剥 {{*|}} 注再剥 {{另|}} 框拆半==存储八行逐字全同断言（照登不裁决）；「紫禁」ws 恰一/余域全零断言——诗语零史面；V018 句读式在册零重开不碰——**正文第二引第六十五例**。七律形制 **2/2/2/2**' AS body_text, 'PRIMARY' AS audience, 'claim-bg-276-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-276-city' AS id, 'work-t300-276' AS work_id, 'CITY' AS layer, '**底本回环第八例**：页注自书 ↑[[全唐詩/卷239#贈闕下裴舍人|全唐詩·卷239]] 恰一入引断言；卷239 在册（fetch 恰一行 5688 chars——链在且卷在）但为 109/207 骨架断言（差 98 枚——本谱系最大不对称——只登账不猜因）+本体四针（二月黃鶯飛上林/春城紫禁曉陰陰/龍池柳色雨中深/羞將白髮對華簪）全零断言：{{:贈闕下裴舍人}} 指回的就是选本页指上去的那张纸（V109 115/V111 147/V112 193/V113 191/V114 190/V115 188/V116 同 188 之后**第八张回环纸**——题锚+收录锚对入引）；**补立单源 source-quantangshi-239（第二十例）**——回滚恰删这一枚，其余复用源零删除断言' AS body_text, 'JUNIOR' AS audience, 'claim-bg-276-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-276-world' AS id, 'work-t300-276' AS work_id, 'WORLD' AS layer, '**垂拱投匭（坐标判例）**：詩有「獻賦十年猶未遇」——通鑑垂拱二年「太后命鑄銅為匭，置之朝堂……其東曰『延恩』，獻賦頌、求仕進者投之」入引断言（window 垂拱断言·各恰一断言·只立该段纪年——献赋在史书里是**朝廷设匭求仕进的官方渠道**）；献赋未遇与投匭求进**坐标对照不坐实**：延恩匭不是钱卷的注脚；「闕下」ws2/qts16/tj11/hist8、「舍人」ws6/qts92/tj134/hist130 断言（官称满库各归各人不挪）。系年第九十二次判决：本诗零窗口立年——投匭面只立该段纪年，诗不借——**零铸造不变量**' AS body_text, 'SENIOR' AS audience, 'claim-bg-276-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-276-person' AS id, 'work-t300-276' AS work_id, 'PERSON' AS layer, '**两唐书有传对照判例（首例有传）**：V111《新年作》劉長卿、V112《滁州西澗》韋應物皆「两唐书零名」——钱起**首例有传**：xts-203「===附 錢起===」+「起，呉興人。天寶中舉進士，與郎士元齊名，時語曰：『前有沈、宋，-[後]-有錢、郎。』終考功郎中。」入引断言（复用 V016 立的 source-xintangshu-wenyi——恰零枚新建复用此源断言）；**旧史零新史有**：錢起旧唐书零见/xts 恰三见断言；**十才子目面 V092 已引零重开**（皆能詩齊名域[V092]断言——互指不引）；署名 person-tang-qian-qi V018 已立 PENDING 照登零重开断言。KNOWN 零如实记录第七十三例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-276-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 四框带一作注八行面；CITY ↑锚面+卷239 锚对；WORLD 投匭面；PERSON 附錢起传[复用 V016]） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-276-scene' AS claim_id, 'source-ws-t300-276' AS source_id, '选本页 <poem> 八行标点面（四框「{{另|鶯|鸝}}」「{{另|禁|陌}}」「{{另|陰陰|沈沈}}」「{{另|懷|懸}}」+行内一作注「一作「春城紫禁曉陰陰，二月黃鶯飛上林」」整联倒序——四框页第一例+一作面第一例硬卡；剥一作注再剥框拆半==存储八行断言在生成段；页源 V018 已立——复用零新建）' AS locator, '<poem>
二月黃{{另|鶯|鸝}}飛上林，春城紫{{另|禁|陌}}曉{{另|陰陰|沈沈}}{{*|一作「春城紫禁曉陰陰，二月黃鶯飛上林」}}。
長樂鐘聲花外盡，龍池柳色雨中深。
陽和不散窮途恨，霄漢長{{另|懷|懸}}捧日新。
獻賦十年猶未遇，羞將白髮對華簪。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-276-city' AS claim_id, 'source-ws-t300-276' AS source_id, '页注 ↑底本锚面（↑[[全唐詩/卷239#贈闕下裴舍人|全唐詩·卷239]]——链在且卷在自证恰一；fetch 恰一行与109/207 骨架+本体零枚账在生成段）' AS locator, '↑ [[全唐詩/卷239#贈闕下裴舍人|全唐詩·卷239]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-276-city' AS claim_id, 'source-quantangshi-239' AS source_id, '卷239 题锚+收录锚对（==[[贈闕下裴舍人]]==+{{:贈闕下裴舍人}}——回环另一头恰一；骨架 109/207 差 98 枚最大不对称断言在生成段；本源本迁移补立——第二十例）' AS locator, '==[[贈闕下裴舍人]]==
{{:贈闕下裴舍人}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-276-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑垂拱二年 設匭求仕进面（「太后命鑄銅為匭」+其東「延恩」+「獻賦頌、求仕進者投之」——献赋的官方渠道恰一；window 垂拱断言·只立该段纪年；求仕進通鑑恰一断言在生成段；与诗的獻賦十年猶未遇只作坐标对照不坐实断言；本源 V015 已立——复用零新建）' AS locator, '太后命鑄銅為匭，置之朝堂，以受天下表疏銘。其東曰「延恩」，獻賦頌、求仕進者投之' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-276-person' AS claim_id, 'source-xintangshu-wenyi' AS source_id, 'xts-203 附錢起传（===附 錢起===+「起，呉興人。天寶中舉進士」+與郎士元齊名+「前有沈、宋…錢、郎」+終考功郎中——**两唐书有传对照判例首例有传**；旧史零新史有断言在生成段；十才子目面 V092 已引零重开互指；本源 V016 已立——复用零新建）' AS locator, '===附 錢起===

　　起，呉興人。天寶中舉進士，與郎士元齊名，時語曰：「前有沈、宋，-{後}-有錢、郎。」終考功郎中。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（七律 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-276-scene' AS background_id, 'text-work-t300-276-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-276-scene' AS background_id, 'text-work-t300-276-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-276-city' AS background_id, 'text-work-t300-276-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-276-city' AS background_id, 'text-work-t300-276-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-276-world' AS background_id, 'text-work-t300-276-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-276-world' AS background_id, 'text-work-t300-276-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-276-person' AS background_id, 'text-work-t300-276-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-276-person' AS background_id, 'text-work-t300-276-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 117, 'The "To Vice Director Pei at the Gate" (work-t300-276, Qian Qi) background layers (stage-D poem 98; seven-character regulated verse, bgline 2/2/2/2). Dating verdict ninety-second: zero windows for the poem — the tong-gui face carries only its own segment-year, the poem borrows none — zero minting. FIRST FOUR-FRAME PAGE + FIRST WHOLE-COUPLET-INVERSION NOTE: exactly four collation frames (鶯/鸝, 禁/陌, 陰陰/沈沈, 懷/懸 — first four-frame page after V112/V115''s three-frame pages, asserted) plus one inline variant note giving the opening couplet in reversed order (一作「春城紫禁曉陰陰，二月黃鶯飛上林」 — a different shape from V114''s reversed-phrase frame, asserted); V018 stored the first branch of each frame and kept the note order, and stripping note-then-frames and splitting is byte-identical to all eight stored lines; registered, not adjudicated. THE CIRCLE, EIGHTH TIME: the page points up to juan-239, present in the snapshot (one fetch line, 5688 chars) yet a 109/207 transclusion skeleton — the largest asymmetry in the family, 98 short, ledgered with cause unguessed — with zero body tokens (four needles asserted); {{:贈闕下裴舍人}} points back at the page that points up. One new source enthroned (twentieth single-source instance); rollback deletes exactly it. TONG-GUI UNDER 垂拱: the poem laments ten years of failed rhapsody-offerings (獻賦十年猶未遇); the Tongjian under 垂拱 2 records the Empress casting bronze boxes for petitions — the eastern one "延恩" for "those offering rhapsodies and seeking office" (window, quoted, only that segment dated — in the histories offering-rhapsody is an official channel; 求仕進 exactly once); coordinates side by side, never glued. FIRST WITH A BIO (contrast): V111 Liu Changqing and V112 Wei Yingwu were both nameless in the Two Tang Histories; Qian Qi has an appended biography in xts-203 (reusing the V016 literary-biographies source — zero new; 錢起 zero in jts / 3 in xts asserted); the Ten-Masters roster was already quoted by V092 (皆能詩齊名 [V092], cross-pointed not reopened). Person node PENDING since V018. Body use-ceiling sixty-fifth. KNOWN zero honestly recorded (seventy-third instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 117);
COMMIT;
