# 唐诗的 agent（2026-11-24；入口现状更新 2026-12-21）

> 唐诗这条线只有**两个** agent：一个产内容（草稿），一个在学生端讲诗。
> 别的 agent（陪伴、简历产品里的、浏览器扩展里的）跑在同一批机器上，但**不是唐诗的服务**，
> 不在本架构内——它们的路由、上游、域名不由唐诗的文档规定。此前这份文档把它们列进来过，
> 已删除。架构主体见 [`network-architecture.md`](network-architecture.md)；
> **2026-12-21 生产现状**（单机 `152.53.81.134`，详见 [`deploy/README.md`](../../deploy/README.md) 文首）：
> 内容端 Studio 在 `https://studio.sspacee.com/admin/`，学生端在 `https://poetry.sspacee.com/`；
> Studio 的 API 前缀仍是 `/api/poetry/v1/agent/**`——**不存在 `/api/studio/v1`**，别按想象配。
> 下方 2026-11 的网关/应用机方案属于历史。

## 1. 内容生产 agent（Poetry Studio 那一支）

进程与端口（`content-agent/deploy/compose.yaml`，**只在开发机跑**）：

| 服务 | 端口 | 网络 | 出网 |
|---|---|---|---|
| `agent-bff` | `:8100`（只发布到 `127.0.0.1`） | internal + egress | 是（Java Poetry API） |
| `agent-worker` | `:8102` | **仅 internal** | **否**（compose 里 `internal: true` 那张网没有默认路由） |
| `poetry-domain-mcp` | `:8101` | internal + egress | 是（Java API）；**故意不发布端口** |
| `deerflow-gateway` | `:8001` | internal + egress | 是（模型网关） |
| `redis` | — | 仅 internal | 否 |

线上状态：**没有部署**。两个公网 IP 上 `8100 / 8101 / 8102 / 8001` 实测全部连不上。

入口定案（**2026-11-26 修订**）：这一支的 Web 入口 **Poetry Studio 审阅台**给用户拍板的
`studio.sspacee.com`（单独域名走网关），vhost 与路由见 `deploy/nginx/studio.sspacee.conf` +
`deploy/nginx/snippets-studio-routes.conf`。**推翻的是「不给域名」，不是「不设边界」**——
下面四条不全部成立就继续用 SSH 隧道（snippets 里的来源白名单按 `deny all;` 发布，
不填 `allow` 谁都进不去，包括你）：

1. DNS：`studio.sspacee.com` **尚无 A 记录**（2026-11-26 实测 dig 空）→ 加 `8.217.122.83`；
2. 证书：先重签把该名带进 SAN（`certbot.sh` 的 `DOMAINS` 已加；现网另有
   `api.ok124find.top`/`book.ok123find.top` 两个别人的名必须一起带上）；
3. 来源：nginx `allow` 审阅人出口 IP，其余 403——**这一道不能拿「BFF 要登录」代替**；
4. 进程：`agent-bff` 只绑 `127.0.0.1:8100`，公网只能经这个 vhost 进；上游按定案与
   `poetry-domain-mcp` 同机（唯一 Java 出入口，别拆到第三台）。

写边界本身没变：它只能通过 Java 的 DRAFT 通道写，人审是唯一出路；
Java 的 `studio`/`review`/`agent-orchestration` 三组路由**不对公网直开**
（公网只到 BFF 的 `/api/poetry/v1/agent/**`，再经 mcp 内部拨 Java）。
另：`agent-poetry.sspacee.com` 曾在 2026-11-24 被列入取消名单；**2026-12-21 已重新启用**
为只暴露 agent API 的独立域名（`/api/poetry/v1/agent/`、`/health/`，生产机 `152.53.81.134`，
见 `deploy/README.md` 文首）。它仍与 `studio.sspacee.com` 是不同的 vhost，内部 `/_bridge`、
`/_worker` 不对外。

它调 Java 用的路由（实测存在的形状，`PoetryAgentController` / `PoetryStudioRead/WriteController`）：

```
GET  /api/poetry/v1/works/{id}/snapshot                 只读上下文
GET  /api/poetry/v1/works/{id}/integrity-gap-report     缺口报告
POST /api/poetry/v1/draft/proposals                     产 DRAFT 候选（唯一写口）
POST /api/poetry/v1/draft/proposals/{id}/reviews        人复核
POST /api/poetry/v1/draft/proposals/{id}/apply          人批准后才落库
POST /api/poetry/v1/works/{id}/compile-requests         请求编译 bundle
```

令牌切分（compose 注释即权威）：`worker` **不持** `POETRY_DOMAIN_REVIEW_TOKEN`——
agent 不能批准自己的提案。Java 侧对应 `poetry.agentInternalToken` /
`poetry.studioReviewerToken`，头名 `X-Poetry-Agent-Internal-Token` /
`X-Poetry-Studio-Reviewer-Token`。实测未配令牌时 Java 明确关闭：`snapshot` → `403 REJECTED
agent domain API disabled`。

## 2. 学生端讲诗 agent（`student_agent`）

FastAPI，默认 `127.0.0.1:8765`，**只有两条路由**：`GET /agent/v1/health`、`POST /agent/v1/turn`。
线上状态：**没有进程**（`:8765` 实测连不上）。

入口定案：**只作为 `poetry.sspacee.com` 同源的一条路径** `/agent/v1/**`，不单独开域。
前端 `platform.js` 的 `agentBase` 默认就是 `/agent/v1`，同源即零改动。
nginx 那段 location 在 `deploy/nginx/snippets-poetry-routes.conf` 里预留成注释，放开时有两个坑：

1. `:8765` 默认绑 loopback——跨机反代要先改 `STUDENT_AGENT_HOST`；
2. 绑了非 loopback 而 `STUDENT_AGENT_AUTH` 不是 `java` 时，它**自己拒绝启动**
   （`config.py` 里的断言），不是静默裸奔。这条设计是对的，别绕过。

它与内容底座的关系是**只读已发布**：没有任何写底座能力、不读 DRAFT、只消费编译好的
Scene Bundle。Java 侧的 `student.agentEnabled` 只是**告诉 App 要不要试**这条通路
（实测它只进 `Config` 的一个布尔字段），不代表 Java 会代理 agent——别指望它做鉴权。

## 为什么两条通路不一样

内容生产 agent 的产物会进底座，所以它离公网越远越好；讲诗 agent 的产物只进一个学生的屏幕,
所以它跟页面同源、走 PWA 那一个域名就够。两者的共同点只有一条：**都不直接碰 MySQL**——
读和写都经过 Java，发布闸门因此对两个 agent 同时生效。
