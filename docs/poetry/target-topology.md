# 唐诗目标态：拓扑、域名、服务对照（2026-11-28 修订：agent 栈与 Studio 已部署在应用机）

> **2026-11-28 变化**：agent 三个服务（bff/mcp/worker）已按 `scripts/deploy/` 裸进程部署在
> 应用机（web 用户，`/home/web/webroot/poetry-agent-platform`），jar 带 token 重启，写通道已通。
> 应用机上**本来就有自己的 nginx**（jc/gpt/sspacee 都由它服务），所以 **Studio 的 vhost 落在
> 应用机**，不再绕网关——比原计划少一跳。下面凡是「网关服务 studio」的句子都已按此修订。
> 现网状态与待办见 §7。

> 这一份是**照着做**的文档：机器、域名、路由、进程、部署顺序。
> 证据与实测过程在 [`network-architecture.md`](network-architecture.md)，
> agent 一层的边界定案在 [`agents.md`](agents.md)；那些是「为什么」，这里是「是什么」。
> 所有路由前缀都是**代码实测**，不是设想：BFF `agent_bff/main.py:54`、
> Studio 前端 `frontend/src/api/client.ts:40`、Java `vvv-poetry`/`vvv-student` 的
> `@RequestMapping`、PWA `student-app/frontend/src/platform.js:15`。

## 1. 三台机器（不变，各司一职）

| 机器 | IP | 在上面跑什么（目标态） | 对公网开什么 |
|---|---|---|---|
| **网关** | `8.217.122.83` | 只有 nginx；**直接读盘发布学生端 PWA** | 只有 `80/443` |
| **应用机** | `64.32.22.150`（= `104.160.191.87`） | 自己的 nginx（已在服务 jc/gpt/sspacee；**现在也服务 Studio**）；`vvv-link` jar `:8888`（**已在跑**，内含 vvv-poetry/vvv-student）；**agent 栈已起**：agent-bff `:8100`、poetry-domain-mcp `:8101`、agent-worker `:8102`（都只绑 `127.0.0.1`）；deerflow-gateway `:8001`、redis 未起（DEERFLOW_ENABLED=false） | 今天 `:8888` 明文裸奔——**待收**：只允许网关 IP + 回环。（agent 三服务由 process.sh 起，**本来就只绑 `127.0.0.1`**，公网碰不到） |
| **库机** | `47.82.163.162`（`mysql.sspacee.com`） | MySQL `:6666`，库 `vpn`（`poetry_*` 表） | 今天 `:6666` 公网可连——**待收**：只允许应用机 + 回环 |

## 2. 域名分工（五个名，一个都不新申请；只缺一条 DNS 记录）

| 域名 | 给谁用 | 打到哪 | DNS 现状 | 缺什么 |
|---|---|---|---|---|
| `poetry.sspacee.com` | **学生端页面**（PWA）+ 它的全部 API（同源） | 网关：读盘 + 反代应用机 jar | 已到 `8.217.122.83` | 放 vhost（`poetry-gateway.conf`）+ 进 SAN |
| `studio.sspacee.com` | **老师端页面**（Studio 审阅台）+ agent 服务 API | **应用机自己的 nginx**（读盘 + 反代同机 agent-bff `:8100`；vhost 已放好） | **无 A 记录——唯一要加的 DNS** | A 记录 → `64.32.22.150`（不是网关！），再签证书（命令见 §7） |
| `api.sspacee.com` | API 别名（客户端要写死基址时用它；换域名不改客户端） | 与 `api.ok123find.top` 完全同一路由 | 已到网关 | 只差 `vpn.conf` 放上网关 + SAN（`certbot.sh` 的 `DOMAINS` 已含） |
| `api.ok123find.top` | 现网存量客户端的唯一活通路（历史名） | 网关 → `/vvv/…` → jar | 活着 | **不动**；现签证书的 CN |
| `mysql.sspacee.com` | 库机连接串里的解析名 | 库机 `:6666` | 已解析 | 不收 HTTP，只收端口（防火墙） |

**证书只有一张**（网关 `/etc/nginx/ssl/fullchain.pem`），一次 `certbot` 带上全部 SAN。
⚠ 现网证书还含 **`api.ok124find.top` 与 `book.ok123find.top` 两个别人的名**——重签必须带上，
否则那两个名静默失效。`deploy/ssl/certbot.sh` 的 `DOMAINS` 已含我们自己五个。

## 3. 路由表（逐域名；前缀照抄，不要改名）

### `poetry.sspacee.com`（学生端）——全部只读，出口都是 jar

| 路径 | 打到哪 | 说明 |
|---|---|---|
| `/`（含 `/sw.js` `/manifest.webmanifest` `/icon.svg`） | 网关**读盘** `/home/file/poetry/current/dist` | 回滚只翻软链，nginx 不动 |
| `/assets/` | 反代 jar（应用机 `student.asset.root`） | 素材在应用机盘上，不在网关 |
| `/api/student/v1/**` | 反代 jar `:8888`（**Java** vvv-student 模块） | PWA 的 `apiBase` 默认就是它（`platform.js:15`） |
| `/api/poetry/v1/**` | 反代 jar `:8888`（**Java** vvv-poetry 读侧：coverage/content/works） | ⚠ 这是 **Java 不是 agent**；agent 不在这个域名上 |
| `/agent/v1/**` | （预留）学生讲诗 agent `:8765` | location 已在 snippets 里注释预留；进程没起就别放开 |

