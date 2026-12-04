-- V112：《滁州西澗》(work-t300-292·韋應物) 四层背景（阶段 D 第 93 首·三框择枝·回环第三例·多源补立第三例）。
-- MySQL 5.6.40 兼容。只写文件，由用户在已备份的目标库上手工执行；不要用 `mysql --force`。
-- 前置：V010、V011、V014–V018、V020–V027、V029、V032、V033、V035、V039、V042、V047、V048、V049、
--       V052–V111 已执行
--       （work-t300-292 与其 text-work-t300-292-ws 四行（version_code=ws-raw——V018 立此诗走**页面路**：
--       页源 source-ws-t300-292 已 V018 立（复用）；
--       claim-t300-292-text 之 KNOWN 句读式「獨憐幽草澗邊生，……野渡無人舟自橫。」在册零重开不碰——
--       本迁移引带框原面不引句读式；
--       source-zizhi-tongjian-events（V015 立——复用開元二年貶滁面）；
--       person-tang-wei-yingwu（V018 立——PENDING 照登零重开）；
--       **V110 自白面「若韋應物…史家逸其行事」在册零重开**（域[V110]——本迁移互指不引）；
--       **本迁移补立两枚 source-quantangshi-193 + source-quantangshi-186（多源补立第三例——
--       V025 两枚/V099 两枚先例）**；
--       判例在册句（V018 诸句读式、V093/V097/V111 校记诸面、V101–V111 诸面——只对照不重开）。
--
-- 数据源（可复现）：emit_v112.py 对 /tmp/src-dl 维基文库 wikitext 快照（12-03 新基线：
--   ws 320/全唐詩 118/通鉴 75/史部 14——账在 corpus/snapshot-ledger-2026-12-03.json）做唯一
--   锚点切片，逐字节一致；开工前跑 corpus/continuity_rerun.py（V018 依赖面不断链）：
--   ws-poems/滁州西澗.txt（<poem> 带三框面+↑卷193 锚面——两面对入引）
--   +全唐詩 vol193（题锚/收录锚对——回环另一头+76/76 骨架+本体四针全零断言）
--   +全唐詩 vol186（卷首全传面——三衛郎→折節讀書→出爲滁州刺史→稱陶韋）
--   +通鑑 tj-211（開元二年 韋安石案貶官 lists 嶠爲滁州別駕面——window 開元断言）
--   +选本 json（第 292 首）+V018 存储面重建（剥三框拆半==存储四行）
--   +fetch.log（vol193 在册恰一行——链在凭证）
--   +负证（滁州西澗 ws2/qts2/tj0/hist0·野渡無人 ws1 全零余·韋應物 qts61/tj0/hist恰1/ws13·
--   滁州 2/9/4/0·嶠爲滁州別駕恰一·攻陷滁州恰一（只登）·三衛郎/折節讀書/稱陶韋/出爲滁州刺史 各恰一）
--   +既有迁移引文域逐句查重——在册零重开、复用源在册前提、两新源 id 未立前提全部生成时断言。
--   **系年第八十七次判决**：本诗零窗口立年——貶滁面只立该段纪年，诗不借——零铸造不变量——不主张本诗作于任何年。
--
-- 做：4 BACKGROUND content/claim/background + 5 组逐字引用（SCENE 带框四行面；CITY ↑锚面+卷193 锚对；
--   WORLD 貶滁面；PERSON vol186 全传面）+ 4 background_line（四句绝句 **1/1/1/1**：scene→1 city→2
--   world→3 person→4，绑 text-work-t300-292-ws 的 4 行）+ **两枚新建 source**（193+186——多源补立
--   第三例）+ 不碰 poetry_text_line。
-- 不做：**不裁决三框两读**（照登 V018 处处取第一枝）；**不给诗铸 time.span、不写 event.name、不挂
--   written_during、零 poetry_relation 行**——见下；**不重开 V110 自白面**（互指不引）；**不引咸通陷滁面**
--   （tj-251 窗口可立而不引——引用预算）；**不替韋應物编正史传**（卷首传是集部事实）。
--
-- 诚实边界（这首的边界是「诗页上留着三个读法，底本是一张空心骨架，正史里他只活在半句认账里」）：
--   * **三框不裁决**：幽/芳、生/行、樹/處——V018 处处取第一枝，本迁移照登；不判任一读对；
--   * **骨架不猜因**：76/76 收录锚而无正文是文库收录方式——不猜为什么不放正文，只登账；
--   * **可窗不引**：tj-251 咸通九年窗口可立（machine 断言立而不引）——陷滁事只登账不入引——
--     （12-04 改注：旧「无年标题」说系 _YEAR_HEAD 窄式伪账；改正后保守选择不变，理由改实）；
--   * **异域不挪**：滁州四域各归各事——不把贬所挪成诗的注脚；
--   * KNOWN 零如实记录（第六十八例——V018 text claim 的 KNOWN 句读式在册零重开不碰，audit 反向断言
--     本迁移 SQL 无 KNOWN certainty 行）；
--   * V011/V014–V018/V020–V027/V029/V031–V033/V035/V038/V039/V041/V042/V047–V049/V052–V111
--     已引诸句只对照不重开。
--
-- 执行前只读检查：
--   SELECT version_no FROM poetry_schema_version ORDER BY version_no;   -- 含 111，不含 112
--   SELECT id FROM poetry_content WHERE id LIKE 'bg-292-%';             -- 空
--   SELECT id FROM poetry_source WHERE id IN ('source-quantangshi-193','source-quantangshi-186');  -- 空（本迁移补立）
--   SELECT id FROM poetry_source WHERE id IN ('source-ws-t300-292',
--     'source-zizhi-tongjian-events');                                  -- 各恰一行（既有——复用）
--   SELECT COUNT(*) FROM poetry_text_line WHERE version_id='text-work-t300-292-ws';  -- 恰 4
-- 执行后核对：
--   SELECT COUNT(*) FROM poetry_content WHERE id LIKE 'bg-292-%';       -- 4
--   SELECT COUNT(*) FROM poetry_background_line bl JOIN poetry_text_version tv ON bl.version_id=tv.id
--    WHERE tv.work_id='work-t300-292';                                  -- 4（1/1/1/1 绑四行）
--   SELECT certainty FROM poetry_claim WHERE id LIKE 'claim-bg-292-%';  -- 四行全 LIKELY
--   SELECT COUNT(*) FROM poetry_citation WHERE claim_id LIKE 'claim-bg-292-%';  -- 5
--   SELECT COUNT(*) FROM poetry_claim WHERE subject_id='work-t300-292'
--     AND property_key IN ('time.span','event.name');                   -- 0（有意为0）
--   SELECT COUNT(*) FROM poetry_relation WHERE subject_id='work-t300-292';  -- 0（有意为0）
--   SELECT claim_id, source_id, COUNT(*) c FROM poetry_citation
--    WHERE claim_id LIKE 'claim-bg-292-%'
--    GROUP BY claim_id, source_id HAVING c > 1;                         -- 空（主键唯一）
-- 回滚: recovery/V112_rollback.sql（按 id 全枚举删除；**恰删两枚 source（quantangshi-193/186——本迁移
--   补立）**；ws-t300-292/tongjian-events 系 V018/V015 所立——绝不删；
--   work-t300-292 本体及其 text_line 是 V018 的行，绝不删）
START TRANSACTION;

