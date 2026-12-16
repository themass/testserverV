# Java 化协议（WebSocket）

> 决策：不与 Vue/TS 旧协议线级兼容。旧协议的痛点（type 字段混命令与事件、错误散在各处、
> 无版本、无回执关联）在这里一次改掉。**客户端改接前，本模块不承接线上流量。**

## 连接

- `GET /api/game/ws`，握手 HTTP 头带 `Vpn-Token`（与 HTTP 接口同一个 token，同一 Redis 校验链路）。
- 握手失败（无 token / token 失效）直接 401，不建 WS。
- 断线语义照旧：掉线不踢座位，桌子进 `paused`，重连恢复；超过宽限期由服务端判负/散桌退款。

## 信封（两个方向同一骨架）

```jsonc
// 客户端 → 服务端（命令）
{ "v": 1, "cmd": "room.create", "seq": 17, "data": { ... } }

// 服务端 → 客户端（事件 / 回执）
{ "v": 1, "evt": "table.state", "seq": 17, "ref": null, "data": { ... } }
```

- `cmd`：命令名，**动词域.**分词（`room.create` / `game.fire` / `coin.adReward`）。
- `seq`：客户端自增；服务端回执原样带 `ref=seq`，客户端据此做请求-响应关联与乐观 UI 回滚。
- 服务端主动推送 `ref=null`。
- 所有命令都有确定回执：成功 `ack`（`cmd` 同名的 `.ok`），失败统一 `error` 事件。

## 错误

`evt: "error"`，`data: { code, message }`。code 是 SCREAMING_SNAKE 稳定词表（对齐 TS ErrorCodes，语义不变）。
以 Java 枚举 `GameErrorCode` 为准（分组即枚举内的注释分组）：

```
BAD_JSON BAD_SHAPE UNKNOWN_CMD UNSUPPORTED
NOT_AUTHED NOT_IN_ROOM ALREADY_IN_ROOM ROOM_NOT_FOUND ROOM_FULL ROOM_IN_GAME
NOT_HOST NOT_READY STALE_RULES BAD_RULES TARGET_NOT_FOUND TARGET_READY BANNED SESSION_CLOSED
PHASE_LOCKED WRONG_PHASE PAUSED NOT_YOUR_TURN BAD_MOVE OUT_OF_RANGE REPEAT_SHOT INVALID_PLACEMENT
TICKET_DENIED BALANCE_LOW QUOTA_EXCEEDED NOT_IN_QUEUE
VENUE_CLOSED
ADMIN_DISABLED VENUE_NOT_FOUND PRESET_NOT_FOUND
CAMPAIGN_LOCKED CAMPAIGN_NOT_FOUND
AD_CHALLENGE_INVALID AD_TOO_FAST
RATE_LIMITED INTERNAL
```

运营层（2026-12-02）新增语义：`VENUE_CLOSED` = `queue.join` 的 (capacity,preset,ticket) 三元组在
`game_venue` 里无行或已停用；`ADMIN_DISABLED` = HTTP 管理面 token 未配置时整族关闭（"未配置即关闭"）；
`CAMPAIGN_LOCKED` = 闯关未到解锁序（严格 `seq == 已通最高关 + 1`，已赢的关重打也走这条）；
`CAMPAIGN_NOT_FOUND` = `campaign.start` 的 seq 不在封闭目录（1..20）。

其中 `BAD_MOVE` 保留给协议层的非法参数（形状对但取值越界一类）；引擎侧的非法操作会精确报
`OUT_OF_RANGE` / `REPEAT_SHOT` / `INVALID_PLACEMENT`，客户端可按 code 区分提示文案。

与 TS 错误码的有意差异：`BAD_TOKEN` 不引入（身份走平台 `Vpn-Token`，没有服务端自签 token 可校验）；
`NOT_ENOUGH_COINS` 收敛为 `BALANCE_LOW`；`DAILY_TICKET_LIMIT` / `AD_LIMIT` 收敛为 `QUOTA_EXCEEDED`
（`data.message` 区分场景）。

## 命令清单（22 条，逐条对应 TS 版；2026-12-01 新增广告腿 `ad.start`，2026-12-02 运营层新增闯关腿 `campaign.*`）

| cmd | data 要点 | 回执 evt |
|---|---|---|
| `profile.get` | — | `profile.now` |
| `nickname.set` | nickname | `profile.now` |
| `room.create` | capacity, preset, ticket, listed | `table.state` |
| `room.join` | roomCode | `table.state` |
| `room.list` | subscribe: true/false（订阅式列表，取代 subscribe/unsubscribe 两条） | `room.list` |
| `room.rules` | rules（RuleSet 校验同 TS） | `table.state` |
| `room.ready` | ready | `table.state` |
| `room.leave` | — | `table.state` |
| `room.kick` | seat | `table.state` |
| `room.listed` | listed | `table.state` |
| `queue.join` | capacity, preset, ticket | `queue.status` |
| `queue.leave` | — | `queue.status` |
| `practice.create` | preset, capacity?, aiDifficulty? (`ROOKIE`/`ELITE`/`ACE`/`OVERLORD`; optional, defaults to legacy preset mapping) | `table.state` |
| `game.place` | planes（布阵，Placement 校验同 TS） | `game.planeAccepted` |
| `game.fire` | row, col | `game.shot` |
| `game.item` | itemId, row, col | `game.shot` |
| `rank.list` | — | `rank.list` |
| `coins.ledger` | — | `coins.ledger` |
| `ad.start` | adRef（客户端自造，仅回传给广告 SDK extra 对账用） | `ad.challenge` |
| `coin.adReward` | adRef, challenge（见下"广告两套信任模型"） | `coins.now` |
| `campaign.state` | —（查询进度；`campaign.start` 成功也附带一帧） | `campaign.state` |
| `campaign.start` | seq（1..20；严格解锁 seq==最高通关+1，已赢的关重打回 `CAMPAIGN_LOCKED`） | `campaign.state` + `table.state` |