### `studio.sspacee.com`（老师端）——写侧；vhost 在应用机，已放好

| 路径 | 打到哪 | 说明 |
|---|---|---|
| `/` | 应用机 nginx **读盘** `/home/web/webroot/poetry-studio` | Studio SPA（构建期 `VITE_AGENT_BFF_URL=/` → 同源相对）；发布用 web 用户 `pastudio` 别名 |
| `/api/poetry/v1/agent/**` | 反代 agent-bff `:8100`（**agent 服务**，同机回环） | **前缀就是它**：BFF `main.py:54` 与前端 `client.ts:40` 都写死 `/api/poetry/v1/agent`——**不存在 `/api/studio/v1` 这个前缀**；SSE 走 `proxy_buffering off` |
| `/api/poetry/v1/`（不带 agent） | **404**（vhost 里显式 `location /api/ { return 404; }`） | 学生端读面不搬到这个域，防写侧绕网关 |
| `/api/student/`、`/vvv/` | **404** | 与本域名无关 |

**已经成立**：③ vhost（HTTP 版已生效并实测：登录 200、SPA 回退 200、其它 `/api/` 404）；
④ agent-bff 只绑 `127.0.0.1:8100`。**还缺两样，都在你那边**：
① DNS A 记录 → `64.32.22.150`；② 证书（命令在 §7 待办 ②）。
⚠ 原计划的「来源白名单」这一版没做——审阅台只有账号密码这道门，收紧见 §7 待办 ⑤。

### `api.sspacee.com`（别名）——与旧名同一路由

| 路径 | 打到哪 |
|---|---|
| `/vvv/api/**`（poetry/student/game/roles） | 反代 jar `:8888`——与 `api.ok123find.top` 逐字节同一条 `vpn.conf`，只是 `server_name` 多这一个名 |

## 4. 进程落位（目标态一张表）

