-- V120 阶段 D 四层读诗。前置 V018、V030；仅增加背景及其依据。
START TRANSACTION;
-- 005 橫吹曲辭 出塞 一
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-005-scene' AS id, 'BACKGROUND' AS entity_type, '005-scene' AS slug, '关上的月亮' AS title, '抬头是明月，低头是边关。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-005-city' AS id, 'BACKGROUND' AS entity_type, '005-city' AS slug, '从这里到家有多远' AS title, '关外的路用「万里」来量，等候的日子却只落在一个「还」字上。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-005-world' AS id, 'BACKGROUND' AS entity_type, '005-world' AS slug, '阴山前的一道防线' AS title, '先说「但使」，再说「不教」：倘若有飞将在，就能让敌骑止步阴山。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-005-person' AS id, 'BACKGROUND' AS entity_type, '005-person' AS slug, '未归的人与盼来的将军' AS title, '王昌龄笔下，远征的人还没有回来，飞将也只在设想之中。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-005-scene' AS id, 'bg-005-scene' AS subject_id, 'context' AS property_key, '抬头是明月，低头是边关。短短一句里，月亮带着秦时的年月，关塞又冠上汉代的名字，眼前这幅夜景一下有了很长的来历。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-005-city' AS id, 'bg-005-city' AS subject_id, 'context' AS property_key, '关外的路用「万里」来量，等候的日子却只落在一个「还」字上。人在远处，家中盼他归来的人也就隐约可见。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-005-world' AS id, 'bg-005-world' AS subject_id, 'context' AS property_key, '先说「但使」，再说「不教」：倘若有飞将在，就能让敌骑止步阴山。诗中的防线是一个愿望，读到这里，才知道守关的人最盼什么。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-005-person' AS id, 'bg-005-person' AS subject_id, 'context' AS property_key, '王昌龄笔下，远征的人还没有回来，飞将也只在设想之中。从「未还」读到「但使」，想有良将守边的愿望里，还藏着对普通征人的牵挂。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-005-scene' AS subject_id, 'context' AS property_key, 'claim-bg-005-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-005-city' AS subject_id, 'context' AS property_key, 'claim-bg-005-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-005-world' AS subject_id, 'context' AS property_key, 'claim-bg-005-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-005-person' AS subject_id, 'context' AS property_key, 'claim-bg-005-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-005-scene' AS id, 'work-t300-005' AS work_id, 'SCENE' AS layer, '抬头是明月，低头是边关。短短一句里，月亮带着秦时的年月，关塞又冠上汉代的名字，眼前这幅夜景一下有了很长的来历。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-005-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-005-city' AS id, 'work-t300-005' AS work_id, 'CITY' AS layer, '关外的路用「万里」来量，等候的日子却只落在一个「还」字上。人在远处，家中盼他归来的人也就隐约可见。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-005-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-005-world' AS id, 'work-t300-005' AS work_id, 'WORLD' AS layer, '先说「但使」，再说「不教」：倘若有飞将在，就能让敌骑止步阴山。诗中的防线是一个愿望，读到这里，才知道守关的人最盼什么。' AS body_text, 'SENIOR' AS audience, 'claim-bg-005-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-005-person' AS id, 'work-t300-005' AS work_id, 'PERSON' AS layer, '王昌龄笔下，远征的人还没有回来，飞将也只在设想之中。从「未还」读到「但使」，想有良将守边的愿望里，还藏着对普通征人的牵挂。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-005-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-005-scene' AS claim_id, 'source-ws-t300-005' AS source_id, '维基文库《出塞 (秦時明月漢時關)》诗页，正文第1句' AS locator, '秦時明月漢時關，' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-005-city' AS claim_id, 'source-ws-t300-005' AS source_id, '维基文库《出塞 (秦時明月漢時關)》诗页，正文第2句' AS locator, '萬里{{另|長征人|征夫尚}}未還。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-005-world' AS claim_id, 'source-ws-t300-005' AS source_id, '维基文库《出塞 (秦時明月漢時關)》诗页，正文第3、4句' AS locator, '但使龍城飛將在，……不教胡馬度陰山。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-005-person' AS claim_id, 'source-ws-t300-005' AS source_id, '维基文库《出塞 (秦時明月漢時關)》诗页，正文第2、3句，另引本页页首署名' AS locator, '萬里{{另|長征人|征夫尚}}未還。……但使龍城飛將在，……| author   = 王昌齡' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-005-scene' AS background_id, 'text-work-t300-005-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-005-city' AS background_id, 'text-work-t300-005-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-005-world' AS background_id, 'text-work-t300-005-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-005-world' AS background_id, 'text-work-t300-005-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-005-person' AS background_id, 'text-work-t300-005-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-005-person' AS background_id, 'text-work-t300-005-ws' AS version_id, 3 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 020 無題四首 一
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-020-scene' AS id, 'BACKGROUND' AS entity_type, '020-scene' AS slug, '五更钟响' AS title, '说好要来，却只剩一句空话。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-020-city' AS id, 'BACKGROUND' AS entity_type, '020-city' AS slug, '灯光只照亮一半' AS title, '烛光笼着金色的翡翠鸟纹，麝香轻轻透过绣着芙蓉的帷帐。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-020-world' AS id, 'BACKGROUND' AS entity_type, '020-world' AS slug, '仙山外还有仙山' AS title, '传说里的刘郎已经嫌蓬山遥远，诗里的人却说，中间还隔着一万重蓬山。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-020-person' AS id, 'BACKGROUND' AS entity_type, '020-person' AS slug, '来不及磨浓的墨' AS title, '梦里为远别哭泣，想呼唤却发不出声。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-020-scene' AS id, 'bg-020-scene' AS subject_id, 'context' AS property_key, '说好要来，却只剩一句空话。楼上人看见月亮已经西斜，又听见五更的钟，整夜的等候到了头。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-020-city' AS id, 'bg-020-city' AS subject_id, 'context' AS property_key, '烛光笼着金色的翡翠鸟纹，麝香轻轻透过绣着芙蓉的帷帐。屋里还有光、有香气，却看不见等的那个人。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-020-world' AS id, 'bg-020-world' AS subject_id, 'context' AS property_key, '传说里的刘郎已经嫌蓬山遥远，诗里的人却说，中间还隔着一万重蓬山。路远到这个地步，连故事里的相逢也成了奢望。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-020-person' AS id, 'bg-020-person' AS subject_id, 'context' AS property_key, '梦里为远别哭泣，想呼唤却发不出声。醒来急着写信，墨还淡，信已写成。梦里和醒后，都有话赶不及说。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-020-scene' AS subject_id, 'context' AS property_key, 'claim-bg-020-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-020-city' AS subject_id, 'context' AS property_key, 'claim-bg-020-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-020-world' AS subject_id, 'context' AS property_key, 'claim-bg-020-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-020-person' AS subject_id, 'context' AS property_key, 'claim-bg-020-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-020-scene' AS id, 'work-t300-020' AS work_id, 'SCENE' AS layer, '说好要来，却只剩一句空话。楼上人看见月亮已经西斜，又听见五更的钟，整夜的等候到了头。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-020-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-020-city' AS id, 'work-t300-020' AS work_id, 'CITY' AS layer, '烛光笼着金色的翡翠鸟纹，麝香轻轻透过绣着芙蓉的帷帐。屋里还有光、有香气，却看不见等的那个人。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-020-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-020-world' AS id, 'work-t300-020' AS work_id, 'WORLD' AS layer, '传说里的刘郎已经嫌蓬山遥远，诗里的人却说，中间还隔着一万重蓬山。路远到这个地步，连故事里的相逢也成了奢望。' AS body_text, 'SENIOR' AS audience, 'claim-bg-020-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-020-person' AS id, 'work-t300-020' AS work_id, 'PERSON' AS layer, '梦里为远别哭泣，想呼唤却发不出声。醒来急着写信，墨还淡，信已写成。梦里和醒后，都有话赶不及说。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-020-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-020-scene' AS claim_id, 'source-quantangshi-539' AS source_id, '《全唐詩》卷539，以首句「來是空言去絕踪，」定位，正文第1、2句' AS locator, '來是空言去絕蹤……月斜樓上五更鐘' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-020-city' AS claim_id, 'source-quantangshi-539' AS source_id, '《全唐詩》卷539，以首句「來是空言去絕踪，」定位，正文第5、6句' AS locator, '蠟照半籠金翡翠……麝熏微度繡芙蓉' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-020-world' AS claim_id, 'source-quantangshi-539' AS source_id, '《全唐詩》卷539，以首句「來是空言去絕踪，」定位，正文第7、8句' AS locator, '劉郎已恨蓬山遠……更隔蓬山一萬重' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-020-person' AS claim_id, 'source-quantangshi-539' AS source_id, '《全唐詩》卷539，以首句「來是空言去絕踪，」定位，正文第3、4句' AS locator, '夢爲遠別啼難喚……書被催成墨未濃' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-020-scene' AS background_id, 'text-work-t300-020-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-020-scene' AS background_id, 'text-work-t300-020-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-020-city' AS background_id, 'text-work-t300-020-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-020-city' AS background_id, 'text-work-t300-020-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-020-world' AS background_id, 'text-work-t300-020-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-020-world' AS background_id, 'text-work-t300-020-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-020-person' AS background_id, 'text-work-t300-020-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-020-person' AS background_id, 'text-work-t300-020-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 024 爲有
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-024-scene' AS id, 'BACKGROUND' AS entity_type, '024-scene' AS slug, '屏风深处' AS title, '开头先让人看见云纹屏风，屏风里藏着一位娇美的女子。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-024-city' AS id, 'BACKGROUND' AS entity_type, '024-city' AS slug, '京城已暖' AS title, '凤城寒意退尽，照理春夜正好，她却说「怕」。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-024-world' AS id, 'BACKGROUND' AS entity_type, '024-world' AS slug, '天亮前的朝会' AS title, '丈夫得离开香暖的被衾赶早朝。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-024-person' AS id, 'BACKGROUND' AS entity_type, '024-person' AS slug, '一句带嗔的埋怨' AS title, '「无端」像在怪自己偏偏嫁了贵婿。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-024-scene' AS id, 'bg-024-scene' AS subject_id, 'context' AS property_key, '开头先让人看见云纹屏风，屏风里藏着一位娇美的女子。这个遮挡让读者也像站在闺房门外。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-024-city' AS id, 'bg-024-city' AS subject_id, 'context' AS property_key, '凤城寒意退尽，照理春夜正好，她却说「怕」。天气越温暖，这一个字越让人想知道缘由。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-024-world' AS id, 'bg-024-world' AS subject_id, 'context' AS property_key, '丈夫得离开香暖的被衾赶早朝。朝廷的一件日常公事，落到夫妻之间，就少了一段相守的时光。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-024-person' AS id, 'bg-024-person' AS subject_id, 'context' AS property_key, '「无端」像在怪自己偏偏嫁了贵婿。人人羡慕的身份，她想到的却是清早身边空下来的位置。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-024-scene' AS subject_id, 'context' AS property_key, 'claim-bg-024-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-024-city' AS subject_id, 'context' AS property_key, 'claim-bg-024-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-024-world' AS subject_id, 'context' AS property_key, 'claim-bg-024-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-024-person' AS subject_id, 'context' AS property_key, 'claim-bg-024-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-024-scene' AS id, 'work-t300-024' AS work_id, 'SCENE' AS layer, '开头先让人看见云纹屏风，屏风里藏着一位娇美的女子。这个遮挡让读者也像站在闺房门外。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-024-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-024-city' AS id, 'work-t300-024' AS work_id, 'CITY' AS layer, '凤城寒意退尽，照理春夜正好，她却说「怕」。天气越温暖，这一个字越让人想知道缘由。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-024-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-024-world' AS id, 'work-t300-024' AS work_id, 'WORLD' AS layer, '丈夫得离开香暖的被衾赶早朝。朝廷的一件日常公事，落到夫妻之间，就少了一段相守的时光。' AS body_text, 'SENIOR' AS audience, 'claim-bg-024-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-024-person' AS id, 'work-t300-024' AS work_id, 'PERSON' AS layer, '「无端」像在怪自己偏偏嫁了贵婿。人人羡慕的身份，她想到的却是清早身边空下来的位置。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-024-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-024-scene' AS claim_id, 'source-quantangshi-539' AS source_id, '《全唐詩》卷539，以首句「爲有雲屏無限嬌，」定位，正文第1句' AS locator, '爲有雲屏無限嬌' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-024-city' AS claim_id, 'source-quantangshi-539' AS source_id, '《全唐詩》卷539，以首句「爲有雲屏無限嬌，」定位，正文第2句' AS locator, '鳳城寒盡怕春宵' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-024-world' AS claim_id, 'source-quantangshi-539' AS source_id, '《全唐詩》卷539，以首句「爲有雲屏無限嬌，」定位，正文第4句' AS locator, '辜負香衾事早朝' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-024-person' AS claim_id, 'source-quantangshi-539' AS source_id, '《全唐詩》卷539，以首句「爲有雲屏無限嬌，」定位，正文第3、4句' AS locator, '無端嫁得金龜婿……辜負香衾事早朝' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-024-scene' AS background_id, 'text-work-t300-024-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-024-city' AS background_id, 'text-work-t300-024-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-024-world' AS background_id, 'text-work-t300-024-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-024-person' AS background_id, 'text-work-t300-024-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-024-person' AS background_id, 'text-work-t300-024-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 025 無題
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-025-scene' AS id, 'BACKGROUND' AS entity_type, '025-scene' AS slug, '花残时再分别' AS title, '相见已经够难，分手又是另一种难。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-025-city' AS id, 'BACKGROUND' AS entity_type, '025-city' AS slug, '镜前与月下' AS title, '清晨照镜的人担心鬓发改变，夜里低吟的人又该觉得月光冷。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-025-world' AS id, 'BACKGROUND' AS entity_type, '025-world' AS slug, '请青鸟走一趟' AS title, '蓬山听来路程不多，却还得托传信的青鸟探看。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-025-person' AS id, 'BACKGROUND' AS entity_type, '025-person' AS slug, '丝尽与泪干' AS title, '蚕活到尽头才吐完丝，蜡烛烧成灰才流尽蜡泪。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-025-scene' AS id, 'bg-025-scene' AS subject_id, 'context' AS property_key, '相见已经够难，分手又是另一种难。东风连残花都挽不住，正好接住了开头连用的两个「难」。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-025-city' AS id, 'bg-025-city' AS subject_id, 'context' AS property_key, '清晨照镜的人担心鬓发改变，夜里低吟的人又该觉得月光冷。「应觉」露出一点距离，其中一个人的处境只能靠想象。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-025-world' AS id, 'bg-025-world' AS subject_id, 'context' AS property_key, '蓬山听来路程不多，却还得托传信的青鸟探看。神话让人想象出一条通路，也显出一次普通探望有多难。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-025-person' AS id, 'bg-025-person' AS subject_id, 'context' AS property_key, '蚕活到尽头才吐完丝，蜡烛烧成灰才流尽蜡泪。「丝」让人听出「思」，烛泪又像人的泪，两件寻常事物把思念写成了漫长的消耗。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-025-scene' AS subject_id, 'context' AS property_key, 'claim-bg-025-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-025-city' AS subject_id, 'context' AS property_key, 'claim-bg-025-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-025-world' AS subject_id, 'context' AS property_key, 'claim-bg-025-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-025-person' AS subject_id, 'context' AS property_key, 'claim-bg-025-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-025-scene' AS id, 'work-t300-025' AS work_id, 'SCENE' AS layer, '相见已经够难，分手又是另一种难。东风连残花都挽不住，正好接住了开头连用的两个「难」。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-025-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-025-city' AS id, 'work-t300-025' AS work_id, 'CITY' AS layer, '清晨照镜的人担心鬓发改变，夜里低吟的人又该觉得月光冷。「应觉」露出一点距离，其中一个人的处境只能靠想象。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-025-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-025-world' AS id, 'work-t300-025' AS work_id, 'WORLD' AS layer, '蓬山听来路程不多，却还得托传信的青鸟探看。神话让人想象出一条通路，也显出一次普通探望有多难。' AS body_text, 'SENIOR' AS audience, 'claim-bg-025-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-025-person' AS id, 'work-t300-025' AS work_id, 'PERSON' AS layer, '蚕活到尽头才吐完丝，蜡烛烧成灰才流尽蜡泪。「丝」让人听出「思」，烛泪又像人的泪，两件寻常事物把思念写成了漫长的消耗。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-025-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-025-scene' AS claim_id, 'source-quantangshi-539' AS source_id, '《全唐詩》卷539，以首句「相見時難別亦難，」定位，正文第1、2句' AS locator, '相見時難別亦難……東風無力百花殘' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-025-city' AS claim_id, 'source-quantangshi-539' AS source_id, '《全唐詩》卷539，以首句「相見時難別亦難，」定位，正文第5、6句' AS locator, '曉鏡但愁雲鬢改……夜吟應覺月光寒' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-025-world' AS claim_id, 'source-quantangshi-539' AS source_id, '《全唐詩》卷539，以首句「相見時難別亦難，」定位，正文第7、8句' AS locator, '蓬山此去無多路……青鳥殷勤為探看' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-025-person' AS claim_id, 'source-quantangshi-539' AS source_id, '《全唐詩》卷539，以首句「相見時難別亦難，」定位，正文第3、4句' AS locator, '春蠶到死絲方盡……蠟炬成灰淚始乾' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-025-scene' AS background_id, 'text-work-t300-025-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-025-scene' AS background_id, 'text-work-t300-025-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-025-city' AS background_id, 'text-work-t300-025-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-025-city' AS background_id, 'text-work-t300-025-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-025-world' AS background_id, 'text-work-t300-025-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-025-world' AS background_id, 'text-work-t300-025-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-025-person' AS background_id, 'text-work-t300-025-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-025-person' AS background_id, 'text-work-t300-025-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 029 無題二首 一
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-029-scene' AS id, 'BACKGROUND' AS entity_type, '029-scene' AS slug, '深夜还在缝帐' AS title, '凤尾纹的薄罗叠了几重，织着碧色花纹的帐顶也要细细缝。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-029-city' AS id, 'BACKGROUND' AS entity_type, '029-city' AS slug, '车声经过的一刻' AS title, '圆扇像一轮月，抬起来还遮不住羞意；车轮已经响如雷。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-029-world' AS id, 'BACKGROUND' AS entity_type, '029-world' AS slug, '从灯烬到榴花' AS title, '灯烬暗下去，写一夜的寂寥；石榴花红了，时间已经可以用花期来数。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-029-person' AS id, 'BACKGROUND' AS entity_type, '029-person' AS slug, '始终没收到的话' AS title, '当时是车走得快，来不及开口；后来是「断无消息」，连迟到的一句话也没有。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-029-scene' AS id, 'bg-029-scene' AS subject_id, 'context' AS property_key, '凤尾纹的薄罗叠了几重，织着碧色花纹的帐顶也要细细缝。一个「深」字，把手上的针线一直牵到深夜。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-029-city' AS id, 'bg-029-city' AS subject_id, 'context' AS property_key, '圆扇像一轮月，抬起来还遮不住羞意；车轮已经响如雷。两个人原本近得能看见彼此，最终连一句话都没说上。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-029-world' AS id, 'bg-029-world' AS subject_id, 'context' AS property_key, '灯烬暗下去，写一夜的寂寥；石榴花红了，时间已经可以用花期来数。诗里用颜色的变化写出等待之久。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-029-person' AS id, 'bg-029-person' AS subject_id, 'context' AS property_key, '当时是车走得快，来不及开口；后来是「断无消息」，连迟到的一句话也没有。在这几句里，最让人放不下的是一次未能开始的交谈。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-029-scene' AS subject_id, 'context' AS property_key, 'claim-bg-029-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-029-city' AS subject_id, 'context' AS property_key, 'claim-bg-029-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-029-world' AS subject_id, 'context' AS property_key, 'claim-bg-029-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-029-person' AS subject_id, 'context' AS property_key, 'claim-bg-029-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-029-scene' AS id, 'work-t300-029' AS work_id, 'SCENE' AS layer, '凤尾纹的薄罗叠了几重，织着碧色花纹的帐顶也要细细缝。一个「深」字，把手上的针线一直牵到深夜。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-029-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-029-city' AS id, 'work-t300-029' AS work_id, 'CITY' AS layer, '圆扇像一轮月，抬起来还遮不住羞意；车轮已经响如雷。两个人原本近得能看见彼此，最终连一句话都没说上。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-029-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-029-world' AS id, 'work-t300-029' AS work_id, 'WORLD' AS layer, '灯烬暗下去，写一夜的寂寥；石榴花红了，时间已经可以用花期来数。诗里用颜色的变化写出等待之久。' AS body_text, 'SENIOR' AS audience, 'claim-bg-029-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-029-person' AS id, 'work-t300-029' AS work_id, 'PERSON' AS layer, '当时是车走得快，来不及开口；后来是「断无消息」，连迟到的一句话也没有。在这几句里，最让人放不下的是一次未能开始的交谈。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-029-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-029-scene' AS claim_id, 'source-quantangshi-540' AS source_id, '《全唐詩》卷540，以首句「鳳尾香羅薄幾重，」定位，正文第1、2句' AS locator, '鳳尾香羅薄幾重，……碧文圓頂夜深縫。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-029-city' AS claim_id, 'source-quantangshi-540' AS source_id, '《全唐詩》卷540，以首句「鳳尾香羅薄幾重，」定位，正文第3、4句' AS locator, '扇裁月魄羞難掩，……車走雷聲語未通。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-029-world' AS claim_id, 'source-quantangshi-540' AS source_id, '《全唐詩》卷540，以首句「鳳尾香羅薄幾重，」定位，正文第5、6句' AS locator, '曾是寂寥金燼暗，……斷無消息石榴紅。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-029-person' AS claim_id, 'source-quantangshi-540' AS source_id, '《全唐詩》卷540，以首句「鳳尾香羅薄幾重，」定位，正文第4、6句' AS locator, '車走雷聲語未通。……斷無消息石榴紅。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-029-scene' AS background_id, 'text-work-t300-029-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-029-scene' AS background_id, 'text-work-t300-029-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-029-city' AS background_id, 'text-work-t300-029-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-029-city' AS background_id, 'text-work-t300-029-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-029-world' AS background_id, 'text-work-t300-029-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-029-world' AS background_id, 'text-work-t300-029-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-029-person' AS background_id, 'text-work-t300-029-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-029-person' AS background_id, 'text-work-t300-029-ws' AS version_id, 6 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 040 灞上秋居
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-040-scene' AS id, 'BACKGROUND' AS entity_type, '040-scene' AS slug, '雨停才见雁' AS title, '灞原的风雨刚定，天将晚，雁阵频频从眼前经过。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-040-city' AS id, 'BACKGROUND' AS entity_type, '040-city' AS slug, '隔壁住着谁' AS title, '院子静得听得见露水滴下，隔着孤零零的一面墙，邻居是个野僧。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-040-world' AS id, 'BACKGROUND' AS entity_type, '040-world' AS slug, '郊门与求进之门' AS title, '「郊扉」是眼下借住的门，「何门」问的却是哪里容得下自己。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-040-person' AS id, 'BACKGROUND' AS entity_type, '040-person' AS slug, '灯下的异乡人' AS title, '树在他乡落叶，人守着寒灯独自过夜。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-040-scene' AS id, 'bg-040-scene' AS subject_id, 'context' AS property_key, '灞原的风雨刚定，天将晚，雁阵频频从眼前经过。雁有同行的队伍，也有要去的方向。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-040-city' AS id, 'bg-040-city' AS subject_id, 'context' AS property_key, '院子静得听得见露水滴下，隔着孤零零的一面墙，邻居是个野僧。诗人写住处，只点出这几样稀疏的声息。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-040-world' AS id, 'bg-040-world' AS subject_id, 'context' AS property_key, '「郊扉」是眼下借住的门，「何门」问的却是哪里容得下自己。一扇看得见的门，引出了有关前程的疑问。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-040-person' AS id, 'bg-040-person' AS subject_id, 'context' AS property_key, '树在他乡落叶，人守着寒灯独自过夜。两句几乎只摆出树、叶、灯、人，连一个「愁」字都用不着。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-040-scene' AS subject_id, 'context' AS property_key, 'claim-bg-040-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-040-city' AS subject_id, 'context' AS property_key, 'claim-bg-040-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-040-world' AS subject_id, 'context' AS property_key, 'claim-bg-040-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-040-person' AS subject_id, 'context' AS property_key, 'claim-bg-040-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-040-scene' AS id, 'work-t300-040' AS work_id, 'SCENE' AS layer, '灞原的风雨刚定，天将晚，雁阵频频从眼前经过。雁有同行的队伍，也有要去的方向。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-040-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-040-city' AS id, 'work-t300-040' AS work_id, 'CITY' AS layer, '院子静得听得见露水滴下，隔着孤零零的一面墙，邻居是个野僧。诗人写住处，只点出这几样稀疏的声息。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-040-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-040-world' AS id, 'work-t300-040' AS work_id, 'WORLD' AS layer, '「郊扉」是眼下借住的门，「何门」问的却是哪里容得下自己。一扇看得见的门，引出了有关前程的疑问。' AS body_text, 'SENIOR' AS audience, 'claim-bg-040-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-040-person' AS id, 'work-t300-040' AS work_id, 'PERSON' AS layer, '树在他乡落叶，人守着寒灯独自过夜。两句几乎只摆出树、叶、灯、人，连一个「愁」字都用不着。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-040-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-040-scene' AS claim_id, 'source-quantangshi-555' AS source_id, '《全唐詩》卷555，以首句「灞原風雨定，」定位，正文第1、2句' AS locator, '灞原風雨定，……晚見雁行頻。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-040-city' AS claim_id, 'source-quantangshi-555' AS source_id, '《全唐詩》卷555，以首句「灞原風雨定，」定位，正文第5、6句' AS locator, '空園白露滴，……孤壁野僧鄰。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-040-world' AS claim_id, 'source-quantangshi-555' AS source_id, '《全唐詩》卷555，以首句「灞原風雨定，」定位，正文第7、8句' AS locator, '寄臥郊扉久，……何門致此身。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-040-person' AS claim_id, 'source-quantangshi-555' AS source_id, '《全唐詩》卷555，以首句「灞原風雨定，」定位，正文第3、4句' AS locator, '落葉他鄉樹，……寒燈獨夜人。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-040-scene' AS background_id, 'text-work-t300-040-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-040-scene' AS background_id, 'text-work-t300-040-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-040-city' AS background_id, 'text-work-t300-040-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-040-city' AS background_id, 'text-work-t300-040-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-040-world' AS background_id, 'text-work-t300-040-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-040-world' AS background_id, 'text-work-t300-040-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-040-person' AS background_id, 'text-work-t300-040-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-040-person' AS background_id, 'text-work-t300-040-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 043 春怨
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-043-scene' AS id, 'BACKGROUND' AS entity_type, '043-scene' AS slug, '先把黄莺赶走' AS title, '一开口就是「打起黄莺儿」，像听见有人急忙起身赶鸟。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-043-city' AS id, 'BACKGROUND' AS entity_type, '043-city' AS slug, '枝头离梦太近' AS title, '鸟在枝头叫，声音就能传到睡梦里。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-043-world' AS id, 'BACKGROUND' AS entity_type, '043-world' AS slug, '梦才能到的辽西' AS title, '直到末句，闺房以外才出现地名辽西。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-043-person' AS id, 'BACKGROUND' AS entity_type, '043-person' AS slug, '她惜的是梦的下半截' AS title, '她没说梦见了谁，只说自己还没能到辽西。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-043-scene' AS id, 'bg-043-scene' AS subject_id, 'context' AS property_key, '一开口就是「打起黄莺儿」，像听见有人急忙起身赶鸟。诗故意让我们先看动作，再慢慢听她解释。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-043-city' AS id, 'bg-043-city' AS subject_id, 'context' AS property_key, '鸟在枝头叫，声音就能传到睡梦里。她急着让鸟停下，读到「惊妾梦」，才知道这声音妨碍了什么。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-043-world' AS id, 'bg-043-world' AS subject_id, 'context' AS property_key, '直到末句，闺房以外才出现地名辽西。梦原本能替她走完这段远路；人一醒，那距离又横在眼前。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-043-person' AS id, 'bg-043-person' AS subject_id, 'context' AS property_key, '她没说梦见了谁，只说自己还没能到辽西。偏偏在快要抵达前醒来，这才是她对一只鸟发脾气的缘故。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-043-scene' AS subject_id, 'context' AS property_key, 'claim-bg-043-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-043-city' AS subject_id, 'context' AS property_key, 'claim-bg-043-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-043-world' AS subject_id, 'context' AS property_key, 'claim-bg-043-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-043-person' AS subject_id, 'context' AS property_key, 'claim-bg-043-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-043-scene' AS id, 'work-t300-043' AS work_id, 'SCENE' AS layer, '一开口就是「打起黄莺儿」，像听见有人急忙起身赶鸟。诗故意让我们先看动作，再慢慢听她解释。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-043-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-043-city' AS id, 'work-t300-043' AS work_id, 'CITY' AS layer, '鸟在枝头叫，声音就能传到睡梦里。她急着让鸟停下，读到「惊妾梦」，才知道这声音妨碍了什么。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-043-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-043-world' AS id, 'work-t300-043' AS work_id, 'WORLD' AS layer, '直到末句，闺房以外才出现地名辽西。梦原本能替她走完这段远路；人一醒，那距离又横在眼前。' AS body_text, 'SENIOR' AS audience, 'claim-bg-043-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-043-person' AS id, 'work-t300-043' AS work_id, 'PERSON' AS layer, '她没说梦见了谁，只说自己还没能到辽西。偏偏在快要抵达前醒来，这才是她对一只鸟发脾气的缘故。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-043-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-043-scene' AS claim_id, 'source-ws-t300-043' AS source_id, '维基文库《春怨 (金昌緒)》诗页，正文第1句' AS locator, '{{另|打|卻}}起黃鶯兒，' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-043-city' AS claim_id, 'source-ws-t300-043' AS source_id, '维基文库《春怨 (金昌緒)》诗页，正文第2、3句' AS locator, '莫教枝上啼。……{{另|啼時|幾迴}}驚妾夢，' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-043-world' AS claim_id, 'source-ws-t300-043' AS source_id, '维基文库《春怨 (金昌緒)》诗页，正文第4句' AS locator, '不得到遼西。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-043-person' AS claim_id, 'source-ws-t300-043' AS source_id, '维基文库《春怨 (金昌緒)》诗页，正文第3、4句' AS locator, '{{另|啼時|幾迴}}驚妾夢，……不得到遼西。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-043-scene' AS background_id, 'text-work-t300-043-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-043-city' AS background_id, 'text-work-t300-043-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-043-city' AS background_id, 'text-work-t300-043-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-043-world' AS background_id, 'text-work-t300-043-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-043-person' AS background_id, 'text-work-t300-043-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-043-person' AS background_id, 'text-work-t300-043-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 100 餞別王十一南遊
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-100-scene' AS id, 'BACKGROUND' AS entity_type, '100-scene' AS slug, '手还在挥' AS title, '烟水越显得开阔，远去的人越难看清。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-100-city' AS id, 'BACKGROUND' AS entity_type, '100-city' AS slug, '青山留在岸边' AS title, '飞鸟没入远处，目光追着追着，最后只剩青山朝着自己。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-100-world' AS id, 'BACKGROUND' AS entity_type, '100-world' AS slug, '一帆驶向五湖' AS title, '从长江上尚可辨认的一面帆，想到落日下五湖的春色。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-100-person' AS id, 'BACKGROUND' AS entity_type, '100-person' AS slug, '沙洲上还有一个人' AS title, '镜头回到水中小洲和白蘋。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-100-scene' AS id, 'bg-100-scene' AS subject_id, 'context' AS property_key, '烟水越显得开阔，远去的人越难看清。送者还在挥手，泪却已经沾湿手巾，眼前的景和手上的动作同时停在告别处。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-100-city' AS id, 'bg-100-city' AS subject_id, 'context' AS property_key, '飞鸟没入远处，目光追着追着，最后只剩青山朝着自己。「空向人」把山写得像一位无法应答的送客人。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-100-world' AS id, 'bg-100-world' AS subject_id, 'context' AS property_key, '从长江上尚可辨认的一面帆，想到落日下五湖的春色。视线追不上船，想象却能陪朋友再走一程。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-100-person' AS id, 'bg-100-person' AS subject_id, 'context' AS property_key, '镜头回到水中小洲和白蘋。那句「谁见」是留在岸上的人问的；朋友的去向有人挂念，自己的相思却无人看见。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-100-scene' AS subject_id, 'context' AS property_key, 'claim-bg-100-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-100-city' AS subject_id, 'context' AS property_key, 'claim-bg-100-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-100-world' AS subject_id, 'context' AS property_key, 'claim-bg-100-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-100-person' AS subject_id, 'context' AS property_key, 'claim-bg-100-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-100-scene' AS id, 'work-t300-100' AS work_id, 'SCENE' AS layer, '烟水越显得开阔，远去的人越难看清。送者还在挥手，泪却已经沾湿手巾，眼前的景和手上的动作同时停在告别处。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-100-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-100-city' AS id, 'work-t300-100' AS work_id, 'CITY' AS layer, '飞鸟没入远处，目光追着追着，最后只剩青山朝着自己。「空向人」把山写得像一位无法应答的送客人。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-100-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-100-world' AS id, 'work-t300-100' AS work_id, 'WORLD' AS layer, '从长江上尚可辨认的一面帆，想到落日下五湖的春色。视线追不上船，想象却能陪朋友再走一程。' AS body_text, 'SENIOR' AS audience, 'claim-bg-100-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-100-person' AS id, 'work-t300-100' AS work_id, 'PERSON' AS layer, '镜头回到水中小洲和白蘋。那句「谁见」是留在岸上的人问的；朋友的去向有人挂念，自己的相思却无人看见。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-100-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-100-scene' AS claim_id, 'source-ws-t300-100' AS source_id, '维基文库《餞別王十一南遊》诗页，正文第1、2句' AS locator, '望君煙水闊，……揮手淚霑巾。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-100-city' AS claim_id, 'source-ws-t300-100' AS source_id, '维基文库《餞別王十一南遊》诗页，正文第3、4句' AS locator, '飛鳥沒何處，……青山空向人。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-100-world' AS claim_id, 'source-ws-t300-100' AS source_id, '维基文库《餞別王十一南遊》诗页，正文第5、6句' AS locator, '長江一帆遠，……落日五湖春。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-100-person' AS claim_id, 'source-ws-t300-100' AS source_id, '维基文库《餞別王十一南遊》诗页，正文第7、8句' AS locator, '誰見汀洲上，……相思愁白蘋。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-100-scene' AS background_id, 'text-work-t300-100-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-100-scene' AS background_id, 'text-work-t300-100-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-100-city' AS background_id, 'text-work-t300-100-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-100-city' AS background_id, 'text-work-t300-100-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-100-world' AS background_id, 'text-work-t300-100-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-100-world' AS background_id, 'text-work-t300-100-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-100-person' AS background_id, 'text-work-t300-100-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-100-person' AS background_id, 'text-work-t300-100-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 101 江州重別薛六柳八二員外
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-101-scene' AS id, 'BACKGROUND' AS entity_type, '101-scene' AS slug, '月下雁过，山间叶落' AS title, '江上月明，一行雁飞过；淮南树木落叶，楚地山形愈显。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-101-city' AS id, 'BACKGROUND' AS entity_type, '101-city' AS slug, '水边能安身吗' AS title, '眼下离水滨近，暂且算一件快事。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-101-world' AS id, 'BACKGROUND' AS entity_type, '101-world' AS slug, '诏书来到以后' AS title, '起句的「岂料」写接到优诏的意外，接下来却只说自己学会了醉中唱歌。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-101-person' AS id, 'BACKGROUND' AS entity_type, '101-person' AS slug, '临别的一声小心' AS title, '诗人觉得自己老迈，人人都嫌弃。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-101-scene' AS id, 'bg-101-scene' AS subject_id, 'context' AS property_key, '江上月明，一行雁飞过；淮南树木落叶，楚地山形愈显。雁在动，山留在原处，秋意铺满两人将要分开的天地。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-101-city' AS id, 'bg-101-city' AS subject_id, 'context' AS property_key, '眼下离水滨近，暂且算一件快事。可一低头看见自己的白发，这点宽慰便挡不住年华老去。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-101-world' AS id, 'bg-101-world' AS subject_id, 'context' AS property_key, '起句的「岂料」写接到优诏的意外，接下来却只说自己学会了醉中唱歌。官场消息看似可喜，他说起身世仍带苦味。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-101-person' AS id, 'bg-101-person' AS subject_id, 'context' AS property_key, '诗人觉得自己老迈，人人都嫌弃。偏偏友人还叮嘱一句「慎风波」，江上确有风浪，这句话也装得下对他往后处境的担心。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-101-scene' AS subject_id, 'context' AS property_key, 'claim-bg-101-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-101-city' AS subject_id, 'context' AS property_key, 'claim-bg-101-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-101-world' AS subject_id, 'context' AS property_key, 'claim-bg-101-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-101-person' AS subject_id, 'context' AS property_key, 'claim-bg-101-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-101-scene' AS id, 'work-t300-101' AS work_id, 'SCENE' AS layer, '江上月明，一行雁飞过；淮南树木落叶，楚地山形愈显。雁在动，山留在原处，秋意铺满两人将要分开的天地。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-101-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-101-city' AS id, 'work-t300-101' AS work_id, 'CITY' AS layer, '眼下离水滨近，暂且算一件快事。可一低头看见自己的白发，这点宽慰便挡不住年华老去。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-101-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-101-world' AS id, 'work-t300-101' AS work_id, 'WORLD' AS layer, '起句的「岂料」写接到优诏的意外，接下来却只说自己学会了醉中唱歌。官场消息看似可喜，他说起身世仍带苦味。' AS body_text, 'SENIOR' AS audience, 'claim-bg-101-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-101-person' AS id, 'work-t300-101' AS work_id, 'PERSON' AS layer, '诗人觉得自己老迈，人人都嫌弃。偏偏友人还叮嘱一句「慎风波」，江上确有风浪，这句话也装得下对他往后处境的担心。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-101-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-101-scene' AS claim_id, 'source-ws-t300-101' AS source_id, '维基文库《江州重別薛六柳八二員外》诗页，正文第3、4句' AS locator, '江上月明胡鴈過，……淮南木落楚山多。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-101-city' AS claim_id, 'source-ws-t300-101' AS source_id, '维基文库《江州重別薛六柳八二員外》诗页，正文第5、6句' AS locator, '寄身且喜滄洲近，……顧影無如白髮何。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-101-world' AS claim_id, 'source-ws-t300-101' AS source_id, '维基文库《江州重別薛六柳八二員外》诗页，正文第1、2句' AS locator, '生涯豈料承優詔，……世事空知學醉歌。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-101-person' AS claim_id, 'source-ws-t300-101' AS source_id, '维基文库《江州重別薛六柳八二員外》诗页，正文第7、8句' AS locator, '今日龍鍾人共棄，……媿君猶遣慎風波。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-101-scene' AS background_id, 'text-work-t300-101-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-101-scene' AS background_id, 'text-work-t300-101-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-101-city' AS background_id, 'text-work-t300-101-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-101-city' AS background_id, 'text-work-t300-101-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-101-world' AS background_id, 'text-work-t300-101-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-101-world' AS background_id, 'text-work-t300-101-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-101-person' AS background_id, 'text-work-t300-101-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-101-person' AS background_id, 'text-work-t300-101-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 102 長沙過賈誼宅
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-102-scene' AS id, 'BACKGROUND' AS entity_type, '102-scene' AS slug, '秋草间寻旧宅' AS title, '独自穿过秋草来寻，旧宅的主人早已不在。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-102-city' AS id, 'BACKGROUND' AS entity_type, '102-city' AS slug, '长沙留住了什么' AS title, '贾谊在此谪居，诗先数出三年，再一下伸到「万古」。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-102-world' AS id, 'BACKGROUND' AS entity_type, '102-world' AS slug, '明君与失意之臣' AS title, '汉文帝被称为有道，贾谊得到的恩遇却仍嫌薄。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-102-person' AS id, 'BACKGROUND' AS entity_type, '102-person' AS slug, '隔世问一句为什么' AS title, '江山寂静，草木凋落，来访的人却忽然称贾谊为「君」。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-102-scene' AS id, 'bg-102-scene' AS subject_id, 'context' AS property_key, '独自穿过秋草来寻，旧宅的主人早已不在。寒林里能见到的只有斜阳，一「寻」一「见」，结果落在了空处。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-102-city' AS id, 'bg-102-city' AS subject_id, 'context' AS property_key, '贾谊在此谪居，诗先数出三年，再一下伸到「万古」。那个人离开了长沙，后来人来到此地，仍会想起楚客的悲哀。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-102-world' AS id, 'bg-102-world' AS subject_id, 'context' AS property_key, '汉文帝被称为有道，贾谊得到的恩遇却仍嫌薄。问湘水知不知道凭吊，更显出一个人的委屈很难向谁说清。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-102-person' AS id, 'bg-102-person' AS subject_id, 'context' AS property_key, '江山寂静，草木凋落，来访的人却忽然称贾谊为「君」。他像站在一位朋友面前，替对方追问，为了什么竟走到了天涯？' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-102-scene' AS subject_id, 'context' AS property_key, 'claim-bg-102-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-102-city' AS subject_id, 'context' AS property_key, 'claim-bg-102-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-102-world' AS subject_id, 'context' AS property_key, 'claim-bg-102-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-102-person' AS subject_id, 'context' AS property_key, 'claim-bg-102-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-102-scene' AS id, 'work-t300-102' AS work_id, 'SCENE' AS layer, '独自穿过秋草来寻，旧宅的主人早已不在。寒林里能见到的只有斜阳，一「寻」一「见」，结果落在了空处。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-102-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-102-city' AS id, 'work-t300-102' AS work_id, 'CITY' AS layer, '贾谊在此谪居，诗先数出三年，再一下伸到「万古」。那个人离开了长沙，后来人来到此地，仍会想起楚客的悲哀。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-102-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-102-world' AS id, 'work-t300-102' AS work_id, 'WORLD' AS layer, '汉文帝被称为有道，贾谊得到的恩遇却仍嫌薄。问湘水知不知道凭吊，更显出一个人的委屈很难向谁说清。' AS body_text, 'SENIOR' AS audience, 'claim-bg-102-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-102-person' AS id, 'work-t300-102' AS work_id, 'PERSON' AS layer, '江山寂静，草木凋落，来访的人却忽然称贾谊为「君」。他像站在一位朋友面前，替对方追问，为了什么竟走到了天涯？' AS body_text, 'JUNIOR' AS audience, 'claim-bg-102-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-102-scene' AS claim_id, 'source-ws-t300-102' AS source_id, '维基文库《長沙過賈誼宅》诗页，正文第3、4句' AS locator, '秋草{{另|獨|漸}}尋人去後，……寒林空見日斜時。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-102-city' AS claim_id, 'source-ws-t300-102' AS source_id, '维基文库《長沙過賈誼宅》诗页，正文第1、2句' AS locator, '三年謫宦此棲遲，……萬古惟留楚{{另|客|國}}悲。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-102-world' AS claim_id, 'source-ws-t300-102' AS source_id, '维基文库《長沙過賈誼宅》诗页，正文第5、6句' AS locator, '漢文有道恩猶薄，……湘水無情弔豈知。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-102-person' AS claim_id, 'source-ws-t300-102' AS source_id, '维基文库《長沙過賈誼宅》诗页，正文第7、8句' AS locator, '寂寂江山{{另|搖落處|正搖落}}，……憐君何事到天涯。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-102-scene' AS background_id, 'text-work-t300-102-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-102-scene' AS background_id, 'text-work-t300-102-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-102-city' AS background_id, 'text-work-t300-102-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-102-city' AS background_id, 'text-work-t300-102-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-102-world' AS background_id, 'text-work-t300-102-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-102-world' AS background_id, 'text-work-t300-102-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-102-person' AS background_id, 'text-work-t300-102-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-102-person' AS background_id, 'text-work-t300-102-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 151 尋西山隱者不遇
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-151-scene' AS id, 'BACKGROUND' AS entity_type, '151-scene' AS slug, '敲门以后' AS title, '登了三十里山路，峰顶才有一间茅屋。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-151-city' AS id, 'BACKGROUND' AS entity_type, '151-city' AS slug, '山路还通往哪里' AS title, '客人猜主人或许驾柴车出了门，又或许在秋水边钓鱼。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-151-world' AS id, 'BACKGROUND' AS entity_type, '151-world' AS slug, '山居怎样改变耳目' AS title, '雨后的草色可以看，晚窗里的松声可以听。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-151-person' AS id, 'BACKGROUND' AS entity_type, '151-person' AS slug, '兴尽便下山' AS title, '一场拜访少了宾主相见的礼数，却让访客领会了清静的好处。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-151-scene' AS id, 'bg-151-scene' AS subject_id, 'context' AS property_key, '登了三十里山路，峰顶才有一间茅屋。敲门没有僮仆应声，探头望去，屋里只见案几；主人缺席，生活的痕迹还在。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-151-city' AS id, 'bg-151-city' AS subject_id, 'context' AS property_key, '客人猜主人或许驾柴车出了门，又或许在秋水边钓鱼。两个人差一点就能遇见，他费力登到高处，依旧只能仰慕对方。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-151-world' AS id, 'bg-151-world' AS subject_id, 'context' AS property_key, '雨后的草色可以看，晚窗里的松声可以听。留得久了，山中幽静也一点点洗去心里的纷扰，访客亲自尝到了这种生活的滋味。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-151-person' AS id, 'bg-151-person' AS subject_id, 'context' AS property_key, '一场拜访少了宾主相见的礼数，却让访客领会了清静的好处。他等到游兴尽了才下山，反问一句，何必一定要等到那个人呢？' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-151-scene' AS subject_id, 'context' AS property_key, 'claim-bg-151-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-151-city' AS subject_id, 'context' AS property_key, 'claim-bg-151-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-151-world' AS subject_id, 'context' AS property_key, 'claim-bg-151-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-151-person' AS subject_id, 'context' AS property_key, 'claim-bg-151-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-151-scene' AS id, 'work-t300-151' AS work_id, 'SCENE' AS layer, '登了三十里山路，峰顶才有一间茅屋。敲门没有僮仆应声，探头望去，屋里只见案几；主人缺席，生活的痕迹还在。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-151-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-151-city' AS id, 'work-t300-151' AS work_id, 'CITY' AS layer, '客人猜主人或许驾柴车出了门，又或许在秋水边钓鱼。两个人差一点就能遇见，他费力登到高处，依旧只能仰慕对方。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-151-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-151-world' AS id, 'work-t300-151' AS work_id, 'WORLD' AS layer, '雨后的草色可以看，晚窗里的松声可以听。留得久了，山中幽静也一点点洗去心里的纷扰，访客亲自尝到了这种生活的滋味。' AS body_text, 'SENIOR' AS audience, 'claim-bg-151-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-151-person' AS id, 'work-t300-151' AS work_id, 'PERSON' AS layer, '一场拜访少了宾主相见的礼数，却让访客领会了清静的好处。他等到游兴尽了才下山，反问一句，何必一定要等到那个人呢？' AS body_text, 'JUNIOR' AS audience, 'claim-bg-151-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-151-scene' AS claim_id, 'source-ws-t300-151' AS source_id, '维基文库《尋西山隱者不遇》诗页，正文第1、2、3、4句' AS locator, '絕頂一茅茨，……直{{另|上|下}}三十里。……扣關無僮僕，……窺室唯案几。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-151-city' AS claim_id, 'source-ws-t300-151' AS source_id, '维基文库《尋西山隱者不遇》诗页，正文第5、6、7、8句' AS locator, '若非巾柴車，……應是釣秋水。……差池不相見，……黽勉空仰止。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-151-world' AS claim_id, 'source-ws-t300-151' AS source_id, '维基文库《尋西山隱者不遇》诗页，正文第9、10、11、12句' AS locator, '草色新雨中，……松聲晚牕裏。……及茲契幽絕，……自足蕩心耳{{*|一本無此二句}}。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-151-person' AS claim_id, 'source-ws-t300-151' AS source_id, '维基文库《尋西山隱者不遇》诗页，正文第13、14、15、16句' AS locator, '雖無賓主意，……頗得清淨理。……興盡方下山，……何必待{{另|之|夫}}子。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-151-scene' AS background_id, 'text-work-t300-151-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-scene' AS background_id, 'text-work-t300-151-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-scene' AS background_id, 'text-work-t300-151-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-scene' AS background_id, 'text-work-t300-151-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-city' AS background_id, 'text-work-t300-151-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-city' AS background_id, 'text-work-t300-151-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-city' AS background_id, 'text-work-t300-151-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-city' AS background_id, 'text-work-t300-151-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-world' AS background_id, 'text-work-t300-151-ws' AS version_id, 9 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-world' AS background_id, 'text-work-t300-151-ws' AS version_id, 10 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-world' AS background_id, 'text-work-t300-151-ws' AS version_id, 11 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-world' AS background_id, 'text-work-t300-151-ws' AS version_id, 12 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-person' AS background_id, 'text-work-t300-151-ws' AS version_id, 13 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-person' AS background_id, 'text-work-t300-151-ws' AS version_id, 14 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-person' AS background_id, 'text-work-t300-151-ws' AS version_id, 15 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-151-person' AS background_id, 'text-work-t300-151-ws' AS version_id, 16 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 156 望薊門
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-156-scene' AS id, 'BACKGROUND' AS entity_type, '156-scene' AS slug, '一望先闻军声' AS title, '客人登上燕台，本是向远方看，却先被军营里喧响的鼓吹惊动。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-156-city' AS id, 'BACKGROUND' AS entity_type, '156-city' AS slug, '雪光照着高旗' AS title, '积雪把寒光送向远处，天快亮时，高高的旗帜在晨色里摇动。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-156-world' AS id, 'BACKGROUND' AS entity_type, '156-world' AS slug, '蓟城的两面' AS title, '烽火向远处延伸，仿佛接着边地的月；海边云山又从四周拥住蓟城。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-156-person' AS id, 'BACKGROUND' AS entity_type, '156-person' AS slug, '从旁观到请命' AS title, '说话人自称并非年少投笔从军的书吏，却也想请得长缨去立功。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-156-scene' AS id, 'bg-156-scene' AS subject_id, 'context' AS property_key, '客人登上燕台，本是向远方看，却先被军营里喧响的鼓吹惊动。「惊」把观看变成了一次切身的震动。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-156-city' AS id, 'bg-156-city' AS subject_id, 'context' AS property_key, '积雪把寒光送向远处，天快亮时，高高的旗帜在晨色里摇动。先铺开一片白，再让目光找到边营的位置。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-156-world' AS id, 'bg-156-world' AS subject_id, 'context' AS property_key, '烽火向远处延伸，仿佛接着边地的月；海边云山又从四周拥住蓟城。一面开阔，一面环抱，写出这座边城所处的地势。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-156-person' AS id, 'bg-156-person' AS subject_id, 'context' AS property_key, '说话人自称并非年少投笔从军的书吏，却也想请得长缨去立功。开头登台的客人，到这里已经想走进眼前的军营。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-156-scene' AS subject_id, 'context' AS property_key, 'claim-bg-156-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-156-city' AS subject_id, 'context' AS property_key, 'claim-bg-156-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-156-world' AS subject_id, 'context' AS property_key, 'claim-bg-156-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-156-person' AS subject_id, 'context' AS property_key, 'claim-bg-156-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-156-scene' AS id, 'work-t300-156' AS work_id, 'SCENE' AS layer, '客人登上燕台，本是向远方看，却先被军营里喧响的鼓吹惊动。「惊」把观看变成了一次切身的震动。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-156-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-156-city' AS id, 'work-t300-156' AS work_id, 'CITY' AS layer, '积雪把寒光送向远处，天快亮时，高高的旗帜在晨色里摇动。先铺开一片白，再让目光找到边营的位置。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-156-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-156-world' AS id, 'work-t300-156' AS work_id, 'WORLD' AS layer, '烽火向远处延伸，仿佛接着边地的月；海边云山又从四周拥住蓟城。一面开阔，一面环抱，写出这座边城所处的地势。' AS body_text, 'SENIOR' AS audience, 'claim-bg-156-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-156-person' AS id, 'work-t300-156' AS work_id, 'PERSON' AS layer, '说话人自称并非年少投笔从军的书吏，却也想请得长缨去立功。开头登台的客人，到这里已经想走进眼前的军营。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-156-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-156-scene' AS claim_id, 'source-ws-t300-156' AS source_id, '维基文库《望薊門》诗页，正文第1、2句' AS locator, '燕臺一{{另|望|去}}客心驚，……{{另|簫|笳}}鼓喧喧漢將營。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-156-city' AS claim_id, 'source-ws-t300-156' AS source_id, '维基文库《望薊門》诗页，正文第3、4句' AS locator, '萬里寒光生積雪，……三邊曙色動{{另|危|行}}旌。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-156-world' AS claim_id, 'source-ws-t300-156' AS source_id, '维基文库《望薊門》诗页，正文第5、6句' AS locator, '沙場烽火連胡月，……海畔雲山擁薊城。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-156-person' AS claim_id, 'source-ws-t300-156' AS source_id, '维基文库《望薊門》诗页，正文第7、8句' AS locator, '少小雖非投筆吏，……論功還欲請長纓。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-156-scene' AS background_id, 'text-work-t300-156-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-156-scene' AS background_id, 'text-work-t300-156-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-156-city' AS background_id, 'text-work-t300-156-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-156-city' AS background_id, 'text-work-t300-156-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-156-world' AS background_id, 'text-work-t300-156-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-156-world' AS background_id, 'text-work-t300-156-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-156-person' AS background_id, 'text-work-t300-156-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-156-person' AS background_id, 'text-work-t300-156-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 158 古從軍行
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-158-scene' AS id, 'BACKGROUND' AS entity_type, '158-scene' AS slug, '从白日守到黄昏' AS title, '白天上山望烽火，黄昏到交河喂马。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-158-city' AS id, 'BACKGROUND' AS entity_type, '158-city' AS slug, '大漠两边都有人流泪' AS title, '满天云下看不见城郭，雨雪一直连着沙漠。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-158-world' AS id, 'BACKGROUND' AS entity_type, '158-world' AS slug, '带回来的葡萄' AS title, '年年有人埋骨荒外，诗的末尾却只写看见葡萄传入汉家。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-158-person' AS id, 'BACKGROUND' AS entity_type, '158-person' AS slug, '回程被挡住' AS title, '士卒听说玉门仍被遮断，只好拿性命跟随战车前进。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-158-scene' AS id, 'bg-158-scene' AS subject_id, 'context' AS property_key, '白天上山望烽火，黄昏到交河喂马。风沙里响起军中的刁斗，琵琶声又带着幽怨；一天的辛劳落下去，耳朵还歇不了。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-158-city' AS id, 'bg-158-city' AS subject_id, 'context' AS property_key, '满天云下看不见城郭，雨雪一直连着沙漠。雁一夜又一夜地哀鸣，诗还特意让人看见胡儿脸上成双的泪珠。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-158-world' AS id, 'bg-158-world' AS subject_id, 'context' AS property_key, '年年有人埋骨荒外，诗的末尾却只写看见葡萄传入汉家。一个「空」字，把带回的物产和回不来的人放在了一起。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-158-person' AS id, 'bg-158-person' AS subject_id, 'context' AS property_key, '士卒听说玉门仍被遮断，只好拿性命跟随战车前进。「闻道」是军中传来的消息，听消息的人连自己的去留也难做主。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-158-scene' AS subject_id, 'context' AS property_key, 'claim-bg-158-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-158-city' AS subject_id, 'context' AS property_key, 'claim-bg-158-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-158-world' AS subject_id, 'context' AS property_key, 'claim-bg-158-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-158-person' AS subject_id, 'context' AS property_key, 'claim-bg-158-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-158-scene' AS id, 'work-t300-158' AS work_id, 'SCENE' AS layer, '白天上山望烽火，黄昏到交河喂马。风沙里响起军中的刁斗，琵琶声又带着幽怨；一天的辛劳落下去，耳朵还歇不了。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-158-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-158-city' AS id, 'work-t300-158' AS work_id, 'CITY' AS layer, '满天云下看不见城郭，雨雪一直连着沙漠。雁一夜又一夜地哀鸣，诗还特意让人看见胡儿脸上成双的泪珠。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-158-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-158-world' AS id, 'work-t300-158' AS work_id, 'WORLD' AS layer, '年年有人埋骨荒外，诗的末尾却只写看见葡萄传入汉家。一个「空」字，把带回的物产和回不来的人放在了一起。' AS body_text, 'SENIOR' AS audience, 'claim-bg-158-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-158-person' AS id, 'work-t300-158' AS work_id, 'PERSON' AS layer, '士卒听说玉门仍被遮断，只好拿性命跟随战车前进。「闻道」是军中传来的消息，听消息的人连自己的去留也难做主。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-158-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-158-scene' AS claim_id, 'source-ws-t300-158' AS source_id, '维基文库《古從軍行》诗页，正文第1、2、3、4句' AS locator, '白日登山望烽火，……黃昏飲馬傍交河。……行人刁斗風沙暗，……公主琵琶幽怨多。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-158-city' AS claim_id, 'source-ws-t300-158' AS source_id, '维基文库《古從軍行》诗页，正文第5、6、7、8句' AS locator, '野雲萬里無城郭，……雨雪紛紛連大漠。……胡鴈哀鳴夜夜飛，……胡兒眼淚雙雙落。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-158-world' AS claim_id, 'source-ws-t300-158' AS source_id, '维基文库《古從軍行》诗页，正文第11、12句' AS locator, '年年戰骨埋荒外，……空見蒲桃入漢家。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-158-person' AS claim_id, 'source-ws-t300-158' AS source_id, '维基文库《古從軍行》诗页，正文第9、10句' AS locator, '聞道玉門猶被遮，……應將性命逐輕車。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-158-scene' AS background_id, 'text-work-t300-158-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-158-scene' AS background_id, 'text-work-t300-158-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-158-scene' AS background_id, 'text-work-t300-158-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-158-scene' AS background_id, 'text-work-t300-158-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-158-city' AS background_id, 'text-work-t300-158-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-158-city' AS background_id, 'text-work-t300-158-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-158-city' AS background_id, 'text-work-t300-158-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-158-city' AS background_id, 'text-work-t300-158-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-158-world' AS background_id, 'text-work-t300-158-ws' AS version_id, 11 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-158-world' AS background_id, 'text-work-t300-158-ws' AS version_id, 12 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-158-person' AS background_id, 'text-work-t300-158-ws' AS version_id, 9 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-158-person' AS background_id, 'text-work-t300-158-ws' AS version_id, 10 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 159 琴歌
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-159-scene' AS id, 'BACKGROUND' AS entity_type, '159-scene' AS slug, '开席，请奏琴' AS title, '主人备酒，请来自广陵的客人操琴。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-159-city' AS id, 'BACKGROUND' AS entity_type, '159-city' AS slug, '城头的月与衣里的风' AS title, '月色下，城头的乌鸦有些飞起。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-159-world' AS id, 'BACKGROUND' AS entity_type, '159-world' AS slug, '一座人如何听琴' AS title, '琴音一动，万物仿佛都安静下来。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-159-person' AS id, 'BACKGROUND' AS entity_type, '159-person' AS slug, '一曲之后想起云山' AS title, '说话人提起自己奉使清淮，路有千余里；话锋一转，想从此走向云山。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-159-scene' AS id, 'bg-159-scene' AS subject_id, 'context' AS property_key, '主人备酒，请来自广陵的客人操琴。炉边烛光渐亮，琴手先弹《渌水》，再弹《楚妃》，一场夜宴由此有了可以倾听的次序。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-159-city' AS id, 'bg-159-city' AS subject_id, 'context' AS property_key, '月色下，城头的乌鸦有些飞起。霜气罩着树，冷风直入衣里，宴席的光亮外面原来是这样的寒夜。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-159-world' AS id, 'bg-159-world' AS subject_id, 'context' AS property_key, '琴音一动，万物仿佛都安静下来。再看四座，无人说话，星光已稀；诗用听众的沉默和夜色的推移写出演奏的力量。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-159-person' AS id, 'bg-159-person' AS subject_id, 'context' AS property_key, '说话人提起自己奉使清淮，路有千余里；话锋一转，想从此走向云山。夜宴将尽，琴声唤出了他对另一种生活的向往。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-159-scene' AS subject_id, 'context' AS property_key, 'claim-bg-159-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-159-city' AS subject_id, 'context' AS property_key, 'claim-bg-159-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-159-world' AS subject_id, 'context' AS property_key, 'claim-bg-159-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-159-person' AS subject_id, 'context' AS property_key, 'claim-bg-159-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-159-scene' AS id, 'work-t300-159' AS work_id, 'SCENE' AS layer, '主人备酒，请来自广陵的客人操琴。炉边烛光渐亮，琴手先弹《渌水》，再弹《楚妃》，一场夜宴由此有了可以倾听的次序。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-159-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-159-city' AS id, 'work-t300-159' AS work_id, 'CITY' AS layer, '月色下，城头的乌鸦有些飞起。霜气罩着树，冷风直入衣里，宴席的光亮外面原来是这样的寒夜。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-159-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-159-world' AS id, 'work-t300-159' AS work_id, 'WORLD' AS layer, '琴音一动，万物仿佛都安静下来。再看四座，无人说话，星光已稀；诗用听众的沉默和夜色的推移写出演奏的力量。' AS body_text, 'SENIOR' AS audience, 'claim-bg-159-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-159-person' AS id, 'work-t300-159' AS work_id, 'PERSON' AS layer, '说话人提起自己奉使清淮，路有千余里；话锋一转，想从此走向云山。夜宴将尽，琴声唤出了他对另一种生活的向往。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-159-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-159-scene' AS claim_id, 'source-ws-t300-159' AS source_id, '维基文库《琴歌 (李頎)》诗页，正文第1、2、5、6句' AS locator, '主人有酒歡今夕，……請奏鳴琴廣陵客。……銅鑪華燭燭增輝，……初彈淥水後楚妃。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-159-city' AS claim_id, 'source-ws-t300-159' AS source_id, '维基文库《琴歌 (李頎)》诗页，正文第3、4句' AS locator, '月照城頭烏半飛，……霜淒萬樹風入衣。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-159-world' AS claim_id, 'source-ws-t300-159' AS source_id, '维基文库《琴歌 (李頎)》诗页，正文第7、8句' AS locator, '一聲已動物皆靜，……四座無言星欲稀。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-159-person' AS claim_id, 'source-ws-t300-159' AS source_id, '维基文库《琴歌 (李頎)》诗页，正文第9、10句' AS locator, '清淮奉使千餘里，……敢告雲山從此始。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-159-scene' AS background_id, 'text-work-t300-159-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-159-scene' AS background_id, 'text-work-t300-159-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-159-scene' AS background_id, 'text-work-t300-159-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-159-scene' AS background_id, 'text-work-t300-159-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-159-city' AS background_id, 'text-work-t300-159-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-159-city' AS background_id, 'text-work-t300-159-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-159-world' AS background_id, 'text-work-t300-159-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-159-world' AS background_id, 'text-work-t300-159-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-159-person' AS background_id, 'text-work-t300-159-ws' AS version_id, 9 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-159-person' AS background_id, 'text-work-t300-159-ws' AS version_id, 10 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 160 送陳章甫
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-160-scene' AS id, 'BACKGROUND' AS entity_type, '160-scene' AS slug, '四月出门' AS title, '南风吹黄大麦，枣花还在，桐树的阴凉已经长起来了。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-160-city' AS id, 'BACKGROUND' AS entity_type, '160-city' AS slug, '津口停船' AS title, '河浪翻得连天发黑，渡船停在津口。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-160-world' AS id, 'BACKGROUND' AS entity_type, '160-world' AS slug, '读书人的去处' AS title, '「万卷」写陈章甫胸中学问之多，「不肯低头」又点出他的脾气。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-160-person' AS id, 'BACKGROUND' AS entity_type, '160-person' AS slug, '朋友记得他的模样' AS title, '虬须、虎眉、宽额，是朋友眼中坦荡的陈侯。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-160-scene' AS id, 'bg-160-scene' AS subject_id, 'context' AS property_key, '南风吹黄大麦，枣花还在，桐树的阴凉已经长起来了。朝别的青山到暮时还望得见，马一出门就嘶鸣，像比人更早说出了乡思。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-160-city' AS id, 'bg-160-city' AS subject_id, 'context' AS property_key, '河浪翻得连天发黑，渡船停在津口。想回郑地的人到不了家，洛阳行子也只好叹息；原本要向前走的送行，到渡口忽然停住。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-160-world' AS id, 'bg-160-world' AS subject_id, 'context' AS property_key, '「万卷」写陈章甫胸中学问之多，「不肯低头」又点出他的脾气。收尾听说他故乡相识很多，却还是忍不住问，昨日罢官，如今过得怎样？' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-160-person' AS id, 'bg-160-person' AS subject_id, 'context' AS property_key, '虬须、虎眉、宽额，是朋友眼中坦荡的陈侯。他曾在东门买酒请大家，把万事看得像鸿毛；也会醉卧到日暮，独自望着高处的一片云。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-160-scene' AS subject_id, 'context' AS property_key, 'claim-bg-160-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-160-city' AS subject_id, 'context' AS property_key, 'claim-bg-160-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-160-world' AS subject_id, 'context' AS property_key, 'claim-bg-160-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-160-person' AS subject_id, 'context' AS property_key, 'claim-bg-160-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-160-scene' AS id, 'work-t300-160' AS work_id, 'SCENE' AS layer, '南风吹黄大麦，枣花还在，桐树的阴凉已经长起来了。朝别的青山到暮时还望得见，马一出门就嘶鸣，像比人更早说出了乡思。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-160-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-160-city' AS id, 'work-t300-160' AS work_id, 'CITY' AS layer, '河浪翻得连天发黑，渡船停在津口。想回郑地的人到不了家，洛阳行子也只好叹息；原本要向前走的送行，到渡口忽然停住。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-160-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-160-world' AS id, 'work-t300-160' AS work_id, 'WORLD' AS layer, '「万卷」写陈章甫胸中学问之多，「不肯低头」又点出他的脾气。收尾听说他故乡相识很多，却还是忍不住问，昨日罢官，如今过得怎样？' AS body_text, 'SENIOR' AS audience, 'claim-bg-160-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-160-person' AS id, 'work-t300-160' AS work_id, 'PERSON' AS layer, '虬须、虎眉、宽额，是朋友眼中坦荡的陈侯。他曾在东门买酒请大家，把万事看得像鸿毛；也会醉卧到日暮，独自望着高处的一片云。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-160-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-160-scene' AS claim_id, 'source-ws-t300-160' AS source_id, '维基文库《送陳章甫》诗页，正文第1、2、3、4句' AS locator, '四月南風大麥黃，……棗花未落桐陰長。……青山朝別暮還見，……嘶馬出門思舊鄉。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-160-city' AS claim_id, 'source-ws-t300-160' AS source_id, '维基文库《送陳章甫》诗页，正文第13、14、15、16句' AS locator, '長河浪頭連天黑，……津{{另|口|吏}}停舟渡不得。……鄭國遊人未及家，……洛陽行子空歎息。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-160-world' AS claim_id, 'source-ws-t300-160' AS source_id, '维基文库《送陳章甫》诗页，正文第7、8、17、18句' AS locator, '腹中貯書一萬卷，……不肯低頭在草莽。……聞道故林相識多，……罷官昨日今如何。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-160-person' AS claim_id, 'source-ws-t300-160' AS source_id, '维基文库《送陳章甫》诗页，正文第5、6、9、10、11、12句' AS locator, '陳侯立身何坦蕩，……虬鬚虎眉仍大顙。……東門酤酒飲我曹，……心輕萬事{{另|皆|如}}鴻毛。……醉臥不知白日暮，……有時空望孤雲高。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-160-scene' AS background_id, 'text-work-t300-160-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-scene' AS background_id, 'text-work-t300-160-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-scene' AS background_id, 'text-work-t300-160-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-scene' AS background_id, 'text-work-t300-160-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-city' AS background_id, 'text-work-t300-160-ws' AS version_id, 13 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-city' AS background_id, 'text-work-t300-160-ws' AS version_id, 14 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-city' AS background_id, 'text-work-t300-160-ws' AS version_id, 15 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-city' AS background_id, 'text-work-t300-160-ws' AS version_id, 16 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-world' AS background_id, 'text-work-t300-160-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-world' AS background_id, 'text-work-t300-160-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-world' AS background_id, 'text-work-t300-160-ws' AS version_id, 17 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-world' AS background_id, 'text-work-t300-160-ws' AS version_id, 18 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-person' AS background_id, 'text-work-t300-160-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-person' AS background_id, 'text-work-t300-160-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-person' AS background_id, 'text-work-t300-160-ws' AS version_id, 9 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-person' AS background_id, 'text-work-t300-160-ws' AS version_id, 10 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-person' AS background_id, 'text-work-t300-160-ws' AS version_id, 11 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-160-person' AS background_id, 'text-work-t300-160-ws' AS version_id, 12 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 161 聽安萬善吹觱篥歌
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-161-scene' AS id, 'BACKGROUND' AS entity_type, '161-scene' AS slug, '竹管里的百种声音' AS title, '先像寒风穿过老树，再像幼凤挤在一起啾鸣。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-161-city' AS id, 'BACKGROUND' AS entity_type, '161-city' AS slug, '一支乐器走过的地方' AS title, '诗从南山的一截竹子写起，回溯觱篥之乐来自龟兹，又说它传入汉地后曲调愈奇。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-161-world' AS id, 'BACKGROUND' AS entity_type, '161-world' AS slug, '变一个调就换了天地' AS title, '吹到《渔阳掺》，眼前仿佛黄云蔽日。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-161-person' AS id, 'BACKGROUND' AS entity_type, '161-person' AS slug, '谁听懂了安万善' AS title, '邻人叹息，远客听得思乡流泪，诗人却觉得能听出声响的人多，真能赏识乐人的人少。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-161-scene' AS id, 'bg-161-scene' AS subject_id, 'context' AS property_key, '先像寒风穿过老树，再像幼凤挤在一起啾鸣。接着龙吟虎啸一齐迸发，连秋日里百泉的声响都汇进来；同一支管子，音色一直在变。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-161-city' AS id, 'bg-161-city' AS subject_id, 'context' AS property_key, '诗从南山的一截竹子写起，回溯觱篥之乐来自龟兹，又说它传入汉地后曲调愈奇。此刻，来自凉州的乐人就在面前吹奏。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-161-world' AS id, 'bg-161-world' AS subject_id, 'context' AS property_key, '吹到《渔阳掺》，眼前仿佛黄云蔽日。曲调一转，又像春日杨柳、上林繁花迎面而来；听众坐着没动，眼前的季节已换过一遍。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-161-person' AS id, 'bg-161-person' AS subject_id, 'context' AS property_key, '邻人叹息，远客听得思乡流泪，诗人却觉得能听出声响的人多，真能赏识乐人的人少。岁夜堂上灯烛通明，他愿用一杯酒陪着一支曲子听下去。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-161-scene' AS subject_id, 'context' AS property_key, 'claim-bg-161-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-161-city' AS subject_id, 'context' AS property_key, 'claim-bg-161-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-161-world' AS subject_id, 'context' AS property_key, 'claim-bg-161-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-161-person' AS subject_id, 'context' AS property_key, 'claim-bg-161-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-161-scene' AS id, 'work-t300-161' AS work_id, 'SCENE' AS layer, '先像寒风穿过老树，再像幼凤挤在一起啾鸣。接着龙吟虎啸一齐迸发，连秋日里百泉的声响都汇进来；同一支管子，音色一直在变。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-161-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-161-city' AS id, 'work-t300-161' AS work_id, 'CITY' AS layer, '诗从南山的一截竹子写起，回溯觱篥之乐来自龟兹，又说它传入汉地后曲调愈奇。此刻，来自凉州的乐人就在面前吹奏。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-161-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-161-world' AS id, 'work-t300-161' AS work_id, 'WORLD' AS layer, '吹到《渔阳掺》，眼前仿佛黄云蔽日。曲调一转，又像春日杨柳、上林繁花迎面而来；听众坐着没动，眼前的季节已换过一遍。' AS body_text, 'SENIOR' AS audience, 'claim-bg-161-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-161-person' AS id, 'work-t300-161' AS work_id, 'PERSON' AS layer, '邻人叹息，远客听得思乡流泪，诗人却觉得能听出声响的人多，真能赏识乐人的人少。岁夜堂上灯烛通明，他愿用一杯酒陪着一支曲子听下去。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-161-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-161-scene' AS claim_id, 'source-ws-t300-161' AS source_id, '维基文库《聽安萬善吹觱篥歌》诗页，正文第9、10、11、12句' AS locator, '枯桑老柏寒颼飀，……九雛鳴鳳亂啾啾。……龍吟虎嘯一時發，……萬籟百泉相與秋。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-161-city' AS claim_id, 'source-ws-t300-161' AS source_id, '维基文库《聽安萬善吹觱篥歌》诗页，正文第1、2、3、4句' AS locator, '南山截竹爲觱篥，……此樂本自龜茲出。……流傳漢地曲轉奇，……涼州胡人爲我吹。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-161-world' AS claim_id, 'source-ws-t300-161' AS source_id, '维基文库《聽安萬善吹觱篥歌》诗页，正文第13、14、15、16句' AS locator, '忽然更作漁陽摻，……黃雲蕭條白日暗。……變調如聞楊柳春，……上林繁花照眼新。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-161-person' AS claim_id, 'source-ws-t300-161' AS source_id, '维基文库《聽安萬善吹觱篥歌》诗页，正文第5、6、7、8、17、18句' AS locator, '傍鄰聞者多歎息，……遠客思鄉皆淚垂。……世人解聽不解賞，……長飆風中自來往。……歲夜高堂列明燭，……美酒一杯聲一曲。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-161-scene' AS background_id, 'text-work-t300-161-ws' AS version_id, 9 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-scene' AS background_id, 'text-work-t300-161-ws' AS version_id, 10 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-scene' AS background_id, 'text-work-t300-161-ws' AS version_id, 11 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-scene' AS background_id, 'text-work-t300-161-ws' AS version_id, 12 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-city' AS background_id, 'text-work-t300-161-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-city' AS background_id, 'text-work-t300-161-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-city' AS background_id, 'text-work-t300-161-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-city' AS background_id, 'text-work-t300-161-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-world' AS background_id, 'text-work-t300-161-ws' AS version_id, 13 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-world' AS background_id, 'text-work-t300-161-ws' AS version_id, 14 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-world' AS background_id, 'text-work-t300-161-ws' AS version_id, 15 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-world' AS background_id, 'text-work-t300-161-ws' AS version_id, 16 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-person' AS background_id, 'text-work-t300-161-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-person' AS background_id, 'text-work-t300-161-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-person' AS background_id, 'text-work-t300-161-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-person' AS background_id, 'text-work-t300-161-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-person' AS background_id, 'text-work-t300-161-ws' AS version_id, 17 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-161-person' AS background_id, 'text-work-t300-161-ws' AS version_id, 18 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 162 古意
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-162-scene' AS id, 'BACKGROUND' AS entity_type, '162-scene' AS slug, '马蹄下争胜的少年' AS title, '男儿从少年时就在幽燕，后来走上长征之路。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-162-city' AS id, 'BACKGROUND' AS entity_type, '162-city' AS slug, '雪中的归路' AS title, '陇地黄云低压，白雪飞扬。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-162-world' AS id, 'BACKGROUND' AS entity_type, '162-world' AS slug, '军中传开一段曲子' AS title, '诗忽然写一位十五岁的辽东女子，熟习琵琶歌舞。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-162-person' AS id, 'BACKGROUND' AS entity_type, '162-person' AS slug, '刚硬的人也会落泪' AS title, '先前他临敌无人敢上前，连竖起的胡须都像刺猬的硬毛。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-162-scene' AS id, 'bg-162-scene' AS subject_id, 'context' AS property_key, '男儿从少年时就在幽燕，后来走上长征之路。马蹄下也敢和人争胜，「轻七尺」说的是他把自己的这副身躯看得很轻。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-162-city' AS id, 'bg-162-city' AS subject_id, 'context' AS property_key, '陇地黄云低压，白雪飞扬。明明已有一个可以说出口的「归」字，却得等报恩之后才肯回去，景色越冷，誓言越见分量。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-162-world' AS id, 'bg-162-world' AS subject_id, 'context' AS property_key, '诗忽然写一位十五岁的辽东女子，熟习琵琶歌舞。她奏出羌笛般的出塞曲，一支军队竟泪如雨下，柔软的一面在人群中传开了。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-162-person' AS id, 'bg-162-person' AS subject_id, 'context' AS property_key, '先前他临敌无人敢上前，连竖起的胡须都像刺猬的硬毛。末句却是「我三军」一同流泪，这个「我」把刚才远望的勇士拉回了同袍之中。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-162-scene' AS subject_id, 'context' AS property_key, 'claim-bg-162-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-162-city' AS subject_id, 'context' AS property_key, 'claim-bg-162-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-162-world' AS subject_id, 'context' AS property_key, 'claim-bg-162-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-162-person' AS subject_id, 'context' AS property_key, 'claim-bg-162-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-162-scene' AS id, 'work-t300-162' AS work_id, 'SCENE' AS layer, '男儿从少年时就在幽燕，后来走上长征之路。马蹄下也敢和人争胜，「轻七尺」说的是他把自己的这副身躯看得很轻。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-162-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-162-city' AS id, 'work-t300-162' AS work_id, 'CITY' AS layer, '陇地黄云低压，白雪飞扬。明明已有一个可以说出口的「归」字，却得等报恩之后才肯回去，景色越冷，誓言越见分量。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-162-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-162-world' AS id, 'work-t300-162' AS work_id, 'WORLD' AS layer, '诗忽然写一位十五岁的辽东女子，熟习琵琶歌舞。她奏出羌笛般的出塞曲，一支军队竟泪如雨下，柔软的一面在人群中传开了。' AS body_text, 'SENIOR' AS audience, 'claim-bg-162-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-162-person' AS id, 'work-t300-162' AS work_id, 'PERSON' AS layer, '先前他临敌无人敢上前，连竖起的胡须都像刺猬的硬毛。末句却是「我三军」一同流泪，这个「我」把刚才远望的勇士拉回了同袍之中。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-162-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-162-scene' AS claim_id, 'source-ws-t300-162' AS source_id, '维基文库《古意 (李頎)》诗页，正文第1、2、3、4句' AS locator, '男兒事長征，……{{另|少|生}}{{另|小|作}}幽燕客。……賭勝馬蹄下，……由來輕七尺。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-162-city' AS claim_id, 'source-ws-t300-162' AS source_id, '维基文库《古意 (李頎)》诗页，正文第7、8句' AS locator, '黃雲隴底白雪飛，……未得報恩不{{另|能|得}}歸。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-162-world' AS claim_id, 'source-ws-t300-162' AS source_id, '维基文库《古意 (李頎)》诗页，正文第9、10、11、12句' AS locator, '遼東小婦年十五，……慣彈琵琶解歌舞。……{{另|今|合}}爲羗笛出塞聲，……使我三軍淚如雨。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-162-person' AS claim_id, 'source-ws-t300-162' AS source_id, '维基文库《古意 (李頎)》诗页，正文第5、6、12句' AS locator, '殺人莫敢前，……鬚如蝟毛磔。……使我三軍淚如雨。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-162-scene' AS background_id, 'text-work-t300-162-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-162-scene' AS background_id, 'text-work-t300-162-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-162-scene' AS background_id, 'text-work-t300-162-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-162-scene' AS background_id, 'text-work-t300-162-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-162-city' AS background_id, 'text-work-t300-162-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-162-city' AS background_id, 'text-work-t300-162-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-162-world' AS background_id, 'text-work-t300-162-ws' AS version_id, 9 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-162-world' AS background_id, 'text-work-t300-162-ws' AS version_id, 10 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-162-world' AS background_id, 'text-work-t300-162-ws' AS version_id, 11 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-162-world' AS background_id, 'text-work-t300-162-ws' AS version_id, 12 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-162-person' AS background_id, 'text-work-t300-162-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-162-person' AS background_id, 'text-work-t300-162-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-162-person' AS background_id, 'text-work-t300-162-ws' AS version_id, 12 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 164 送魏萬之京
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-164-scene' AS id, 'BACKGROUND' AS entity_type, '164-scene' AS slug, '晨歌里还有昨夜的霜' AS title, '今早听见游子唱离歌，诗随即回望昨夜，微霜才过河。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-164-city' AS id, 'BACKGROUND' AS entity_type, '164-city' AS slug, '还没到京，先听见砧声' AS title, '沿途关城的树色催来寒意，想象中的御苑到了傍晚，捣衣声愈发密了。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-164-world' AS id, 'BACKGROUND' AS entity_type, '164-world' AS slug, '京城里的另一种诱惑' AS title, '长安也是行乐的地方。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-164-person' AS id, 'BACKGROUND' AS entity_type, '164-person' AS slug, '替行路人先愁一步' AS title, '雁鸣本就难在愁中听，更何况云山一道接一道，都要由客中人亲自经过。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-164-scene' AS id, 'bg-164-scene' AS subject_id, 'context' AS property_key, '今早听见游子唱离歌，诗随即回望昨夜，微霜才过河。清晨的告别声里，还带着秋夜初寒的感觉。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-164-city' AS id, 'bg-164-city' AS subject_id, 'context' AS property_key, '沿途关城的树色催来寒意，想象中的御苑到了傍晚，捣衣声愈发密了。写京城，诗先挑出的竟是准备寒衣的声音。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-164-world' AS id, 'bg-164-world' AS subject_id, 'context' AS property_key, '长安也是行乐的地方。送行人担心友人一味流连，回头才发现岁月已经过去，把祝愿说成了一句郑重的提醒。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-164-person' AS id, 'bg-164-person' AS subject_id, 'context' AS property_key, '雁鸣本就难在愁中听，更何况云山一道接一道，都要由客中人亲自经过。「况是」又加了一层，是送者替魏万设想的孤单。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-164-scene' AS subject_id, 'context' AS property_key, 'claim-bg-164-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-164-city' AS subject_id, 'context' AS property_key, 'claim-bg-164-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-164-world' AS subject_id, 'context' AS property_key, 'claim-bg-164-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-164-person' AS subject_id, 'context' AS property_key, 'claim-bg-164-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-164-scene' AS id, 'work-t300-164' AS work_id, 'SCENE' AS layer, '今早听见游子唱离歌，诗随即回望昨夜，微霜才过河。清晨的告别声里，还带着秋夜初寒的感觉。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-164-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-164-city' AS id, 'work-t300-164' AS work_id, 'CITY' AS layer, '沿途关城的树色催来寒意，想象中的御苑到了傍晚，捣衣声愈发密了。写京城，诗先挑出的竟是准备寒衣的声音。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-164-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-164-world' AS id, 'work-t300-164' AS work_id, 'WORLD' AS layer, '长安也是行乐的地方。送行人担心友人一味流连，回头才发现岁月已经过去，把祝愿说成了一句郑重的提醒。' AS body_text, 'SENIOR' AS audience, 'claim-bg-164-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-164-person' AS id, 'work-t300-164' AS work_id, 'PERSON' AS layer, '雁鸣本就难在愁中听，更何况云山一道接一道，都要由客中人亲自经过。「况是」又加了一层，是送者替魏万设想的孤单。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-164-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-164-scene' AS claim_id, 'source-ws-t300-164' AS source_id, '维基文库《送魏萬之京》诗页，正文第1、2句' AS locator, '朝聞遊子唱{{另|離|驪}}歌，……昨夜微霜初渡河。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-164-city' AS claim_id, 'source-ws-t300-164' AS source_id, '维基文库《送魏萬之京》诗页，正文第5、6句' AS locator, '關城{{另|樹|曙}}色催寒近，……御苑砧聲向晚多。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-164-world' AS claim_id, 'source-ws-t300-164' AS source_id, '维基文库《送魏萬之京》诗页，正文第7、8句' AS locator, '莫見長安行樂處，……空令歲月易蹉跎。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-164-person' AS claim_id, 'source-ws-t300-164' AS source_id, '维基文库《送魏萬之京》诗页，正文第3、4句' AS locator, '鴻鴈不堪愁裏聽，……雲山況是客中過。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-164-scene' AS background_id, 'text-work-t300-164-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-164-scene' AS background_id, 'text-work-t300-164-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-164-city' AS background_id, 'text-work-t300-164-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-164-city' AS background_id, 'text-work-t300-164-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-164-world' AS background_id, 'text-work-t300-164-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-164-world' AS background_id, 'text-work-t300-164-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-164-person' AS background_id, 'text-work-t300-164-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-164-person' AS background_id, 'text-work-t300-164-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 165 春泛若耶溪
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-165-scene' AS id, 'BACKGROUND' AS entity_type, '165-scene' AS slug, '船从花间入溪' AS title, '晚风推着船走，两岸的花一路伸向溪口。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-165-city' AS id, 'BACKGROUND' AS entity_type, '165-city' AS slug, '舟行，山月也像在动' AS title, '入夜转过西边的山谷，隔山还能望见南斗。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-165-world' AS id, 'BACKGROUND' AS entity_type, '165-world' AS slug, '持竿人的日子' AS title, '眼前的生计世事一时茫茫，诗人却能说出一个很具体的愿望，做水边持竿的老人。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-165-person' AS id, 'BACKGROUND' AS entity_type, '165-person' AS slug, '出发时没有定好的终点' AS title, '心里那股寻幽的兴致一直没断，今天便随遇而行。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-165-scene' AS id, 'bg-165-scene' AS subject_id, 'context' AS property_key, '晚风推着船走，两岸的花一路伸向溪口。「入」字让花路有了方向，人像被水和花一起领进了山中。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-165-city' AS id, 'bg-165-city' AS subject_id, 'context' AS property_key, '入夜转过西边的山谷，隔山还能望见南斗。潭上水气浮动，林边低月看起来向后退；船在前行，诗里动起来的却是烟和月。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-165-world' AS id, 'bg-165-world' AS subject_id, 'context' AS property_key, '眼前的生计世事一时茫茫，诗人却能说出一个很具体的愿望，做水边持竿的老人。溪上的一趟春游，让他试想起往后的日子。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-165-person' AS id, 'bg-165-person' AS subject_id, 'context' AS property_key, '心里那股寻幽的兴致一直没断，今天便随遇而行。「随所偶」是出门时的心情，也解释了为何一路上的风景都能让他停神。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-165-scene' AS subject_id, 'context' AS property_key, 'claim-bg-165-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-165-city' AS subject_id, 'context' AS property_key, 'claim-bg-165-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-165-world' AS subject_id, 'context' AS property_key, 'claim-bg-165-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-165-person' AS subject_id, 'context' AS property_key, 'claim-bg-165-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-165-scene' AS id, 'work-t300-165' AS work_id, 'SCENE' AS layer, '晚风推着船走，两岸的花一路伸向溪口。「入」字让花路有了方向，人像被水和花一起领进了山中。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-165-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-165-city' AS id, 'work-t300-165' AS work_id, 'CITY' AS layer, '入夜转过西边的山谷，隔山还能望见南斗。潭上水气浮动，林边低月看起来向后退；船在前行，诗里动起来的却是烟和月。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-165-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-165-world' AS id, 'work-t300-165' AS work_id, 'WORLD' AS layer, '眼前的生计世事一时茫茫，诗人却能说出一个很具体的愿望，做水边持竿的老人。溪上的一趟春游，让他试想起往后的日子。' AS body_text, 'SENIOR' AS audience, 'claim-bg-165-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-165-person' AS id, 'work-t300-165' AS work_id, 'PERSON' AS layer, '心里那股寻幽的兴致一直没断，今天便随遇而行。「随所偶」是出门时的心情，也解释了为何一路上的风景都能让他停神。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-165-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-165-scene' AS claim_id, 'source-ws-t300-165' AS source_id, '维基文库《春泛若耶溪》诗页，正文第3、4句' AS locator, '{{另|晚|好}}風吹行舟，……花路入溪口。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-165-city' AS claim_id, 'source-ws-t300-165' AS source_id, '维基文库《春泛若耶溪》诗页，正文第5、6、7、8句' AS locator, '際夜轉西壑，……隔山望南斗。……潭煙飛溶溶，……林月低向後。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-165-world' AS claim_id, 'source-ws-t300-165' AS source_id, '维基文库《春泛若耶溪》诗页，正文第9、10句' AS locator, '生事且彌漫，……願爲持竿叟。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-165-person' AS claim_id, 'source-ws-t300-165' AS source_id, '维基文库《春泛若耶溪》诗页，正文第1、2句' AS locator, '幽意無斷絕，……此去隨所偶。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-165-scene' AS background_id, 'text-work-t300-165-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-165-scene' AS background_id, 'text-work-t300-165-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-165-city' AS background_id, 'text-work-t300-165-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-165-city' AS background_id, 'text-work-t300-165-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-165-city' AS background_id, 'text-work-t300-165-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-165-city' AS background_id, 'text-work-t300-165-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-165-world' AS background_id, 'text-work-t300-165-ws' AS version_id, 9 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-165-world' AS background_id, 'text-work-t300-165-ws' AS version_id, 10 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-165-person' AS background_id, 'text-work-t300-165-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-165-person' AS background_id, 'text-work-t300-165-ws' AS version_id, 2 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 170 春宮曲
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-170-scene' AS id, 'BACKGROUND' AS entity_type, '170-scene' AS slug, '春从井边来' AS title, '昨夜一阵风，把露天井边的桃花吹开了。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-170-city' AS id, 'BACKGROUND' AS entity_type, '170-city' AS slug, '前殿上方的满月' AS title, '视线从井边升到未央前殿，高处是一轮明月。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-170-world' AS id, 'BACKGROUND' AS entity_type, '170-world' AS slug, '一个「新」字' AS title, '来自平阳的歌舞人刚得到宠爱。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-170-person' AS id, 'BACKGROUND' AS entity_type, '170-person' AS slug, '春寒里送来锦袍' AS title, '帘外还有寒意，一件锦袍送到受宠人手中。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-170-scene' AS id, 'bg-170-scene' AS subject_id, 'context' AS property_key, '昨夜一阵风，把露天井边的桃花吹开了。宫中人的故事还没登场，春天已在一个不起眼的角落有了动静。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-170-city' AS id, 'bg-170-city' AS subject_id, 'context' AS property_key, '视线从井边升到未央前殿，高处是一轮明月。只用这个殿名，桃花旁的夜景就有了宫廷的尺度。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-170-world' AS id, 'bg-170-world' AS subject_id, 'context' AS property_key, '来自平阳的歌舞人刚得到宠爱。诗只给这一刻的「新」，宫里人的处境，可能因一次歌舞就有了变化。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-170-person' AS id, 'bg-170-person' AS subject_id, 'context' AS property_key, '帘外还有寒意，一件锦袍送到受宠人手中。前一句看不见的恩宠，到这里成了能披在肩上的温暖。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-170-scene' AS subject_id, 'context' AS property_key, 'claim-bg-170-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-170-city' AS subject_id, 'context' AS property_key, 'claim-bg-170-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-170-world' AS subject_id, 'context' AS property_key, 'claim-bg-170-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-170-person' AS subject_id, 'context' AS property_key, 'claim-bg-170-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-170-scene' AS id, 'work-t300-170' AS work_id, 'SCENE' AS layer, '昨夜一阵风，把露天井边的桃花吹开了。宫中人的故事还没登场，春天已在一个不起眼的角落有了动静。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-170-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-170-city' AS id, 'work-t300-170' AS work_id, 'CITY' AS layer, '视线从井边升到未央前殿，高处是一轮明月。只用这个殿名，桃花旁的夜景就有了宫廷的尺度。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-170-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-170-world' AS id, 'work-t300-170' AS work_id, 'WORLD' AS layer, '来自平阳的歌舞人刚得到宠爱。诗只给这一刻的「新」，宫里人的处境，可能因一次歌舞就有了变化。' AS body_text, 'SENIOR' AS audience, 'claim-bg-170-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-170-person' AS id, 'work-t300-170' AS work_id, 'PERSON' AS layer, '帘外还有寒意，一件锦袍送到受宠人手中。前一句看不见的恩宠，到这里成了能披在肩上的温暖。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-170-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-170-scene' AS claim_id, 'source-ws-t300-170' AS source_id, '维基文库《春宮曲》诗页，正文第1句' AS locator, '昨夜風開露井桃，' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-170-city' AS claim_id, 'source-ws-t300-170' AS source_id, '维基文库《春宮曲》诗页，正文第2句' AS locator, '未央前殿月輪高。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-170-world' AS claim_id, 'source-ws-t300-170' AS source_id, '维基文库《春宮曲》诗页，正文第3句' AS locator, '平陽歌舞{{另|新承|承新}}寵，' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-170-person' AS claim_id, 'source-ws-t300-170' AS source_id, '维基文库《春宮曲》诗页，正文第4句' AS locator, '簾外春寒賜錦袍。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-170-scene' AS background_id, 'text-work-t300-170-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-170-city' AS background_id, 'text-work-t300-170-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-170-world' AS background_id, 'text-work-t300-170-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-170-person' AS background_id, 'text-work-t300-170-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 171 閨怨
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-171-scene' AS id, 'BACKGROUND' AS entity_type, '171-scene' AS slug, '梳妆登楼' AS title, '春日里，她仔细梳妆，登上翠楼。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-171-city' AS id, 'BACKGROUND' AS entity_type, '171-city' AS slug, '路口的一片柳色' AS title, '楼上望出去，目光落在路边的杨柳。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-171-world' AS id, 'BACKGROUND' AS entity_type, '171-world' AS slug, '封侯要付出的代价' AS title, '丈夫外出求取封侯，是两人曾经接受的选择。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-171-person' AS id, 'BACKGROUND' AS entity_type, '171-person' AS slug, '她后悔的是那次相劝' AS title, '见柳以后，她想起自己也曾劝丈夫出去求功名。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-171-scene' AS id, 'bg-171-scene' AS subject_id, 'context' AS property_key, '春日里，她仔细梳妆，登上翠楼。开头特地交代她原本不曾发愁，接下来的变化才显得突然。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-171-city' AS id, 'bg-171-city' AS subject_id, 'context' AS property_key, '楼上望出去，目光落在路边的杨柳。「忽见」只用一瞬间，就把人从眼下的春光带回了分别的时候。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-171-world' AS id, 'bg-171-world' AS subject_id, 'context' AS property_key, '丈夫外出求取封侯，是两人曾经接受的选择。春天来时他仍在远处，功名这件大事才显出落在家中人身上的代价。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-171-person' AS id, 'bg-171-person' AS subject_id, 'context' AS property_key, '见柳以后，她想起自己也曾劝丈夫出去求功名。末句特意留下一个「教」字，怨意转回她自己当初说过的话。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-171-scene' AS subject_id, 'context' AS property_key, 'claim-bg-171-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-171-city' AS subject_id, 'context' AS property_key, 'claim-bg-171-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-171-world' AS subject_id, 'context' AS property_key, 'claim-bg-171-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-171-person' AS subject_id, 'context' AS property_key, 'claim-bg-171-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-171-scene' AS id, 'work-t300-171' AS work_id, 'SCENE' AS layer, '春日里，她仔细梳妆，登上翠楼。开头特地交代她原本不曾发愁，接下来的变化才显得突然。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-171-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-171-city' AS id, 'work-t300-171' AS work_id, 'CITY' AS layer, '楼上望出去，目光落在路边的杨柳。「忽见」只用一瞬间，就把人从眼下的春光带回了分别的时候。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-171-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-171-world' AS id, 'work-t300-171' AS work_id, 'WORLD' AS layer, '丈夫外出求取封侯，是两人曾经接受的选择。春天来时他仍在远处，功名这件大事才显出落在家中人身上的代价。' AS body_text, 'SENIOR' AS audience, 'claim-bg-171-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-171-person' AS id, 'work-t300-171' AS work_id, 'PERSON' AS layer, '见柳以后，她想起自己也曾劝丈夫出去求功名。末句特意留下一个「教」字，怨意转回她自己当初说过的话。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-171-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-171-scene' AS claim_id, 'source-ws-t300-171' AS source_id, '维基文库《閨怨 (王昌齡)》诗页，正文第1、2句' AS locator, '閨中少婦不曾愁，……春日凝妝上翠樓。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-171-city' AS claim_id, 'source-ws-t300-171' AS source_id, '维基文库《閨怨 (王昌齡)》诗页，正文第3句' AS locator, '忽見陌頭楊柳色，' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-171-world' AS claim_id, 'source-ws-t300-171' AS source_id, '维基文库《閨怨 (王昌齡)》诗页，正文第4句' AS locator, '悔教夫{{另|婿|壻}}覓封侯。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-171-person' AS claim_id, 'source-ws-t300-171' AS source_id, '维基文库《閨怨 (王昌齡)》诗页，正文第3、4句' AS locator, '忽見陌頭楊柳色，……悔教夫{{另|婿|壻}}覓封侯。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-171-scene' AS background_id, 'text-work-t300-171-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-171-scene' AS background_id, 'text-work-t300-171-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-171-city' AS background_id, 'text-work-t300-171-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-171-world' AS background_id, 'text-work-t300-171-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-171-person' AS background_id, 'text-work-t300-171-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-171-person' AS background_id, 'text-work-t300-171-ws' AS version_id, 4 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 173 宿王昌齡隱居
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-173-scene' AS id, 'BACKGROUND' AS entity_type, '173-scene' AS slug, '溪深，云孤' AS title, '清澈的溪水仍深得难以测量，抬头只见一片孤云。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-173-city' AS id, 'BACKGROUND' AS entity_type, '173-city' AS slug, '花影过夜，苔纹渐生' AS title, '茅亭好像留住了花影过夜，药草院中青苔慢慢长出纹路。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-173-world' AS id, 'BACKGROUND' AS entity_type, '173-world' AS slug, '西山有什么可去' AS title, '一句「谢时去」想象辞别当世的生活，到西山同鸾鹤为伴。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-173-person' AS id, 'BACKGROUND' AS entity_type, '173-person' AS slug, '留给朋友的月光' AS title, '松枝间露出一点月色，诗人觉得清光依然是为「君」而照。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-173-scene' AS id, 'bg-173-scene' AS subject_id, 'context' AS property_key, '清澈的溪水仍深得难以测量，抬头只见一片孤云。写隐居处的开头，把人的目光先引向谷底，再引向高空。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-173-city' AS id, 'bg-173-city' AS subject_id, 'context' AS property_key, '茅亭好像留住了花影过夜，药草院中青苔慢慢长出纹路。没人招呼客人，客人却从这些细处读出住所的日常。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-173-world' AS id, 'bg-173-world' AS subject_id, 'context' AS property_key, '一句「谢时去」想象辞别当世的生活，到西山同鸾鹤为伴。那些鸟给访客的愿望画出一幅远离人群的图景。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-173-person' AS id, 'bg-173-person' AS subject_id, 'context' AS property_key, '松枝间露出一点月色，诗人觉得清光依然是为「君」而照。结尾说「余亦」，自己也想走上这条路，才见得这夜投宿还是一次隔空相知。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-173-scene' AS subject_id, 'context' AS property_key, 'claim-bg-173-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-173-city' AS subject_id, 'context' AS property_key, 'claim-bg-173-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-173-world' AS subject_id, 'context' AS property_key, 'claim-bg-173-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-173-person' AS subject_id, 'context' AS property_key, 'claim-bg-173-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-173-scene' AS id, 'work-t300-173' AS work_id, 'SCENE' AS layer, '清澈的溪水仍深得难以测量，抬头只见一片孤云。写隐居处的开头，把人的目光先引向谷底，再引向高空。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-173-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-173-city' AS id, 'work-t300-173' AS work_id, 'CITY' AS layer, '茅亭好像留住了花影过夜，药草院中青苔慢慢长出纹路。没人招呼客人，客人却从这些细处读出住所的日常。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-173-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-173-world' AS id, 'work-t300-173' AS work_id, 'WORLD' AS layer, '一句「谢时去」想象辞别当世的生活，到西山同鸾鹤为伴。那些鸟给访客的愿望画出一幅远离人群的图景。' AS body_text, 'SENIOR' AS audience, 'claim-bg-173-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-173-person' AS id, 'work-t300-173' AS work_id, 'PERSON' AS layer, '松枝间露出一点月色，诗人觉得清光依然是为「君」而照。结尾说「余亦」，自己也想走上这条路，才见得这夜投宿还是一次隔空相知。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-173-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-173-scene' AS claim_id, 'source-ws-t300-173' AS source_id, '维基文库《宿王昌齡隱居》诗页，正文第1、2句' AS locator, '清溪深不{{另|測|極}}，……隱處唯孤雲。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-173-city' AS claim_id, 'source-ws-t300-173' AS source_id, '维基文库《宿王昌齡隱居》诗页，正文第5、6句' AS locator, '茅亭宿花影，……藥院滋苔紋。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-173-world' AS claim_id, 'source-ws-t300-173' AS source_id, '维基文库《宿王昌齡隱居》诗页，正文第7、8句' AS locator, '余亦謝時去，……西山鸞鶴羣。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-173-person' AS claim_id, 'source-ws-t300-173' AS source_id, '维基文库《宿王昌齡隱居》诗页，正文第3、4、7句' AS locator, '松際露微月，……清光猶爲君。……余亦謝時去，' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-173-scene' AS background_id, 'text-work-t300-173-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-173-scene' AS background_id, 'text-work-t300-173-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-173-city' AS background_id, 'text-work-t300-173-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-173-city' AS background_id, 'text-work-t300-173-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-173-world' AS background_id, 'text-work-t300-173-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-173-world' AS background_id, 'text-work-t300-173-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-173-person' AS background_id, 'text-work-t300-173-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-173-person' AS background_id, 'text-work-t300-173-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-173-person' AS background_id, 'text-work-t300-173-ws' AS version_id, 7 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 186 送人東遊
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-186-scene' AS id, 'BACKGROUND' AS entity_type, '186-scene' AS slug, '黄叶落时出关' AS title, '荒废的戍所飘下黄叶，景物带着萧瑟，行人却「浩然」离开故关。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-186-city' AS id, 'BACKGROUND' AS entity_type, '186-city' AS slug, '风与太阳作路标' AS title, '先想到汉阳渡上的高风，又想到郢门山上的初日。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-186-world' AS id, 'BACKGROUND' AS entity_type, '186-world' AS slug, '一支桨有多孤单' AS title, '江面很大，诗人却问还有几个人相伴。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-186-person' AS id, 'BACKGROUND' AS entity_type, '186-person' AS slug, '重逢时要做的事' AS title, '「何当」把重逢留在未知的日子里，诗人已经想好，要拿一杯酒来安慰彼此离别的愁容。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-186-scene' AS id, 'bg-186-scene' AS subject_id, 'context' AS property_key, '荒废的戍所飘下黄叶，景物带着萧瑟，行人却「浩然」离开故关。落叶的低回和出发时的开朗同时写在眼前。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-186-city' AS id, 'bg-186-city' AS subject_id, 'context' AS property_key, '先想到汉阳渡上的高风，又想到郢门山上的初日。送行的人用两处有声色的地名，替朋友勾出了远行的江路。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-186-world' AS id, 'bg-186-world' AS subject_id, 'context' AS property_key, '江面很大，诗人却问还有几个人相伴。视线收到天涯的一支孤桨上，才觉得这条归路得由友人自己划完。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-186-person' AS id, 'bg-186-person' AS subject_id, 'context' AS property_key, '「何当」把重逢留在未知的日子里，诗人已经想好，要拿一杯酒来安慰彼此离别的愁容。告别还在眼前，心已先去迎人。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-186-scene' AS subject_id, 'context' AS property_key, 'claim-bg-186-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-186-city' AS subject_id, 'context' AS property_key, 'claim-bg-186-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-186-world' AS subject_id, 'context' AS property_key, 'claim-bg-186-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-186-person' AS subject_id, 'context' AS property_key, 'claim-bg-186-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-186-scene' AS id, 'work-t300-186' AS work_id, 'SCENE' AS layer, '荒废的戍所飘下黄叶，景物带着萧瑟，行人却「浩然」离开故关。落叶的低回和出发时的开朗同时写在眼前。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-186-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-186-city' AS id, 'work-t300-186' AS work_id, 'CITY' AS layer, '先想到汉阳渡上的高风，又想到郢门山上的初日。送行的人用两处有声色的地名，替朋友勾出了远行的江路。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-186-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-186-world' AS id, 'work-t300-186' AS work_id, 'WORLD' AS layer, '江面很大，诗人却问还有几个人相伴。视线收到天涯的一支孤桨上，才觉得这条归路得由友人自己划完。' AS body_text, 'SENIOR' AS audience, 'claim-bg-186-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-186-person' AS id, 'work-t300-186' AS work_id, 'PERSON' AS layer, '「何当」把重逢留在未知的日子里，诗人已经想好，要拿一杯酒来安慰彼此离别的愁容。告别还在眼前，心已先去迎人。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-186-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-186-scene' AS claim_id, 'source-quantangshi-581' AS source_id, '《全唐詩》卷581，以首句「荒戍落黃葉，」定位，正文第1、2句' AS locator, '荒戍落黃葉，……浩然離故關。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-186-city' AS claim_id, 'source-quantangshi-581' AS source_id, '《全唐詩》卷581，以首句「荒戍落黃葉，」定位，正文第3、4句' AS locator, '高風漢陽渡，……初日郢門山。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-186-world' AS claim_id, 'source-quantangshi-581' AS source_id, '《全唐詩》卷581，以首句「荒戍落黃葉，」定位，正文第5、6句' AS locator, '江上幾人在，……天涯孤櫂還。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-186-person' AS claim_id, 'source-quantangshi-581' AS source_id, '《全唐詩》卷581，以首句「荒戍落黃葉，」定位，正文第7、8句' AS locator, '何當重相見，……尊酒慰離顏。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-186-scene' AS background_id, 'text-work-t300-186-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-186-scene' AS background_id, 'text-work-t300-186-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-186-city' AS background_id, 'text-work-t300-186-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-186-city' AS background_id, 'text-work-t300-186-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-186-world' AS background_id, 'text-work-t300-186-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-186-world' AS background_id, 'text-work-t300-186-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-186-person' AS background_id, 'text-work-t300-186-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-186-person' AS background_id, 'text-work-t300-186-ws' AS version_id, 8 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 197 題金陵渡
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-197-scene' AS id, 'BACKGROUND' AS entity_type, '197-scene' AS slug, '潮水退下之后' AS title, '江潮落了，月亮也斜了。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-197-city' AS id, 'BACKGROUND' AS entity_type, '197-city' AS slug, '渡楼上的位置' AS title, '金陵津渡旁有一座小山楼。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-197-world' AS id, 'BACKGROUND' AS entity_type, '197-world' AS slug, '两三点火光指认瓜州' AS title, '黑夜里看不清城郭，只见稀疏的几粒亮光。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-197-person' AS id, 'BACKGROUND' AS entity_type, '197-person' AS slug, '一宿怎样过去' AS title, '行人只住一晚，诗却说已经足以生愁。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-197-scene' AS id, 'bg-197-scene' AS subject_id, 'context' AS property_key, '江潮落了，月亮也斜了。诗把夜写得这样深，是因为渡口还有一个未睡的人在看水。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-197-city' AS id, 'bg-197-city' AS subject_id, 'context' AS property_key, '金陵津渡旁有一座小山楼。第一句把观看的位置安顿好，从这座楼向对岸看，末句的灯火才有了方向。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-197-world' AS id, 'bg-197-world' AS subject_id, 'context' AS property_key, '黑夜里看不清城郭，只见稀疏的几粒亮光。「是瓜州」像一句低声辨认，对岸有人家的地方一下有了名字。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-197-person' AS id, 'bg-197-person' AS subject_id, 'context' AS property_key, '行人只住一晚，诗却说已经足以生愁。等读到潮落、月斜，才知道这「一宿」有多长，江上的一点变化他都看在眼里。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-197-scene' AS subject_id, 'context' AS property_key, 'claim-bg-197-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-197-city' AS subject_id, 'context' AS property_key, 'claim-bg-197-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-197-world' AS subject_id, 'context' AS property_key, 'claim-bg-197-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-197-person' AS subject_id, 'context' AS property_key, 'claim-bg-197-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-197-scene' AS id, 'work-t300-197' AS work_id, 'SCENE' AS layer, '江潮落了，月亮也斜了。诗把夜写得这样深，是因为渡口还有一个未睡的人在看水。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-197-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-197-city' AS id, 'work-t300-197' AS work_id, 'CITY' AS layer, '金陵津渡旁有一座小山楼。第一句把观看的位置安顿好，从这座楼向对岸看，末句的灯火才有了方向。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-197-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-197-world' AS id, 'work-t300-197' AS work_id, 'WORLD' AS layer, '黑夜里看不清城郭，只见稀疏的几粒亮光。「是瓜州」像一句低声辨认，对岸有人家的地方一下有了名字。' AS body_text, 'SENIOR' AS audience, 'claim-bg-197-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-197-person' AS id, 'work-t300-197' AS work_id, 'PERSON' AS layer, '行人只住一晚，诗却说已经足以生愁。等读到潮落、月斜，才知道这「一宿」有多长，江上的一点变化他都看在眼里。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-197-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-197-scene' AS claim_id, 'source-quantangshi-511' AS source_id, '《全唐詩》卷511，以首句「金陵津渡小山樓，」定位，正文第3句' AS locator, '潮落夜江斜月裏，' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-197-city' AS claim_id, 'source-quantangshi-511' AS source_id, '《全唐詩》卷511，以首句「金陵津渡小山樓，」定位，正文第1句' AS locator, '金陵津渡小山樓，' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-197-world' AS claim_id, 'source-quantangshi-511' AS source_id, '《全唐詩》卷511，以首句「金陵津渡小山樓，」定位，正文第4句' AS locator, '兩三星火是瓜州。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-197-person' AS claim_id, 'source-quantangshi-511' AS source_id, '《全唐詩》卷511，以首句「金陵津渡小山樓，」定位，正文第2、3句' AS locator, '一宿行人自可愁。……潮落夜江斜月裏，' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-197-scene' AS background_id, 'text-work-t300-197-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-197-city' AS background_id, 'text-work-t300-197-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-197-world' AS background_id, 'text-work-t300-197-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-197-person' AS background_id, 'text-work-t300-197-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-197-person' AS background_id, 'text-work-t300-197-ws' AS version_id, 3 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 252 寄韓諫議
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-252-scene' AS id, 'BACKGROUND' AS entity_type, '252-scene' AS slug, '病床和洞庭之间' AS title, '人在床上，心却想奋飞到岳阳。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-252-city' AS id, 'BACKGROUND' AS entity_type, '252-city' AS slug, '水面倒映一座天宫' AS title, '北斗旁群帝聚会，麒麟、凤凰、芙蓉旗在烟雾音乐中出现，倒影仿佛摇动了潇湘。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-252-world' AS id, 'BACKGROUND' AS entity_type, '252-world' AS slug, '在赤松子和张良之间' AS title, '先猜是仙人赤松子，又猜是曾辅佐刘氏的张良。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-252-person' AS id, 'BACKGROUND' AS entity_type, '252-person' AS slug, '想把隔水的人请回来' AS title, '诗惋惜人才滞留，又借南极老人星祝寿。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-252-scene' AS id, 'bg-252-scene' AS subject_id, 'context' AS property_key, '人在床上，心却想奋飞到岳阳。隔着秋水想见友人濯足洞庭、放眼四方，天边又有远鸿、白日月和经霜的红枫。眼前原本只有病床，想象已越过大湖。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-252-city' AS id, 'bg-252-city' AS subject_id, 'context' AS property_key, '北斗旁群帝聚会，麒麟、凤凰、芙蓉旗在烟雾音乐中出现，倒影仿佛摇动了潇湘。转眼星宫之主醉饮，近旁仙人稀少；越写天上的盛会，越觉有人缺席。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-252-world' AS id, 'bg-252-world' AS subject_id, 'context' AS property_key, '先猜是仙人赤松子，又猜是曾辅佐刘氏的张良。帷幄仍在而人已神伤，接下来的设问和餐风的想象，把关心国事与厌恶污浊两种心情放在一人身上。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-252-person' AS id, 'bg-252-person' AS subject_id, 'context' AS property_key, '诗惋惜人才滞留，又借南极老人星祝寿。开头隔着秋水的「美人」再次出现，这一次说话人直接问，怎样才能把他举荐到玉堂？遥想至此终于说出了心愿。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-252-scene' AS subject_id, 'context' AS property_key, 'claim-bg-252-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-252-city' AS subject_id, 'context' AS property_key, 'claim-bg-252-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-252-world' AS subject_id, 'context' AS property_key, 'claim-bg-252-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-252-person' AS subject_id, 'context' AS property_key, 'claim-bg-252-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-252-scene' AS id, 'work-t300-252' AS work_id, 'SCENE' AS layer, '人在床上，心却想奋飞到岳阳。隔着秋水想见友人濯足洞庭、放眼四方，天边又有远鸿、白日月和经霜的红枫。眼前原本只有病床，想象已越过大湖。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-252-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-252-city' AS id, 'work-t300-252' AS work_id, 'CITY' AS layer, '北斗旁群帝聚会，麒麟、凤凰、芙蓉旗在烟雾音乐中出现，倒影仿佛摇动了潇湘。转眼星宫之主醉饮，近旁仙人稀少；越写天上的盛会，越觉有人缺席。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-252-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-252-world' AS id, 'work-t300-252' AS work_id, 'WORLD' AS layer, '先猜是仙人赤松子，又猜是曾辅佐刘氏的张良。帷幄仍在而人已神伤，接下来的设问和餐风的想象，把关心国事与厌恶污浊两种心情放在一人身上。' AS body_text, 'SENIOR' AS audience, 'claim-bg-252-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-252-person' AS id, 'work-t300-252' AS work_id, 'PERSON' AS layer, '诗惋惜人才滞留，又借南极老人星祝寿。开头隔着秋水的「美人」再次出现，这一次说话人直接问，怎样才能把他举荐到玉堂？遥想至此终于说出了心愿。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-252-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-252-scene' AS claim_id, 'source-quantangshi-220' AS source_id, '《全唐詩》卷220，以首句「今我不樂思岳陽，」定位，正文第1、2、3、4、5、6句' AS locator, '今我不樂思岳陽，……身欲奮飛病在牀。……美人娟娟隔秋水，……濯足洞庭望八荒。……鴻飛冥冥日月白，……青楓葉赤天雨霜。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-252-city' AS claim_id, 'source-quantangshi-220' AS source_id, '《全唐詩》卷220，以首句「今我不樂思岳陽，」定位，正文第7、8、9、10、11、12句' AS locator, '玉京羣帝集北斗，……或騎騏驎翳鳳皇。……芙蓉旌旗煙霧樂，……影動倒景搖瀟湘。……星宮之君醉瓊漿，……羽人稀少不在旁。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-252-world' AS claim_id, 'source-quantangshi-220' AS source_id, '《全唐詩》卷220，以首句「今我不樂思岳陽，」定位，正文第13、14、15、16、17、18句' AS locator, '似聞昨者赤松子，……恐是漢代韓張良。……昔隨劉氏定長安，……帷幄未改神慘傷。……國家成敗吾豈敢，……色難腥腐餐風香。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-252-person' AS claim_id, 'source-quantangshi-220' AS source_id, '《全唐詩》卷220，以首句「今我不樂思岳陽，」定位，正文第19、20、21、22句' AS locator, '周南留滯古所惜，……南極老人應壽昌。……美人胡爲隔秋水，……焉得置之貢玉堂。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-252-scene' AS background_id, 'text-work-t300-252-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-scene' AS background_id, 'text-work-t300-252-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-scene' AS background_id, 'text-work-t300-252-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-scene' AS background_id, 'text-work-t300-252-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-scene' AS background_id, 'text-work-t300-252-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-scene' AS background_id, 'text-work-t300-252-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-city' AS background_id, 'text-work-t300-252-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-city' AS background_id, 'text-work-t300-252-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-city' AS background_id, 'text-work-t300-252-ws' AS version_id, 9 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-city' AS background_id, 'text-work-t300-252-ws' AS version_id, 10 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-city' AS background_id, 'text-work-t300-252-ws' AS version_id, 11 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-city' AS background_id, 'text-work-t300-252-ws' AS version_id, 12 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-world' AS background_id, 'text-work-t300-252-ws' AS version_id, 13 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-world' AS background_id, 'text-work-t300-252-ws' AS version_id, 14 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-world' AS background_id, 'text-work-t300-252-ws' AS version_id, 15 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-world' AS background_id, 'text-work-t300-252-ws' AS version_id, 16 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-world' AS background_id, 'text-work-t300-252-ws' AS version_id, 17 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-world' AS background_id, 'text-work-t300-252-ws' AS version_id, 18 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-person' AS background_id, 'text-work-t300-252-ws' AS version_id, 19 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-person' AS background_id, 'text-work-t300-252-ws' AS version_id, 20 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-person' AS background_id, 'text-work-t300-252-ws' AS version_id, 21 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-252-person' AS background_id, 'text-work-t300-252-ws' AS version_id, 22 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 262 雜曲歌辭 金縷衣
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-262-scene' AS id, 'BACKGROUND' AS entity_type, '262-scene' AS slug, '花在枝头的时候' AS title, '「堪折」说的是花正开到可以折的时候，紧接着「直须折」，仿佛再迟疑一会儿就要错过。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-262-city' AS id, 'BACKGROUND' AS entity_type, '262-city' AS slug, '身上一件金缕衣' AS title, '开头把最容易令人爱惜的华服放到眼前，偏要劝人「莫惜」。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-262-world' AS id, 'BACKGROUND' AS entity_type, '262-world' AS slug, '少年时与空花枝' AS title, '「少年时」到末句化成一根无花的枝条。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-262-person' AS id, 'BACKGROUND' AS entity_type, '262-person' AS slug, '两声「劝君」' AS title, '像有人当面叫住你，同样一句「劝君」连说两次。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-262-scene' AS id, 'bg-262-scene' AS subject_id, 'context' AS property_key, '「堪折」说的是花正开到可以折的时候，紧接着「直须折」，仿佛再迟疑一会儿就要错过。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-262-city' AS id, 'bg-262-city' AS subject_id, 'context' AS property_key, '开头把最容易令人爱惜的华服放到眼前，偏要劝人「莫惜」。这件衣服有价可珍藏，正好引出下一句该珍惜的东西。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-262-world' AS id, 'bg-262-world' AS subject_id, 'context' AS property_key, '「少年时」到末句化成一根无花的枝条。等机会过去，折枝的动作还做得出来，开过的花却已经取不回了。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-262-person' AS id, 'bg-262-person' AS subject_id, 'context' AS property_key, '像有人当面叫住你，同样一句「劝君」连说两次。第一回是莫惜，第二回是惜取，听者的注意力便从衣服转到了自己的年华上。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-262-scene' AS subject_id, 'context' AS property_key, 'claim-bg-262-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-262-city' AS subject_id, 'context' AS property_key, 'claim-bg-262-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-262-world' AS subject_id, 'context' AS property_key, 'claim-bg-262-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-262-person' AS subject_id, 'context' AS property_key, 'claim-bg-262-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-262-scene' AS id, 'work-t300-262' AS work_id, 'SCENE' AS layer, '「堪折」说的是花正开到可以折的时候，紧接着「直须折」，仿佛再迟疑一会儿就要错过。' AS body_text, 'PRIMARY' AS audience, 'claim-bg-262-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-262-city' AS id, 'work-t300-262' AS work_id, 'CITY' AS layer, '开头把最容易令人爱惜的华服放到眼前，偏要劝人「莫惜」。这件衣服有价可珍藏，正好引出下一句该珍惜的东西。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-262-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-262-world' AS id, 'work-t300-262' AS work_id, 'WORLD' AS layer, '「少年时」到末句化成一根无花的枝条。等机会过去，折枝的动作还做得出来，开过的花却已经取不回了。' AS body_text, 'SENIOR' AS audience, 'claim-bg-262-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-262-person' AS id, 'work-t300-262' AS work_id, 'PERSON' AS layer, '像有人当面叫住你，同样一句「劝君」连说两次。第一回是莫惜，第二回是惜取，听者的注意力便从衣服转到了自己的年华上。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-262-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-262-scene' AS claim_id, 'source-quantangshi-28' AS source_id, '《全唐詩》卷28，以首句「勸君莫惜金縷衣，」定位，正文第3句' AS locator, '花開堪折直須折，' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-262-city' AS claim_id, 'source-quantangshi-28' AS source_id, '《全唐詩》卷28，以首句「勸君莫惜金縷衣，」定位，正文第1句' AS locator, '勸君莫惜金縷衣，' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-262-world' AS claim_id, 'source-quantangshi-28' AS source_id, '《全唐詩》卷28，以首句「勸君莫惜金縷衣，」定位，正文第2、4句' AS locator, '勸君惜取少年時。……莫待無花空折枝。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-262-person' AS claim_id, 'source-quantangshi-28' AS source_id, '《全唐詩》卷28，以首句「勸君莫惜金縷衣，」定位，正文第1、2句' AS locator, '勸君莫惜金縷衣，……勸君惜取少年時。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-262-scene' AS background_id, 'text-work-t300-262-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-262-city' AS background_id, 'text-work-t300-262-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-262-world' AS background_id, 'text-work-t300-262-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-262-world' AS background_id, 'text-work-t300-262-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-262-person' AS background_id, 'text-work-t300-262-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-262-person' AS background_id, 'text-work-t300-262-ws' AS version_id, 2 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
-- 291 東郊
INSERT INTO poetry_content (id, entity_type, slug, title, summary, time_precision)
SELECT * FROM (
SELECT 'bg-291-scene' AS id, 'BACKGROUND' AS entity_type, '291-scene' AS slug, '听见春鸠，看不见它' AS title, '和风穿过杨柳，远山让纷乱的心事慢慢平静。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-291-city' AS id, 'BACKGROUND' AS entity_type, '291-city' AS slug, '从官舍走到涧边' AS title, '在官舍里拘束了整年，清早出郊才觉得天地开阔。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-291-world' AS id, 'BACKGROUND' AS entity_type, '291-world' AS slug, '心想留，脚要走' AS title, '幽静使他一再想停下，公务却催得脚步依然匆忙。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
UNION ALL
SELECT 'bg-291-person' AS id, 'BACKGROUND' AS entity_type, '291-person' AS slug, '想在这里结一间庐' AS title, '他设想有一天罢官，在这里搭间屋子，盼望自己也能接近陶渊明的生活。' AS summary, 'UNKNOWN' AS time_precision FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_content x WHERE x.id = t.id);
INSERT INTO poetry_claim (id, subject_id, property_key, value_text, claim_kind, certainty)
SELECT * FROM (
SELECT 'claim-bg-291-scene' AS id, 'bg-291-scene' AS subject_id, 'context' AS property_key, '和风穿过杨柳，远山让纷乱的心事慢慢平静。细雨又把芳草地罩得朦胧；听到一声春鸠，他停下来问，鸟究竟在哪儿？' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-291-city' AS id, 'bg-291-city' AS subject_id, 'context' AS property_key, '在官舍里拘束了整年，清早出郊才觉得天地开阔。他可以靠着树丛歇脚，再沿涧走一段；松快先体现在脚步有了选择。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-291-world' AS id, 'bg-291-world' AS subject_id, 'context' AS property_key, '幽静使他一再想停下，公务却催得脚步依然匆忙。「心」和「迹」分在相邻两句里，走这一趟郊外，才觉出二者并不同步。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
UNION ALL
SELECT 'claim-bg-291-person' AS id, 'bg-291-person' AS subject_id, 'context' AS property_key, '他设想有一天罢官，在这里搭间屋子，盼望自己也能接近陶渊明的生活。这个念头接在匆忙的脚步之后，读来仍是一份愿望。' AS value_text, 'INTERPRETATION' AS claim_kind, 'LIKELY' AS certainty FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim x WHERE x.id = t.id);
INSERT INTO poetry_claim_selection (subject_id, property_key, claim_id)
SELECT * FROM (
SELECT 'bg-291-scene' AS subject_id, 'context' AS property_key, 'claim-bg-291-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-291-city' AS subject_id, 'context' AS property_key, 'claim-bg-291-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-291-world' AS subject_id, 'context' AS property_key, 'claim-bg-291-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-291-person' AS subject_id, 'context' AS property_key, 'claim-bg-291-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_claim_selection x WHERE x.subject_id = t.subject_id AND x.property_key = t.property_key);
INSERT INTO poetry_background (id, work_id, layer, body_text, audience, claim_id)
SELECT * FROM (
SELECT 'bg-291-scene' AS id, 'work-t300-291' AS work_id, 'SCENE' AS layer, '和风穿过杨柳，远山让纷乱的心事慢慢平静。细雨又把芳草地罩得朦胧；听到一声春鸠，他停下来问，鸟究竟在哪儿？' AS body_text, 'PRIMARY' AS audience, 'claim-bg-291-scene' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-291-city' AS id, 'work-t300-291' AS work_id, 'CITY' AS layer, '在官舍里拘束了整年，清早出郊才觉得天地开阔。他可以靠着树丛歇脚，再沿涧走一段；松快先体现在脚步有了选择。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-291-city' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-291-world' AS id, 'work-t300-291' AS work_id, 'WORLD' AS layer, '幽静使他一再想停下，公务却催得脚步依然匆忙。「心」和「迹」分在相邻两句里，走这一趟郊外，才觉出二者并不同步。' AS body_text, 'SENIOR' AS audience, 'claim-bg-291-world' AS claim_id FROM DUAL
UNION ALL
SELECT 'bg-291-person' AS id, 'work-t300-291' AS work_id, 'PERSON' AS layer, '他设想有一天罢官，在这里搭间屋子，盼望自己也能接近陶渊明的生活。这个念头接在匆忙的脚步之后，读来仍是一份愿望。' AS body_text, 'JUNIOR' AS audience, 'claim-bg-291-person' AS claim_id FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background x WHERE x.id = t.id);
INSERT INTO poetry_citation (claim_id, source_id, locator, evidence_excerpt)
SELECT * FROM (
SELECT 'claim-bg-291-scene' AS claim_id, 'source-ws-t300-291' AS source_id, '维基文库《東郊》诗页，正文第3、4、7、8句' AS locator, '楊柳散和風，……青山澹吾慮。……微雨靄芳原，……春鳩鳴何處？' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-291-city' AS claim_id, 'source-ws-t300-291' AS source_id, '维基文库《東郊》诗页，正文第1、2、5、6句' AS locator, '吏舍跼終年，……出郊曠清曙。……依叢適自憩，……緣澗還復去。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-291-world' AS claim_id, 'source-ws-t300-291' AS source_id, '维基文库《東郊》诗页，正文第9、10句' AS locator, '樂幽心屢止，……遵事跡猶遽。' AS evidence_excerpt FROM DUAL
UNION ALL
SELECT 'claim-bg-291-person' AS claim_id, 'source-ws-t300-291' AS source_id, '维基文库《東郊》诗页，正文第11、12句' AS locator, '終罷{{另|斯|期}}結廬，……慕陶{{另|真|直}}可庶。' AS evidence_excerpt FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_citation x WHERE x.claim_id = t.claim_id AND x.source_id = t.source_id);
INSERT INTO poetry_background_line (background_id, version_id, line_seq)
SELECT * FROM (
SELECT 'bg-291-scene' AS background_id, 'text-work-t300-291-ws' AS version_id, 3 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-291-scene' AS background_id, 'text-work-t300-291-ws' AS version_id, 4 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-291-scene' AS background_id, 'text-work-t300-291-ws' AS version_id, 7 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-291-scene' AS background_id, 'text-work-t300-291-ws' AS version_id, 8 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-291-city' AS background_id, 'text-work-t300-291-ws' AS version_id, 1 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-291-city' AS background_id, 'text-work-t300-291-ws' AS version_id, 2 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-291-city' AS background_id, 'text-work-t300-291-ws' AS version_id, 5 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-291-city' AS background_id, 'text-work-t300-291-ws' AS version_id, 6 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-291-world' AS background_id, 'text-work-t300-291-ws' AS version_id, 9 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-291-world' AS background_id, 'text-work-t300-291-ws' AS version_id, 10 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-291-person' AS background_id, 'text-work-t300-291-ws' AS version_id, 11 AS line_seq FROM DUAL
UNION ALL
SELECT 'bg-291-person' AS background_id, 'text-work-t300-291-ws' AS version_id, 12 AS line_seq FROM DUAL
) AS t
WHERE NOT EXISTS (SELECT 1 FROM poetry_background_line x WHERE x.background_id = t.background_id AND x.version_id = t.version_id AND x.line_seq = t.line_seq);
INSERT INTO poetry_schema_version (version_no, description)
SELECT 120, '阶段 D：27 个选本条目逐句关联的四层背景'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 120);
COMMIT;