（心跳走 WS 协议层 ping/pong，不设应用命令。打卡与场地目录走 HTTP：`GET/POST /api/game/v1/coins/checkin`、
`GET /api/game/v1/venues`，不经 WS。）

### 闯关（2026-12-02，运营层 spec §5.5，裁决 R5）

- `campaign.state` 的 `data`：`{ levels: [{ seq, won, bestMoves }], next }`——`levels` 恒为封闭目录
  全 20 关（没打过的关 `won=false`、`bestMoves=null`）；`next` = 下一可打关，全通关回 21 哨兵。
- `campaign.start` 成功：先退当前桌与匹配队列（同 `practice.create`），建 `practice` 桌
  （capacity=2 + 1 电脑，难度取关卡 `bot_tier`），规则即关卡参数；本桌 `table.state` 起
  多带一个 `campaignSeq` 字段（**wire v:1 additive**：只有闯关桌发这字段，旧客户端零感知）。
- 结算腿：胜局发关卡奖励（`coins.now reason="campaign"`，金额=目录 `reward_coins`），
  **不吃** +5 完成币；负局一分钱不发。段位/MMR 冻结（人机局既有口径）。
  `game_match` 记 `mode='campaign', preset='campaign', ticket='free', capacity=2, human_count=1`（审计桶）。
- 目录封闭（admin 不可编辑关卡，R5）；服务端未装配闯关时 `campaign.*` 回 `UNSUPPORTED`。

### 广告两套信任模型（2026-12-01，spec §5.4）

现状痛点：旧 `coin.adReward` 没有任何广告证明，WS/HTTP 都能白给。新机制两段式，
challenge 由 `ad.start` 签发（Redis `game:ad:chal:<userId>`，TTL 300s，**不占**日额度），
一次性：核销命中即删。

- **App 腿（Android/iOS，强信任）**：广告平台（穿山甲系）有 S2S 服务器回调。
  SDK 播完广告 → 平台回调 `GET /api/game/v1/ad/callback`（验签 + `challenge` 原样回传，
  见 api.md）→ 服务端 redeem 后直接发币并推 `coins.now`。此腿 WS 上**不需要**客户端再调
  `coin.adReward`。
- **小程序腿（弱信任）**：微信流量主没有 S2S 回调。客户端播完激励视频后调
  `coin.adReward` 带 `challenge`（`ad.challenge` 事件里拿到的 token 原串）。服务端门：
  challenge 必须匹配且距 `ad.start` ≥ `game.ad.minWatchMs`（默认 10000，激励视频不可能更短）、
  距上次弱信任发币 ≥ `game.ad.minIntervalMs`（默认 60000，防连点脚本）；日额度上限仍兜底。
  门不过 → `AD_TOO_FAST`；challenge 缺失/过期/已烧 → `AD_CHALLENGE_INVALID`。
- dev 开关 `game.ad.requireCallback=false`（bootstrap-local.yml）时 `coin.adReward` 不查
  challenge，保留老"点击即发币"口径，仅供本地联调。线上默认 true。

## 服务端事件清单

`table.state`（全量桌子快照，任何桌子状态变化都推这个，客户端无脑覆盖——去掉 TS 里十余种碎片事件的合并压力）
`table.kicked` `table.closed` `queue.status` `queue.timeout` `room.list`
`phase.changed`（placing→playing→finished，带 deadlineAt）
`game.planeAccepted` `game.shot`（含双方视角：自己 shots 增量 + 对手 incoming 增量）
`game.destroyed`（某家一架飞机被击落）`game.over`（TableResult）
`game.submitted`（melee：某人本轮已提交，无坐标，公开）`game.roundResult`（melee：本轮结算，私有视图）
`game.playerOut`（melee：某人出局，当场公开）
`player.presence`（座位在线态变化）`profile.now` `rank.changed` `rank.list` `coins.now` `coins.ledger`
`ad.challenge`（`ad.start` 的回执：`data: { challenge, expiresInMs: 300000 }`）
`campaign.state`（`campaign.state`/`campaign.start` 的回执：`data: { levels:[{seq,won,bestMoves}], next }`，见上"闯关"）

## 与 TS 协议的行为不变式（移植时逐条对拍）

1. 所有权威判定在服务端；客户端只渲染事件。
2. `game.fire` 非回合/相位锁定/非法坐标 → `error: NOT_YOUR_TURN / PHASE_LOCKED / BAD_MOVE`，不断线。
3. 成局前散桌 → 门票全额 `ticket-refund`；成局后判负 → 门票不退。
4. 人机参与局：`scoring=0`，星/MMR/计分统计全不动，金币照发。
5. 匹配桶规则照搬 TS：同桶立配，跨桶每等 15s 放宽一桶（`matchRelaxGate` 直译）。