| 进程 | 端口 | 机器 | 绑定 | 谁能连 |
|---|---|---|---|---|
| `nginx`（jc/gpt/sspacee/**Studio**） | `80/443` | 应用机 | 全网卡 | 公网（Studio 待加白名单，见 §7） |
| `vvv-link` jar | `8888` | 应用机 | 现状全网卡→**收**：回环 + 网关 | 只有网关 nginx（和同机 mcp 走回环） |
| `agent-bff` | `8100` | 应用机 | **`127.0.0.1`**（已实测） | 只有同机 nginx 的 studio vhost |
| `poetry-domain-mcp` | `8101` | 应用机（与 bff/worker 同网） | **`127.0.0.1`** | 只有 bff/worker |
| `agent-worker` | `8102` | 应用机 | **`127.0.0.1`**，不对外 | 只有 mcp/bff |
| `deerflow-gateway` | `8001` | 未起（`DEERFLOW_ENABLED=false`） | — | — |
| redis | `6379` | 未起 | — | — |
| `student_agent`（讲诗） | `8765` | 未定（默认 `127.0.0.1`） | loopback | 只有网关同源反代；跨机先改 `STUDENT_AGENT_HOST` 且必须 `STUDENT_AGENT_AUTH=java` |
| MySQL | `6666` | 库机 | **收**：回环 + 应用机 | 只有 jar 与同机进程 |

依赖方向（只有这四条）：
`网关 → jar:8888`、**`应用机 nginx → bff:8100`（同机回环）**、`bff/mcp/worker 互相走回环`、
`mcp → jar:8888（回环）`、`jar → MySQL:6666`。
**worker 不出网、不碰 MySQL、不持模型密钥；agent 全程经 Java，永不直连库。**

## 5. 部署顺序（2026-11-28 修订：应用机侧已做完，剩下都在你那边）

已经做完并实测的（不用再执行）：

```bash
# 应用机（104），web 用户 —— agent 栈三进程，只绑回环
cd ~/webroot/poetry-agent-platform && ./scripts/deploy/process.sh status
#   mcp 127.0.0.1:8101 / worker 127.0.0.1:8102 / bff 127.0.0.1:8100，全部健康

# Studio SPA：已构建并发布到静态目录（nginx root 指这里）
ls ~/webroot/poetry-studio        # index.html + assets/

# 写通道两端令牌已对齐（Java config/application-prod.yml ↔ agent 栈 deploy/.env），
# 未登录打到 studio vhost 返回 AUTH_REQUIRED，登录返回 200 + session token。
```

剩下的，按顺序：

```bash
# ① DNS（你操作）：加这一条，注意指向应用机，不是网关
#    studio.sspacee.com  A  →  64.32.22.150
dig +short studio.sspacee.com     # 之后应返回 64.32.22.150
```

```bash
# ② 证书（应用机，DNS 生效后）：这台机 certbot 已在用，webroot 是 /var/www/letsencrypt
certbot certonly --webroot -w /var/www/letsencrypt -d studio.sspacee.com
# 签出来之后把 HTTPS vhost 启用（它已经在，只是 .disabled）：
mv /root/local/nginx-1.24.0/conf/server/studio-site-https.conf{.disabled,}
/root/local/nginx-1.24.0/sbin/nginx -t && /root/local/nginx-1.24.0/sbin/nginx -s reload
```

```bash
# ③ 学生端（网关 8.217）：poetry.sspacee.com 的 vhost + PWA 产物——这条还没做，
#    仍照原计划：读盘 /home/file/poetry/current/dist + 反代应用机 jar:8888
```

```bash
# ④ 验证（DNS + 证书都好了之后，在你自己机器上）
curl -sI https://studio.sspacee.com/ | head -3
curl -s https://studio.sspacee.com/api/poetry/v1/coverage   # 必须 404：读面不在这个域名
```

```bash
# ⑤ 收紧 studio：审阅台现在只有账号这道门。要么在 vhost 里加来源白名单
#    （把审阅人出口 IP 填进 allow / deny all），要么至少给它加 fail2ban。
```

```bash
# ⑥ 收端口（最后做；先加新规则再删旧的，防自锁）
#    应用机 :8888 → 只允许 8.217.122.83 + 回环；库机 :6666 → 只允许应用机 + 回环
#    ⚠ 这台机现在防火墙是全开的（ufw inactive、iptables 策略 ACCEPT），80/443 之外
#      还开着别的产品——动之前先看清楚谁在用。
```

## 6. 你贴的表，两处要改

| 你写的 | 实际 | 依据 |
|---|---|---|
| `studio.sspacee.com/api/studio/v1/** → agent服务` | **`/api/poetry/v1/agent/** → agent-bff`**。不存在 `/api/studio/v1` 这个前缀；照你写的配，SPA 发出的每个请求都 404 | BFF `main.py:54`、前端 `client.ts:40` 都写死 `/api/poetry/v1/agent` |
| `poetry.sspacee.com/api/poetry/v1/** → agent服务` | **→ Java jar**。这是 poetry 模块的读 API；agent 只在 studio 域名上，且只占 `/api/poetry/v1/agent/` 一条子前缀 | Java `@RequestMapping("/api/poetry/v1")`；snippets 里这条 location 反代 `vpn_server` |

其余三行都对：两个域名各自的前端在网关读盘、`/api/student/v1/**` → Java。

## 7. 应用机上现在长什么样（2026-11-28 部署实录）

| 位置 | 是什么 |
|---|---|
| `/home/web/work/agent-docs` | 源码克隆（`git pull` 就是取新代码） |
| `/home/web/webroot/poetry-agent-platform` | 部署目录：bff/mcp/worker 的进程 cwd；`.venv`、`.data/`（日志、pid、账号）、`content-agent/deploy/.env`（令牌，600，不入库）都在**这里**，发布永不覆盖 |
| `/home/web/webroot/poetry-studio` | Studio SPA 静态目录（nginx root） |
| `/root/local/nginx-1.24.0/conf/server/studio-site.conf` | studio HTTP vhost（**已生效**） |
| `…/studio-site-https.conf.disabled` | 同一条的 HTTPS 版；certbot 签出证书后改名成 `.conf` 即启用 |
| `/home/web/bin/publish-studio.sh` | Studio 前端构建+发布脚本 |
| `~/webroot/testserverV/config/application-prod.yml` | jar 侧的 `poetry.reviewToken / studioReviewerToken / agentInternalToken`，与 `.env` 里的值逐字节一致 |

更新发布就两条命令（web 用户登录，与 `jcstart`/`castart` 同一个套路，写在 `~/.bash_aliases`）：

```bash
pastart    # = cd ~/work/agent-docs && git pull --ff-only \
           #     && cd myproject/poetry-agent/ && ./scripts/deploy/publish.sh --deploy --restart
           # 复制提交里跟踪的文件 → uv sync → 重启 bff/mcp/worker。jar 不在它管里。
pastudio   # = PAP_STUDIO_SRC=… ~/bin/publish-studio.sh
           # npm ci + vite build（VITE_AGENT_BFF_URL=/）→ 换名切进 poetry-studio，nginx 不用 reload
```

jar 更新沿用现有的 `mboot`。Studio 账号（现在只有一个）：id `themass`，角色
`HISTORICAL_REVIEWER`，密码在 `docs/poetry/studio-reviewer-credentials.txt`（600，看完删）。
加/改账号（同名覆盖，改完**不用重启** bff）：

```bash
cd ~/webroot/poetry-agent-platform
.venv/bin/python -m agent_bff.users add \
  --file /home/web/webroot/poetry-agent-platform/.data/studio-auth/users.json \
  --id themass --role HISTORICAL_REVIEWER --name 审阅台
```
