# HTTP 接口（/api/game/v1/**）

沿用新模块约定：`record GameResponse<T>(int errno, T data, String error)`，HTTP 状态码表达传输层结果，
`errno` 表达业务结果（0 = 成功），不碰 legacy `JsonResult` / AES。
鉴权：请求头 `Vpn-Token`，解出 `vpn.user.id`；解不出 → 401。

| 方法 路径 | 用途 | 备注 |
|---|---|---|
| `GET /api/game/v1/profile` | 档案页首屏（profile + progress + wallet 三行单键读） | 首见用户在此建 `game_profile` 行并派生默认昵称 |
| `PUT /api/game/v1/nickname` | 改游戏昵称 | 过 nickname-blocklist（直译 TS `nickname.ts`）；不落敏感词 |
| `GET /api/game/v1/coins/ledger` | 金币明细（最近 100 条 + 余额） | 读 `game_coin_ledger` 倒序 |
| `POST /api/game/v1/coins/ad-reward` | 看广告领奖 | body `{adRef, challenge?}`；幂等键 `ad:<day_key>:<序号>`，日上限 5；`game.ad.requireCallback=true`（线上默认）时 **challenge 必填**且与 WS `coin.adReward` 同一道门（一次性 + 时序/频控，见 protocol.md「广告两套信任模型」）——HTTP 不是旁路 |
| `GET /api/game/v1/rank/list` | 段位排行榜（前 100） | `game_progress` 按 (tier, stars, wins) 反扫 |
| `GET /api/game/v1/matches/recent` | 最近对局（ProfileView.recent 的来源） | `game_match_player` ⋈ `game_match` |
| `GET /api/game/v1/coins/checkin` | 打卡状态（streak/今日可否/明日奖励） | 运营层 §5.1；未装配回 UNSUPPORTED |
| `POST /api/game/v1/coins/checkin` | 打卡（7 天连击 20/30/40/50/70/90/120，断日回 1） | 幂等键 `checkin:<uid>:<day_key>` 日一次；重复打 granted=0；发币**入**日净增封顶 |
| `GET /api/game/v1/venues` | 场地目录（启用中的 capacity/preset/ticket + label/fee/reward，按 sort_order） | 运营层 §5.3；客户端渲染专区，拿不到（旧 jar）回退打包常量 |
| `GET /api/game/v1/health` | 自检（Redis/MySQL 连通、game.enabled） | 无鉴权，只回布尔 |
| `POST /api/game/v1/wxlogin` | 微信小程序登录（2026-12-01 三端开工） | body `{code}`（wx.login 换的 code，5min 一次性）；已绑 → 按 `game_wechat_bind` 取 user，未绑 → 建最小 `wx_*` 账号并绑定；响应 data `{token, name}` 明文（同 login 系，不走 AES）；code2session 见 `WxMiniClient`（appsecret 未配时 `mock:` 前缀走本地 mock 网关） |
| `POST /api/game/v1/wxbind` | 已登录账号绑微信 | 需 `Vpn-Token`；body `{code}`；openid 已绑他人 → ERRNO_PARAM「该微信已绑定其他账号」（绝不转移旧绑定/旧会话）；同账号重复绑幂等 errno 0 |
| `GET /api/game/v1/ad/callback` | 广告平台 S2S 回调核销发币（App 腿） | **无 Vpn-Token**（调用方是广告平台服务器），安全 = 验签（`AdSignVerifier`：`ads.s2s.secret` 未配走 mock `sign=="mock"`，配了走穿山甲 md5 口径）+ challenge 一次性；query `user_id,challenge,trans_id,sign`；重放/已核销回 errno 0（幂等 ack）但不再发币 |

三端登录/绑定相关配置（bootstrap.yml，无 Nacos）：

| 键 | 默认 | 说明 |
|---|---|---|
| `wechat.mini.appid` | 空 | 小程序 AppID（入仓无妨，公开值） |
| `wechat.mini.appsecret` | 空 | **只放外部 secrets.properties**（`Secrets.get`），绝不入仓；空 → code2session 走 mock（`code` 须 `mock:` 前缀） |
| `ads.s2s.secret` | 空 | 广告 S2S 验签密钥，同样只在 secrets.properties；空 → MockSignVerifier |
| `game.ad.requireCallback` | prod true / local false | true：`coin.adReward` 必须带有效 challenge 过时序门；false：老「点击即发币」仅供 dev |
| `game.ad.minWatchMs` | 10000 | ad.start→领取最小间隔（弱信任腿） |
| `game.ad.minIntervalMs` | 60000 | 两次弱信任发币最小间隔 |

`wxlogin`/`wxbind` 建/绑的账号只多一行 `game_wechat_bind`（V003，openid→user_id），`vpn.user` 结构不动；
`wx_` 账号密码是随机 32-hex 且服务端不留存——openid 就是钥匙。

WS 命令能做的事（建房、开炮）**不**提供 HTTP 版：实时交互只有一条路，避免两份实现漂移。
HTTP 只承载"打开 App 先拉一次"的读接口与离线写（昵称、广告）。
