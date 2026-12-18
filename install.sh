#!/usr/bin/env bash
# CEK SAJA: tidak mengubah apa pun di VPS.
# VPS ini sudah punya web server lain di port 80/443, jadi pemasangan /FormDaftar
# harus lewat web server/proxy yang sudah ada. Kirim hasil skrip ini ke Claude.
echo "== Port 80/443 dipakai oleh:"; ss -ltnp 2>/dev/null | grep -E ':(80|443)\s'
echo; echo "== Container Docker:"; docker ps --format '{{.Names}}\t{{.Image}}\t{{.Ports}}' 2>/dev/null
echo; echo "== Layanan web yang aktif:"; systemctl list-units --type=service --state=running --no-legend 2>/dev/null | grep -Ei 'nginx|apache|httpd|caddy|traefik|haproxy|openresty|lsws|litespeed'
echo; echo "== Panel hosting:"; ls -d /usr/local/cpanel /usr/local/CyberCP /usr/local/hestia /usr/local/vesta /www/server/panel /opt/easypanel /etc/coolify /data/coolify 2>/dev/null
echo; echo "== DNS hdjunior.online:"; getent ahosts hdjunior.online | head -3
echo; echo "== Respons hdjunior.online saat ini:"; curl -sI -m 8 http://hdjunior.online/ | head -5
