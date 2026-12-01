#!/usr/bin/env bash
# game.sspacee.com（飞机对决页面域）的正式证书（Let's Encrypt，每域一张——
# 与 certbot-poetry-sspacee.sh 同款惯例；在**应用机**执行，别在网关跑——
# 网关 api.sspacee.com 那张 SAN 证书与这张分家，见 deploy/README.md）。
#
# 前提（2026-12-02 均已成立）：
#   - game.sspacee.com A → 64.32.22.150（应用机；用户定案**不改**）
#   - 应用机 :80 公网可达（实测 nginx/1.24.0 有响应）
# 在应用机上以 root 执行：
#   bash certbot-game-sspacee.sh 你的邮箱@example.com
set -euo pipefail

EMAIL="${1:?用法: $0 你的邮箱}"
DOMAINS=(game.sspacee.com)
WEBROOT=/var/www/letsencrypt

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
        -m "$EMAIL" --agree-tos --non-interactive; then
        echo "OK  $d -> /etc/letsencrypt/live/$d/"
    else
        echo "FAIL $d —— DNS 未生效或未指向本机（64.32.22.150 / 104.160.191.87）？" >&2
        exit 1
    fi
done

# 证书落地后：放 game-sspacee.conf / game-routes-sspacee.conf 到 conf/server/，再
# reload（该机 nginx 不在 PATH，用绝对路径）：
echo "签发完成。测试续期：certbot renew --dry-run"
echo "放 vhost 后："
echo "  /root/local/nginx-1.24.0/sbin/nginx -t && /root/local/nginx-1.24.0/sbin/nginx -s reload"
echo "验证：curl -I https://game.sspacee.com/"
