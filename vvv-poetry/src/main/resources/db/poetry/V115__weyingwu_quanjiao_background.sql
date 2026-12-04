-- V115：《寄全椒山中道士》(work-t300-285·韋應物) 四层背景（阶段 D 第 96 首·三框谱系续枚·回环第六例·寄题无主判例）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V114 已执行
--       （work-t300-285 与其 text-work-t300-285-ws 八行（version_code=ws-raw——V018 立此诗走**页面路**：
--       页源 source-ws-t300-285 已 V018 立（复用——三次复用：POEM/↑锚/题面三面）；
--       claim-t300-285-text 之 KNOWN 句读式「今朝郡齋冷，……何處尋行跡。」在册零重开不碰——
--       本迁移引带框原面不引句读式；
--       source-zizhi-tongjian-events（V015 立——复用咸亨三年邢文偉面）；
--       person-tang-wei-yingwu（V018 立——PENDING 照登零重开）；
--       **V112 传面（稱陶韋云/三衛郎事明皇/嶠爲滁州別駕）在册零重开**（域[V112]——互指不引）；
--       **V113 书志面（集十卷今編詩十卷）在册零重开**（域[V113]——互指不引）；
--       **V110 自白面「若韋應物…史家逸其行事」在册零重开**（域[V110]——互指不引）；
--       **V114 假消息面（朱泚至長安/奉天破矣）在册零重开**（域[V114]——互指不引）；
--       **本迁移补立一枚 source-quantangshi-188（第十九例）**；
--       判例在册句（V018 诸句读式、V093/V097/V111/V112/V113/V114 校记诸面、V101–V114 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v115.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/寄全椒山中道士.txt（<poem> 三框面+↑卷188 锚面+title 题面——三面入引）
--   +全唐詩 vol188（题锚/收录锚对——回环另一头+63/64 骨架+本体五针全零断言）
--   +全唐詩 vol815（秋風落葉滿空山恰一——同句异域他诗面只登账不引）
--   +通鑑 tj-202（咸亨三年 邢文偉減供膳諫太子面——window 咸亨断言）
--   +选本 json（第 285 首）+V018 存储面重建（三框剥枝拆半==存储八行）
--   +fetch.log（vol188 在册恰一行——链在凭证）
--   +负证（寄全椒山中道士 ws2/qts2/tj0/hist0·全椒 2/2/1/0·邢文偉 tj5/hist0·落葉滿空山连写 0/1/0/0·
--   忽念山中客/煮白石/一瓢酒/荆薪 ws1 余全零·一瓢 2/2/0/0·道士 5/116/36/12 大词登账）
--   +既有迁移引文域逐句查重——在册零重开、复用源在册前提、新源 id 未立前提全部生成时断言。
--   **系年第九十次判决**：本诗零窗口立年——谏臣面只立该段纪年，诗不借——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（SCENE 三框八行面；CITY ↑锚面+卷188 锚对；
--   WORLD 邢文偉面；PERSON 页题面）+ 4 background_line（八行律诗 **2/2/2/2**：scene→1,2
--   city→3,4 world→5,6 person→7,8，绑 text-work-t300-285-ws 的 8 行）+ **一枚新建 source**
--   （quantangshi-188——第十九例）+ 不碰 poetry_text_line。
-- 不做：**不裁决三框两读**（照登 V018 取第一枝）；**不并同句**（落葉滿空山 与 vol815 他诗不校不并）；
--   **不给诗铸 time.span、不写 event.name、不挂 written_during、零 poetry_relation 行**——见下；
--   **不重开 V112/V113/V110/V114 已立面**（互指不引）；**不引 vol815 他诗面**（只登账——引用预算）。
--
-- 诚实边界（这首的边界是「三个动作都留着两个写法，县的史脸是谏臣的本贯，寄的对象从头到尾没有名字」）：
--   * **框不裁决**：束/采、慰/寄、滿/遍——V018 取了第一枝，本迁移照登其选择；不判哪个对；
--   * **骨架不对称不猜因**：63 标题锚/64 收录锚——差一枚是文库收录方式，只登账；
--   * **同句不并**：五字连写撞句不校异同——两诗各归各卷；
--   * **异域不挪**：邢文偉的全椒不是寄道士的注脚；
--   * KNOWN 零如实记录（第七十一例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V114
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 114，不含 115
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-285-%';             -- 空
--   SELECT id FROM poetry_source WHERE id='source-quantangshi-188';     -- 空（本迁移补立）
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-285',
--     'source-zizhi-tongjian-events');                                  -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-285-ws';  -- 恰 8
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-285-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-285';                                  -- 8（2/2/2/2 绑八行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-285-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-285-%';  -- 5
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-285'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-285';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-285-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V115_rollback.sql（按 id 全枚举删除；**恰删一枚 source（quantangshi-188——本迁移补立）**；
--   ws-t300-285/tongjian-events 系 V018/V015 所立——绝不删；work-t300-285 本体及其 text_line 是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：一枚新建（quantangshi-188——第十九例） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-quantangshi-188' AS id, '全唐詩·卷188（維基文庫卷页——快照内为 transclusion 骨架）' AS title, NULL AS author, '全唐詩卷一百八十八（维基文库卷页；快照 vol188.txt 2140 chars——63 个==[[标题锚+64 个{{: 收录锚（不对称——只登账不猜因），诗文本体零枚——正文各在独立页上；此卷无卷首小传（韋應物传在 vol186 卷首——见 source-quantangshi-186））' AS edition, 'https://zh.wikisource.org/wiki/全唐詩/卷188' AS url, '御定全唐詩为公有领域古籍；维基文库卷页为整理层（骨架），录入本本身可能需据扫描版校对，核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'POETRY_COLLECTION_VOL' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-285-scene' AS id, 'BACKGROUND' AS entity_type, '285-scene' AS slug, '眼前：三个动作都留着两个写法' AS title, '四层处境背景（阶段 D 第 96 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**三框谱系续枚**：本页框恰三枚（束/采·慰/寄·滿/遍——V112 同形三框页第二例）——剥框取三第一枝拆半==存储八行逐字全同断言（照登不裁决）；忽念山中客/煮白石/一瓢酒/荆薪 ws恰一余全零诗语零史面断言；**底本回环第六例**：页 ↑卷188 锚入引+fetch 在册恰一行（2140 chars）+63/64 骨架（不对称如实登账不猜因）+本体五针全零断言（V109/V111/V112/V113/V114 后第六张回环纸）；**补立单源 source-quantangshi-188（第十九例）**——回滚恰删一枚；**全椒一面**：通鑑全椒恰一——咸亨三年典膳丞全椒邢文偉減供膳諫太子面入引（window 咸亨·只立该段纪年·邢文偉 tj5 登账）——本贯与寄道士坐标对照不坐实；**同句异域判例**：落葉滿空山连写 ws零/qts恰一（vol815 秋風落葉滿空山恰一——异卷异诗只登账不校不并）·一瓢 2/2 登账；**寄题无主判例**：title 行域空首引入引——道士不名·寄的动作在题里·道士大词 5/116/36/12 只登账·何處尋行跡 ws恰一诗自绘；**互指零重开**：V112[V112]/V113[V113]/V110[V110]/V114[V114]；署名 PENDING 照登；正文第二引第六十三例零重开；KNOWN 零如实记录第七十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-285-city' AS id, 'BACKGROUND' AS entity_type, '285-city' AS slug, '这条链：底本已是第六张回环纸' AS title, '四层处境背景（阶段 D 第 96 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**三框谱系续枚**：本页框恰三枚（束/采·慰/寄·滿/遍——V112 同形三框页第二例）——剥框取三第一枝拆半==存储八行逐字全同断言（照登不裁决）；忽念山中客/煮白石/一瓢酒/荆薪 ws恰一余全零诗语零史面断言；**底本回环第六例**：页 ↑卷188 锚入引+fetch 在册恰一行（2140 chars）+63/64 骨架（不对称如实登账不猜因）+本体五针全零断言（V109/V111/V112/V113/V114 后第六张回环纸）；**补立单源 source-quantangshi-188（第十九例）**——回滚恰删一枚；**全椒一面**：通鑑全椒恰一——咸亨三年典膳丞全椒邢文偉減供膳諫太子面入引（window 咸亨·只立该段纪年·邢文偉 tj5 登账）——本贯与寄道士坐标对照不坐实；**同句异域判例**：落葉滿空山连写 ws零/qts恰一（vol815 秋風落葉滿空山恰一——异卷异诗只登账不校不并）·一瓢 2/2 登账；**寄题无主判例**：title 行域空首引入引——道士不名·寄的动作在题里·道士大词 5/116/36/12 只登账·何處尋行跡 ws恰一诗自绘；**互指零重开**：V112[V112]/V113[V113]/V110[V110]/V114[V114]；署名 PENDING 照登；正文第二引第六十三例零重开；KNOWN 零如实记录第七十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-285-world' AS id, 'BACKGROUND' AS entity_type, '285-world' AS slug, '这个县：通鑑只写过一个谏太子的人' AS title, '四层处境背景（阶段 D 第 96 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**三框谱系续枚**：本页框恰三枚（束/采·慰/寄·滿/遍——V112 同形三框页第二例）——剥框取三第一枝拆半==存储八行逐字全同断言（照登不裁决）；忽念山中客/煮白石/一瓢酒/荆薪 ws恰一余全零诗语零史面断言；**底本回环第六例**：页 ↑卷188 锚入引+fetch 在册恰一行（2140 chars）+63/64 骨架（不对称如实登账不猜因）+本体五针全零断言（V109/V111/V112/V113/V114 后第六张回环纸）；**补立单源 source-quantangshi-188（第十九例）**——回滚恰删一枚；**全椒一面**：通鑑全椒恰一——咸亨三年典膳丞全椒邢文偉減供膳諫太子面入引（window 咸亨·只立该段纪年·邢文偉 tj5 登账）——本贯与寄道士坐标对照不坐实；**同句异域判例**：落葉滿空山连写 ws零/qts恰一（vol815 秋風落葉滿空山恰一——异卷异诗只登账不校不并）·一瓢 2/2 登账；**寄题无主判例**：title 行域空首引入引——道士不名·寄的动作在题里·道士大词 5/116/36/12 只登账·何處尋行跡 ws恰一诗自绘；**互指零重开**：V112[V112]/V113[V113]/V110[V110]/V114[V114]；署名 PENDING 照登；正文第二引第六十三例零重开；KNOWN 零如实记录第七十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-285-person' AS id, 'BACKGROUND' AS entity_type, '285-person' AS slug, '这个人：题里写寄，寄的对象无处寻' AS title, '四层处境背景（阶段 D 第 96 首·八行律诗 **2/2/2/2**——n=8）；史实句均有逐字引证；**三框谱系续枚**：本页框恰三枚（束/采·慰/寄·滿/遍——V112 同形三框页第二例）——剥框取三第一枝拆半==存储八行逐字全同断言（照登不裁决）；忽念山中客/煮白石/一瓢酒/荆薪 ws恰一余全零诗语零史面断言；**底本回环第六例**：页 ↑卷188 锚入引+fetch 在册恰一行（2140 chars）+63/64 骨架（不对称如实登账不猜因）+本体五针全零断言（V109/V111/V112/V113/V114 后第六张回环纸）；**补立单源 source-quantangshi-188（第十九例）**——回滚恰删一枚；**全椒一面**：通鑑全椒恰一——咸亨三年典膳丞全椒邢文偉減供膳諫太子面入引（window 咸亨·只立该段纪年·邢文偉 tj5 登账）——本贯与寄道士坐标对照不坐实；**同句异域判例**：落葉滿空山连写 ws零/qts恰一（vol815 秋風落葉滿空山恰一——异卷异诗只登账不校不并）·一瓢 2/2 登账；**寄题无主判例**：title 行域空首引入引——道士不名·寄的动作在题里·道士大词 5/116/36/12 只登账·何處尋行跡 ws恰一诗自绘；**互指零重开**：V112[V112]/V113[V113]/V110[V110]/V114[V114]；署名 PENDING 照登；正文第二引第六十三例零重开；KNOWN 零如实记录第七十一例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-285-scene' AS id, 'bg-285-scene' AS subject_id, 'context' AS property_key, '三框择枝（三框页第二例）：框恰三枚（束/采·慰/寄·滿/遍——V112 同形）+剥框取三第一枝拆半==存储八行逐字全同断言（照登不裁决）；忽念山中客/煮白石/一瓢酒/荆薪 ws恰一余全零诗语断言；V018 句读式零重开——正文第二引第六十三例；八行律诗 2/2/2/2' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-285-city' AS id, 'bg-285-city' AS subject_id, 'context' AS property_key, '底本回环第六例：页 ↑卷188 锚恰一入引+fetch 在册恰一行+卷188 63/64 骨架（不对称如实登账）+本体五针全零断言（{{:指回选本页——V109/V111/V112/V113/V114 后第六张）；补立单源 source-quantangshi-188（第十九例）——回滚恰删一枚其余零删除' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-285-world' AS id, 'bg-285-world' AS subject_id, 'context' AS property_key, '全椒一面坐标判例：通鑑全椒恰一——咸亨三年邢文偉減供膳諫太子面入引（window 咸亨·只立该段纪年·邢文偉 tj5 登账）；坐标对照不坐实；同句异域判例：落葉滿空山连写 ws0/qts1（vol815 秋風落葉滿空山恰一——只登账不校不并）；一瓢 2/2 登账；系年第九十次判决·零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-285-person' AS id, 'bg-285-person' AS subject_id, 'context' AS property_key, '寄题无主寄题面判例：title 行域空首引入引（寄题不名——寄的动作在题里·对象无处寻）；道士大词 5/116/36/12 只登账；何處尋行跡 ws恰一诗自绘断言；署名 PENDING 照登；互指零重开（V112[V112]/V113[V113]/V110[V110]/V114[V114]）；KNOWN 零如实记录第七十一例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-285-scene' AS subject_id, 'context' AS property_key, 'claim-bg-285-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-285-city' AS subject_id, 'context' AS property_key, 'claim-bg-285-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-285-world' AS subject_id, 'context' AS property_key, 'claim-bg-285-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-285-person' AS subject_id, 'context' AS property_key, 'claim-bg-285-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-285-scene' AS id, 'work-t300-285' AS work_id, 'SCENE' AS layer, '**三框谱系续枚（三框页第二例）**：本页 <poem> 校记框**恰三枚**断言（{{另|束|采}}/{{另|慰|寄}}/{{另|滿|遍}}——与 V112 三框同形）；V018 存储「澗底束荆薪」「遠慰風雨夕」「落葉滿空山」——剥框取三第一枝后拆半==存储八行逐字全同断言（照登不裁决——V111 单框/V112 三框/V113/V114 谱系续枚）；「忽念山中客」「煮白石」「一瓢酒」「荆薪」ws 恰一/余域全零断言——诗语零史面；V018 句读式在册零重开不碰——**正文第二引第六十三例**。八行律诗形制 **2/2/2/2**' AS body_text, 'PRIMARY' AS audience, 'claim-bg-285-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-285-city' AS id, 'work-t300-285' AS work_id, 'CITY' AS layer, '**底本回环第六例**：页注自书 ↑[[全唐詩/卷188#寄全椒山中道士|全唐詩·卷188]] 恰一入引断言；卷188 在册（fetch 恰一行 2140 chars——链在且卷在）但为 63/64 骨架断言（不对称——如实登账不猜因）+本体五针（郡齋冷/煮白石/一瓢酒/何處尋行跡/落葉）全零断言：{{:寄全椒山中道士}} 指回的就是选本页指上去的那张纸（V109 115/V111 147/V112 193/V113 191/V114 190 之后**第六张回环纸**——题锚+收录锚对入引）；**补立单源 source-quantangshi-188（第十九例）**——回滚恰删这一枚，其余复用源零删除断言' AS body_text, 'JUNIOR' AS audience, 'claim-bg-285-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-285-world' AS id, 'work-t300-285' AS work_id, 'WORLD' AS layer, '**全椒一面（坐标判例）+同句异域**：通鑑全椒恰一面断言——咸亨三年「典膳丞全椒邢文偉輒減所供膳，並上書諫太子」入引断言（window 咸亨断言·各恰一断言·只立该段纪年——县的史脸是**谏太子的臣的本贯**）；邢文偉通鑑恰五大词登账断言；**坐标对照不坐实**：邢文偉的全椒不是寄道士的注脚。**同句异域判例**：「落葉滿空山」五字连写 ws **零**页断言（本页作「落葉{{另|滿|遍}}空山」带框——连写只在异域）/qts 恰一断言（vol815《秋晚宿破山寺》「秋風落葉滿空山」恰一——异卷异诗异作者面只登账不校不并）；「一瓢」ws2/qts2 大词登账断言。系年第九十次判决：本诗零窗口立年——谏臣面只立该段纪年，诗不借——**零铸造不变量**' AS body_text, 'SENIOR' AS audience, 'claim-bg-285-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-285-person' AS id, 'work-t300-285' AS work_id, 'PERSON' AS layer, '**寄题无主（寄题面判例）**：本页 title 行「| title    = 寄全椒山中道士」域空首引入引断言——寄题无主：山中道士不名，全诗只把「寄」写进题里（欲持一瓢酒，遠慰風雨夕——寄的动作在诗里，寄的对象无处寻）；「道士」大词 ws5/qts116/tj36/hist12 只登账断言——道士满库，本诗的道士仍无名；「何處尋行跡」ws恰一/余全零断言——无处寻只在诗里；署名 person-tang-wei-yingwu V018 已立 PENDING 照登零重开断言；**互指零重开**：V112 传面域[V112]/V113 书志面域[V113]/V110 自白面域[V110]/V114 假消息面域[V114] 各零重开断言。KNOWN 零如实记录第七十一例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-285-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 三框八行面；CITY ↑锚面+卷188 锚对；WORLD 邢文偉面；PERSON 页题面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-285-scene' AS claim_id, 'source-ws-t300-285' AS source_id, '选本页 <poem> 八行标点面（三框「{{另|束|采}}」「{{另|慰|寄}}」「{{另|滿|遍}}」——三框页第二例硬卡；剥框拆半==存储八行断言在生成段；页源 V018 已立——复用零新建）' AS locator, '<poem>
今朝郡齋冷，忽念山中客。
澗底{{另|束|采}}荆薪，歸來煮白石。
欲持一瓢酒，遠{{另|慰|寄}}風雨夕。
落葉{{另|滿|遍}}空山，何處尋行跡。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-285-city' AS claim_id, 'source-ws-t300-285' AS source_id, '页注 ↑底本锚面（↑[[全唐詩/卷188#寄全椒山中道士|全唐詩·卷188]]——链在且卷在自证恰一；fetch 恰一行与63/64 骨架+本体零枚账在生成段）' AS locator, '↑ [[全唐詩/卷188#寄全椒山中道士|全唐詩·卷188]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-285-city' AS claim_id, 'source-quantangshi-188' AS source_id, '卷188 题锚+收录锚对（==[[寄全椒山中道士]]==+{{:寄全椒山中道士}}——回环另一头恰一；骨架 63/64 不对称断言在生成段；本源本迁移补立——第十九例）' AS locator, '==[[寄全椒山中道士]]==
{{:寄全椒山中道士}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-285-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑咸亨三年 邢文偉谏太子面（「典膳丞全椒邢文偉輒減所供膳」+「並上書諫太子」——全椒=本贯恰一；window 咸亨断言·只立该段纪年；邢文偉 tj5 大词只登账断言在生成段；与诗的寄道士只作坐标对照不坐实断言；本源 V015 已立——复用零新建）' AS locator, '典膳丞全椒邢文偉輒減所供膳，並上書諫太子' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-285-person' AS claim_id, 'source-ws-t300-285' AS source_id, '页题面（| title    = 寄全椒山中道士——寄题无主判例硬卡恰一；道士满库本诗道士不名——大词账在生成段；页源 V018 已立——复用零新建）' AS locator, '| title    = 寄全椒山中道士' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（八行律诗 2/2/2/2：scene→1,2 city→3,4 world→5,6 person→7,8） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-285-scene' AS background_id, 'text-work-t300-285-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-285-scene' AS background_id, 'text-work-t300-285-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-285-city' AS background_id, 'text-work-t300-285-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-285-city' AS background_id, 'text-work-t300-285-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-285-world' AS background_id, 'text-work-t300-285-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-285-world' AS background_id, 'text-work-t300-285-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-285-person' AS background_id, 'text-work-t300-285-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-285-person' AS background_id, 'text-work-t300-285-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 115, 'The "Sent to a Daoist in the Hills of Quanjiao" (work-t300-285, Wei Yingwu) background layers (stage-D poem 96; eight-line regulated verse, bgline 2/2/2/2). Dating verdict ninetieth: zero windows for the poem — the remonstrance face carries only its own segment-year, the poem borrows none — zero minting. THREE-FRAME GENEALOGY, SECOND THREE-FRAME PAGE: exactly three collation frames (束/采, 慰/寄, 滿/遍 — same shape as V112, asserted); V018 stored the first branch of each and strip-and-split is byte-identical to all eight stored lines; registered, not adjudicated. THE CIRCLE, SIXTH TIME: the page points up to juan-188, present in the snapshot (one fetch line, 2140 chars) yet a 63/64 transclusion skeleton (asymmetry ledgered as-is) with zero body tokens (five needles asserted); {{:寄全椒山中道士}} points back at the page that points up. One new source enthroned (nineteenth single-source instance); rollback deletes exactly it. QUANJIAO, ONE FACE: the Tongjian mentions the county exactly once (asserted) — in 咸亨 3 Xing Wenwei, "of Quanjiao," remonstrates with the crown prince (window, quoted, only that segment dated — the county''s historical face is the native-place label of an official; Xing 5 times, ledgered); coordinates side by side, never glued. SAME-LINE-ELSEWHERE PRECEDENT: the running five characters 落葉滿空山 appear on ZERO ws pages (this page carries the framed variant) and exactly once in the whole collection — in juan-815 another poem, another poet, "秋風落葉滿空山" — ledgered, never collated or merged. A TITLE THAT SENDS: the page title line (first-cited) shows the addressee is nameless — the act of sending lives in the title; the word 道士 is everywhere (5/116/36/12, ledgered) yet this Daoist stays unnamed. Cross-pointed, never reopened: V112 [V112], V113 colophon [V113], V110 self-confession [V110], V114 disinformation [V114]. Person node PENDING since V018. Body use-ceiling sixty-third. KNOWN zero honestly recorded (seventy-first instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 115);
COMMIT;
