#!/usr/bin/env bash
# poetry.sspacee.com / api-poetry.sspacee.com / agent-poetry.sspacee.com 的正式证书
# （Let's Encrypt，每域一张，与 sspacee.com / jc.sspacee.com / studio.sspacee.com 的每域一张惯例一致）。
#
# 2026-12-21 线上拓扑（生产机 152.53.81.134）：
#   - poetry.sspacee.com       -> 学生端站点根（nginx 直接读 /home/web/webroot/poetry-student-app）
#   - api-poetry.sspacee.com   -> Java vvv-link :8888（只反代 /api/poetry/v1/、/api/student/v1/）
#   - agent-poetry.sspacee.com -> poetry-agent :8020（只反代 /api/poetry/v1/agent/、/health/）
#
# 前置：
#   - 三条 A 记录都指向 152.53.81.134；
#   - 80 端口公网可达，且 /.well-known/acme-challenge/ 落到 /var/www/letsencrypt。
#     首次签发前不要把引用尚未存在证书的完整 vhost 放上去（nginx -t 会失败）；先放对应
#     域名的 80-only server 块，或临时 ACME vhost。步骤见 deploy/README.md 文首
#     「2026-12-21 线上实况」。
#
# 在生产机 152.53.81.134 上以 root 执行：
#   bash certbot-poetry-domains-sspacee.sh [你的邮箱@example.com]
# 不传邮箱时沿用 certbot 现有账号的注册方式（--register-unsafely-without-email）。
set -euo pipefail

EMAIL="${1:-}"
DOMAINS=(poetry.sspacee.com api-poetry.sspacee.com agent-poetry.sspacee.com)
WEBROOT=/var/www/letsencrypt
NGINX_BIN=/root/local/openresty/1.31.9.1/nginx/sbin/nginx
if [[ -n "$EMAIL" ]]; then
    ACCOUNT_ARGS=(-m "$EMAIL")
else
    ACCOUNT_ARGS=(--register-unsafely-without-email)
fi

if [[ $EUID -ne 0 ]]; then
    echo "请用 root 执行" >&2
    exit 1
fi

if ! command -v certbot >/dev/null 2>&1; then
    if command -v yum >/dev/null 2>&1; then
        yum install -y epel-release || true
        yum install -y certbot
    else
        apt-get update && apt-get install -y certbot
    fi
fi

mkdir -p "$WEBROOT"

for d in "${DOMAINS[@]}"; do
    if certbot certonly --webroot -w "$WEBROOT" -d "$d" \
        "${ACCOUNT_ARGS[@]}" --agree-tos --non-interactive --keep-until-expiring; then
        echo "OK  $d -> /etc/letsencrypt/live/$d/"
    else
        echo "FAIL $d —— DNS 未指向 152.53.81.134，或 80 端口 acme-challenge 没落到 $WEBROOT？" >&2
        exit 1
    fi
done

# 证书落地后：放完整 vhost 到
# /root/local/openresty/1.31.9.1/nginx/conf/server/：
#   - 25-poetry-student.conf       （deploy/nginx/poetry-student-sspacee.conf）
#   - 30-poetry-domains.conf       （deploy/nginx/poetry-domains-sspacee.conf）
#   - 26-poetry-studio-admin.conf  （deploy/nginx/poetry-studio-admin-sspacee.conf）
# 再测试并 reload。续期由 certbot timer 负责；deploy hook
# /etc/letsencrypt/renewal-hooks/deploy/openresty-reload.sh 会自动执行 nginx -t && nginx -s reload。
echo "全部签发完成（每域一张）。测试续期：certbot renew --dry-run"
echo "放完整 vhost 后："
echo "  $NGINX_BIN -t && $NGINX_BIN -s reload"
echo "验证："
echo "  curl -sI https://poetry.sspacee.com/ | head -3"
echo "  curl -s https://poetry.sspacee.com/api/student/v1/config"
echo "  curl -s https://api-poetry.sspacee.com/api/poetry/v1/coverage"
echo "  curl -s https://agent-poetry.sspacee.com/health/ready"
echo "  curl -sI https://studio.sspacee.com/admin/ | head -3"