-- ---------- 0. source：两枚新建（193 骨架卷页+186 小传卷页——多源补立第三例；余皆复用） ----------
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-quantangshi-193' AS id, '全唐詩·卷193（維基文庫卷页——快照内为 transclusion 骨架）' AS title, NULL AS author, '全唐詩卷一百九十三（维基文库卷页；快照 vol193.txt 2252 chars——76 个==[[标题锚+76 个{{: 收录锚，诗文本体零枚——正文各在独立页上；韋應物诗跨卷，此卷无卷首小传）' AS edition, 'https://zh.wikisource.org/wiki/全唐詩/卷193' AS url, '御定全唐詩为公有领域古籍；维基文库卷页为整理层（骨架），录入本本身可能需据扫描版校对，核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'POETRY_COLLECTION_VOL' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);
INSERT INTO poetry_source (id, title, author, edition, url, rights_note, verification_status, source_kind, reliability)
SELECT * FROM (
SELECT 'source-quantangshi-186' AS id, '全唐詩·卷186（維基文庫卷页——卷首存韋應物全传）' AS title, NULL AS author, '全唐詩卷一百八十六（维基文库卷页；快照 vol186.txt——卷首小传：京兆長安人·三衛郎事明皇·晚更折節讀書·出爲滁州刺史·稱陶韋；本卷亦收韋應物诗（擬古詩等））' AS edition, 'https://zh.wikisource.org/wiki/全唐詩/卷186' AS url, '御定全唐詩为公有领域古籍；卷首小传为清编整理层（四库本序传性质），核验状态保持 PENDING。' AS rights_note, 'PENDING' AS verification_status, 'POETRY_COLLECTION_VOL' AS source_kind, 'MEDIUM' AS reliability FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_source x WHERE x.id = t.id);

-- ---------- 1. BACKGROUND content identities ----------
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-292-scene' AS id, 'BACKGROUND' AS entity_type, '292-scene' AS slug, '眼前：这一页留下了三处两读' AS title, '四层处境背景（阶段 D 第 93 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**择枝三框（V111 判例放大）**：本页框恰三枚断言（幽/芳·生/行·樹/處各恰一）——剥框取第一枝拆半==存储四行逐字全同断言（处处取第一枝；照登不裁决）；野渡無人 ws1/qts0/tj0/hist0 诗语零史面断言；**底本回环第三例**：页 ↑卷193 锚入引+fetch 在册恰一行+卷193 76/76 骨架+本体四针全零断言（{{:指回选本页——V109/V111 后第三张回环纸）；**多源补立第三例（V025/V099 先例）**：新建 source-quantangshi-193（骨架卷页）+source-quantangshi-186（小传卷页）两枚——回滚恰删两枚；**滁州同词异域**：通鑑滁州恰四面——開元二年嶠爲滁州別駕入引（window 開元·只立该段纪年）·咸通攻陷滁州面 tj-251 窗口可立（咸通九年）而不引断言·晚唐两面只登——治理/贬到/陷落三面各归各年坐标对照不坐实（滁州 ws2/qts9/tj4/hist0）；系年第八十七次判决·零铸造不变量；**小传在另一卷+史部恰一=自白列表（判例）**：跨卷 qts61 全传只在 vol186 卷首入引（三衛郎事明皇→折節讀書——转身面；稱陶韋恰一）；「韋應物」史部快照恰一枚就在新唐書自白名单里——V110 已引域[V110] 零重开互指不引断言；署名 PENDING 照登；正文第二引第六十例零重开；KNOWN 零如实记录第六十八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-292-city' AS id, 'BACKGROUND' AS entity_type, '292-city' AS slug, '这条链：底本是一张空心的骨架' AS title, '四层处境背景（阶段 D 第 93 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**择枝三框（V111 判例放大）**：本页框恰三枚断言（幽/芳·生/行·樹/處各恰一）——剥框取第一枝拆半==存储四行逐字全同断言（处处取第一枝；照登不裁决）；野渡無人 ws1/qts0/tj0/hist0 诗语零史面断言；**底本回环第三例**：页 ↑卷193 锚入引+fetch 在册恰一行+卷193 76/76 骨架+本体四针全零断言（{{:指回选本页——V109/V111 后第三张回环纸）；**多源补立第三例（V025/V099 先例）**：新建 source-quantangshi-193（骨架卷页）+source-quantangshi-186（小传卷页）两枚——回滚恰删两枚；**滁州同词异域**：通鑑滁州恰四面——開元二年嶠爲滁州別駕入引（window 開元·只立该段纪年）·咸通攻陷滁州面 tj-251 窗口可立（咸通九年）而不引断言·晚唐两面只登——治理/贬到/陷落三面各归各年坐标对照不坐实（滁州 ws2/qts9/tj4/hist0）；系年第八十七次判决·零铸造不变量；**小传在另一卷+史部恰一=自白列表（判例）**：跨卷 qts61 全传只在 vol186 卷首入引（三衛郎事明皇→折節讀書——转身面；稱陶韋恰一）；「韋應物」史部快照恰一枚就在新唐書自白名单里——V110 已引域[V110] 零重开互指不引断言；署名 PENDING 照登；正文第二引第六十例零重开；KNOWN 零如实记录第六十八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-292-world' AS id, 'BACKGROUND' AS entity_type, '292-world' AS slug, '这个州：宰相贬来，贼兵后来' AS title, '四层处境背景（阶段 D 第 93 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**择枝三框（V111 判例放大）**：本页框恰三枚断言（幽/芳·生/行·樹/處各恰一）——剥框取第一枝拆半==存储四行逐字全同断言（处处取第一枝；照登不裁决）；野渡無人 ws1/qts0/tj0/hist0 诗语零史面断言；**底本回环第三例**：页 ↑卷193 锚入引+fetch 在册恰一行+卷193 76/76 骨架+本体四针全零断言（{{:指回选本页——V109/V111 后第三张回环纸）；**多源补立第三例（V025/V099 先例）**：新建 source-quantangshi-193（骨架卷页）+source-quantangshi-186（小传卷页）两枚——回滚恰删两枚；**滁州同词异域**：通鑑滁州恰四面——開元二年嶠爲滁州別駕入引（window 開元·只立该段纪年）·咸通攻陷滁州面 tj-251 窗口可立（咸通九年）而不引断言·晚唐两面只登——治理/贬到/陷落三面各归各年坐标对照不坐实（滁州 ws2/qts9/tj4/hist0）；系年第八十七次判决·零铸造不变量；**小传在另一卷+史部恰一=自白列表（判例）**：跨卷 qts61 全传只在 vol186 卷首入引（三衛郎事明皇→折節讀書——转身面；稱陶韋恰一）；「韋應物」史部快照恰一枚就在新唐書自白名单里——V110 已引域[V110] 零重开互指不引断言；署名 PENDING 照登；正文第二引第六十例零重开；KNOWN 零如实记录第六十八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-292-person' AS id, 'BACKGROUND' AS entity_type, '292-person' AS slug, '这个人：正史只有半句认账' AS title, '四层处境背景（阶段 D 第 93 首·四句绝句 **1/1/1/1**）；史实句均有逐字引证；**择枝三框（V111 判例放大）**：本页框恰三枚断言（幽/芳·生/行·樹/處各恰一）——剥框取第一枝拆半==存储四行逐字全同断言（处处取第一枝；照登不裁决）；野渡無人 ws1/qts0/tj0/hist0 诗语零史面断言；**底本回环第三例**：页 ↑卷193 锚入引+fetch 在册恰一行+卷193 76/76 骨架+本体四针全零断言（{{:指回选本页——V109/V111 后第三张回环纸）；**多源补立第三例（V025/V099 先例）**：新建 source-quantangshi-193（骨架卷页）+source-quantangshi-186（小传卷页）两枚——回滚恰删两枚；**滁州同词异域**：通鑑滁州恰四面——開元二年嶠爲滁州別駕入引（window 開元·只立该段纪年）·咸通攻陷滁州面 tj-251 窗口可立（咸通九年）而不引断言·晚唐两面只登——治理/贬到/陷落三面各归各年坐标对照不坐实（滁州 ws2/qts9/tj4/hist0）；系年第八十七次判决·零铸造不变量；**小传在另一卷+史部恰一=自白列表（判例）**：跨卷 qts61 全传只在 vol186 卷首入引（三衛郎事明皇→折節讀書——转身面；稱陶韋恰一）；「韋應物」史部快照恰一枚就在新唐書自白名单里——V110 已引域[V110] 零重开互指不引断言；署名 PENDING 照登；正文第二引第六十例零重开；KNOWN 零如实记录第六十八例（audit 反向断言）；判例关键语零入引文。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);

-- ---------- 2. claims ----------
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-292-scene' AS id, 'bg-292-scene' AS subject_id, 'context' AS property_key, '三框处处取第一枝（V111 判例放大）：框恰三枚+三框各恰一+剥框拆半==存储四行逐字全同断言（照登不裁决）；野渡無人 ws1/qts0/tj0/hist0 诗语零史面断言；V018 句读式零重开——正文第二引第六十例；四句绝句 1/1/1/1' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-292-city' AS id, 'bg-292-city' AS subject_id, 'context' AS property_key, '底本回环第三例：页 ↑卷193 锚恰一入引+fetch 在册恰一行+卷193 76/76 骨架+本体四针全零断言（{{:指回选本页——V109/V111 后第三张回环纸）；多源补立第三例（V025/V099 先例）——新建 source-quantangshi-193+186 两枚，回滚恰删两枚其余零删除' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-292-world' AS id, 'bg-292-world' AS subject_id, 'context' AS property_key, '滁州同词异域坐标判例：通鑑滁州恰四面断言——開元二年貶官 lists 嶠爲滁州別駕入引（window 開元·只立该段纪年）；咸通陷滁面 tj-251 窗口可立（咸通九年 machine 断言）而不引——引用预算；晚唐两面只登；治理/贬到/陷落三面各归各年坐标对照不坐实；滁州 ws2/qts9/tj4/hist0 断言；系年第八十七次判决·零铸造不变量' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-292-person' AS id, 'bg-292-person' AS subject_id, 'context' AS property_key, '小传在另一卷判例：韋應物跨卷 qts61 而全传只在 vol186 卷首入引（三衛郎事明皇→折節讀書→出爲滁州刺史→稱陶韋——转身面在集部；三词各恰一/tj0/hist0/ws0）；史部恰一=V110 自白名单面（域[V110] 零重开互指不引断言）——正史快照唯一在场即史家认丢事；署名 PENDING 照登；KNOWN 零如实记录第六十八例' AS value_text, 'FACT' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-292-scene' AS subject_id, 'context' AS property_key, 'claim-bg-292-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-292-city' AS subject_id, 'context' AS property_key, 'claim-bg-292-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-292-world' AS subject_id, 'context' AS property_key, 'claim-bg-292-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-292-person' AS subject_id, 'context' AS property_key, 'claim-bg-292-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);

-- ---------- 3. background rows ----------
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-292-scene' AS id, 'work-t300-292' AS work_id, 'SCENE' AS layer, '**择枝三框（V111 判例的放大）**：本页 <poem> 校记框**恰三枚**断言（{{另|幽|芳}}/{{另|生|行}}/{{另|樹|處}} 三处两读各恰一枚断言）；V018 存储「獨憐幽草澗邊生，上有黃鸝深樹鳴」——**剥三框取第一枝后拆半==存储四行逐字节全同**断言（一页三框处处取第一枝——数据库的选择在每一处都可见；照登不裁决幽/芳、生/行、樹/處）；「野渡無人」全库 ws1/qts0/tj0/hist0 断言——诗语零史面；V018 句读式在册零重开不碰——**正文第二引第六十例**。四句绝句形制 **1/1/1/1**' AS body_text, 'PRIMARY' AS audience, 'claim-bg-292-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-292-city' AS id, 'work-t300-292' AS work_id, 'CITY' AS layer, '**底本回环第三例**：页注自书 ↑[[全唐詩/卷193#滁州西澗|全唐詩·卷193]] 恰一入引断言；卷193 在册（fetch 恰一行 vol193.txt 2252 chars——链在且卷在）但为 76/76 骨架断言+本体四针（幽草/黃鸝/春潮/野渡）全零断言：{{:滁州西澗}} 指回的就是选本页指上去的那张纸（V109 卷115/V111 卷147 之后第三张回环纸——题锚+收录锚对入引）；**多源补立第三例（V025/V099 先例）**：新建两枚——骨架卷页 source-quantangshi-193 + 小传卷页 source-quantangshi-186——回滚恰删这两枚，其余复用源零删除断言' AS body_text, 'JUNIOR' AS audience, 'claim-bg-292-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-292-world' AS id, 'work-t300-292' AS work_id, 'WORLD' AS layer, '**滁州同词异域（坐标判例）**：诗题就地名——滁州。通鑑滁州恰四面断言：開元二年韋安石案貶官 lists「嶠爲滁州別駕」（李嶠贬到滁州做别驾——window 開元断言·恰一断言·只立该段纪年·入引）；咸通面「攻陷滁州，殺刺史高錫望」（庞勋之乱——tj-251 **窗口可立（咸通九年）而不引**——引用预算断言+window 咸通九年机器断言立此（12-04 框架修注：旧「无年标题」说系 _YEAR_HEAD 窄式伪账——改正后保守选择不变，理由改实））；tj-256/258 晚唐刺史/将面只登断言。诗人**治理过**滁州（出爲滁州刺史——小传面在 PERSON 层入引）、宰相**贬到**滁州、州后来**陷于贼**——三面各归各年；**坐标对照不坐实**：李嶠的贬所不是西涧的注脚。词账：滁州 ws2/qts9/tj4/hist0 断言（四域四事不挪不并）。系年第八十七次判决：本诗零窗口立年——貶滁面只立该段纪年，诗不借——**零铸造不变量**' AS body_text, 'SENIOR' AS audience, 'claim-bg-292-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-292-person' AS id, 'work-t300-292' AS work_id, 'PERSON' AS layer, '**小传在另一卷+史部恰一=自白列表（判例）**：韋應物诗跨御定多卷（qts61 词账），全传只在 **vol186 卷首**：「韋應物，京兆長安人。少以三衛郎事明皇，晚更折節讀書……出爲滁州刺史……人比之陶潛，稱陶韋云」入引断言——禁卫少年晚年折节读书（**转身面**在集部卷首；三衛郎/折節讀書/稱陶韋 各恰一/tj0/hist0/ws0 断言）；「史部恰一」：「韋應物」史部快照**恰一枚**断言——就在新唐書文藝傳序的自白名单里（若韋應物…史家逸其行事——该面 V110 已引域[V110] 零重开断言）：一个人在正史快照里的唯一在场，就是史家自己说他的事丢了（续 V110 自白/寄生谱系——不替他编传）。署名 person-tang-wei-yingwu V018 已立 PENDING 照登零重开断言。KNOWN 零如实记录第六十八例（audit 反向断言）' AS body_text, 'JUNIOR' AS audience, 'claim-bg-292-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);

-- ---------- 4. 逐字引文（SCENE 带框四行面；CITY ↑锚面+卷193 锚对；WORLD 貶滁面；PERSON vol186 全传面） ----------
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-292-scene' AS claim_id, 'source-ws-t300-292' AS source_id, '选本页 <poem> 四行带框面（三框枚举+处处取第一枝==存储断言在生成段——三框择枝判例硬卡；野渡無人全库词账在生成段；页源 V018 已立——复用零新建）' AS locator, '<poem>
獨憐{{另|幽|芳}}草澗邊{{另|生|行}}，上有黃鸝深{{另|樹|處}}鳴。
春潮帶雨晚來急，野渡無人舟自橫。
</poem>' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-292-city' AS claim_id, 'source-ws-t300-292' AS source_id, '页注 ↑底本锚面（↑[[全唐詩/卷193#滁州西澗|全唐詩·卷193]]——链在且卷在自证恰一；fetch 恰一行与76/76 骨架+本体零枚账在生成段）' AS locator, '↑ [[全唐詩/卷193#滁州西澗|全唐詩·卷193]]' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-292-city' AS claim_id, 'source-quantangshi-193' AS source_id, '卷193 题锚+收录锚对（==[[滁州西澗]]==+{{:滁州西澗}}——回环另一头恰一；骨架 76/76 断言在生成段；本源本迁移补立——多源补立第三例之一）' AS locator, '==[[滁州西澗]]==
{{:滁州西澗}}' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-292-world' AS claim_id, 'source-zizhi-tongjian-events' AS source_id, '通鑑開元二年 韋安石案貶官 lists（「貶安石爲沔州別駕，嗣立爲岳州別駕，彥昭爲袁州別駕，嶠爲滁州別駕」——李嶠贬滁恰一；window 開元断言·只立该段纪年；与诗题地名只作坐标对照不坐实断言；咸通陷滁面窗口可立而不引（引用预算）断言在生成段；本源 V015 已立——复用零新建）' AS locator, '貶安石爲沔州別駕，嗣立爲岳州別駕，彥昭爲袁州別駕，嶠爲滁州別駕' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-292-person' AS claim_id, 'source-quantangshi-186' AS source_id, 'vol186 卷首全传面（京兆長安人·三衛郎事明皇·晚更折節讀書·建中三年拜比部員外郎·出爲滁州刺史·性高潔焚香埽地·人比之陶潛稱陶韋云——转身面+刺滁面+名望面同段合引；跨卷 qts61 全传只在此卷首断言在生成段；本源本迁移补立——多源补立第三例之二）' AS locator, '韋應物，京兆長安人。少以三衛郎事明皇，晚更折節讀書。永泰中，授京兆功曹，遷洛陽丞。大曆十四年，自鄠令制除櫟陽令，以疾辭不就。建中三年，拜比部員外郎，出爲滁州刺史。久之，調江州，追赴闕，改左司郎中，復出爲蘇州刺史。應物性高潔，所在焚香埽地而坐，唯顧況、劉長卿、丘丹、秦系、皎然之儔，得廁賓客，與之酬倡。其詩閑澹簡遠，人比之陶潛，稱陶韋云。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);

-- ---------- 5. background_line（四句绝句 1/1/1/1：scene→1 city→2 world→3 person→4） ----------
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-292-scene' AS background_id, 'text-work-t300-292-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-292-city' AS background_id, 'text-work-t300-292-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-292-world' AS background_id, 'text-work-t300-292-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-292-person' AS background_id, 'text-work-t300-292-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);

-- ---------- 6. 版本账本（不给诗铸 time.span / event.name / written_during，零 relation，理由在文件头） ----------
INSERT INTO poetry_schema_version (version_no, description)
SELECT 112, 'The "Brook in the West of Chuzhou" (work-t300-292, Wei Yingwu) background layers (stage-D poem 93; quatrain, bgline 1/1/1/1). Dating verdict eighty-seventh: zero windows for the poem — the Tongjian face carries only its own segment-year, the poem borrows none — zero minting. THREE COLLATION FRAMES, FIRST BRANCH EVERYWHERE (V111 precedent scaled up): this page holds exactly three marks (幽/芳, 生/行, 樹/處, each exactly once, asserted); V018 stored the first branch at every one of the three — strip-and-split is byte-identical to all four stored lines: the archive''s choice is visible at every spot; registered, never adjudicated. THE CIRCLE, THIRD TIME: the page points up to juan-193, the volume is in the snapshot (one fetch line, 2252 chars) yet it is a 76/76 transclusion skeleton with zero body tokens (幽草/黃鸝/春潮/野渡 asserted) — {{:滁州西澗}} points back at the page pointing up. Two new sources enthroned (multi-source case three after V025/V099): the skeleton volume-page 193 and the biography volume-page 186; rollback deletes exactly those two. CHUZHOU, SAME WORD, OTHER WORLDS: the tongjian holds exactly four Chuzhou faces — in 開元 2 Li Qiao, one of the Wei Anshi case, is demoted to Chuzhou sub-prefect (window, quoted, only that segment dated); in the Xiantong years the city falls to Pang Xun with the prefect killed (tj-251 has no year-heads — ledger only, not quoted); two late-Tang faces ledger only. The poet governed the prefecture (his preface-bio), a chancellor was demoted to it, and it later fell to rebels: three faces, three years, coordinates never glued; ledgers 2/9/4/0. THE BIOGRAPHY IS IN ANOTHER VOLUME; THE HISTORY HAS ONLY A HALF-SENTENCE OF ADMISSION (precedent): his poems span the collection (61 faces) but the full biography sits only at the head of vol-186 (a Chang''an man; served Xuanzong as a palace guard in youth, only later bending himself to books; eventually prefect of Chuzhou; compared to Tao Qian — 陶韋 exactly once); his exactly-one face in the history snapshot is inside the New Tangshu self-confession list that V110 already quoted (domain [V110], zero reopen, cross-pointed not quoted) — the only way he is present in official history is the historians admitting they lost his deeds. Person node PENDING since V018. Body use-ceiling sixtieth. KNOWN zero honestly recorded (sixty-eighth instance).'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 112);
COMMIT;
