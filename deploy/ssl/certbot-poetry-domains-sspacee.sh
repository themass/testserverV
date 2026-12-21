#!/usr/bin/env bash
# api-poetry.sspacee.com / agent-poetry.sspacee.com 的正式证书（Let's Encrypt，每域一张，
# 与 sspacee.com / jc.sspacee.com / studio.sspacee.com 的每域一张惯例一致）。
#
# 2026-12-21 重新启用：2026-11-24 曾取消这两个域名（旧记录保留在 deploy/README.md 历史区），
# 现按用户要求在生产机 152.53.81.134 上线：
#   - api-poetry.sspacee.com   -> Java vvv-link :8888（只反代 /api/poetry/v1/、/api/student/v1/）
#   - agent-poetry.sspacee.com -> poetry-agent :8020（只反代 /api/poetry/v1/agent/、/health/）
#
# 前置：
#   - 两条 A 记录都指向 152.53.81.134；
#   - 80 端口公网可达，且 /.well-known/acme-challenge/ 落到 /var/www/letsencrypt。
#     首次签发前不要把引用尚未存在证书的完整 vhost 放上去（nginx -t 会失败）；先放两个
#     80-only server 块，或临时 ACME vhost。步骤见 deploy/README.md 文首「2026-12-21 线上实况」。
#
# 在生产机 152.53.81.134 上以 root 执行：
#   bash certbot-poetry-domains-sspacee.sh 你的邮箱@example.com
set -euo pipefail

EMAIL="${1:?用法: $0 你的邮箱}"
DOMAINS=(api-poetry.sspacee.com agent-poetry.sspacee.com)
WEBROOT=/var/www/letsencrypt
NGINX_BIN=/root/local/openresty/1.31.9.1/nginx/sbin/nginx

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
        -m "$EMAIL" --agree-tos --non-interactive --keep-until-expiring; then
        echo "OK  $d -> /etc/letsencrypt/live/$d/"
    else
        echo "FAIL $d —— DNS 未指向 152.53.81.134，或 80 端口 acme-challenge 没落到 $WEBROOT？" >&2
        exit 1
    fi
done

# 证书落地后：放完整 deploy/nginx/poetry-domains-sspacee.conf 到
# /root/local/openresty/1.31.9.1/nginx/conf/server/30-poetry-domains.conf，再测试并 reload。
# 续期由 certbot timer 负责；deploy hook /etc/letsencrypt/renewal-hooks/deploy/openresty-reload.sh
# 会自动执行 nginx -t && nginx -s reload。
echo "全部签发完成（每域一张）。测试续期：certbot renew --dry-run"
echo "放完整 vhost 后："
echo "  $NGINX_BIN -t && $NGINX_BIN -s reload"
echo "验证："
echo "  curl -s https://api-poetry.sspacee.com/api/poetry/v1/coverage"
echo "  curl -s https://api-poetry.sspacee.com/api/student/v1/config"
echo "  curl -s https://agent-poetry.sspacee.com/health/ready"
