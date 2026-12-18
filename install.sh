#!/usr/bin/env bash
# Pasang landing page HD Junior di VPS Ubuntu/Debian.
# Hasil: https://hdjunior.online/FormDaftar
# Pakai: sudo bash install.sh   (bisa dijalankan ulang untuk update)
set -euo pipefail

DOMAIN="hdjunior.online"
REPO="https://github.com/vansmzim-commits/LP-HDJunior.git"
WEBROOT="/var/www/${DOMAIN}"
SITE="/etc/nginx/sites-available/${DOMAIN}"

if [ "$(id -u)" -ne 0 ]; then echo "Jalankan dengan sudo: sudo bash install.sh"; exit 1; fi

echo "== 1. Pasang paket: nginx, git, certbot"
apt-get update -y
apt-get install -y nginx git certbot python3-certbot-nginx

echo "== 2. Ambil kode dari GitHub ke ${WEBROOT}"
if [ -d "${WEBROOT}/.git" ]; then
  git -C "${WEBROOT}" pull --ff-only
else
  mkdir -p "${WEBROOT}"
  git clone --depth 1 "${REPO}" "${WEBROOT}"
fi
chown -R www-data:www-data "${WEBROOT}"

echo "== 3. Konfigurasi Nginx"
if [ -f "${SITE}" ]; then
  if grep -q "LP-HDJunior" "${SITE}"; then
    echo "Konfigurasi ${SITE} sudah ada dari pemasangan sebelumnya, tidak diubah."
  else
    echo "PERHATIAN: ${SITE} sudah ada dan bukan buatan skrip ini. Tidak saya timpa."
    echo "Tambahkan blok 'location' dari README.md ke file itu secara manual, lalu: nginx -t && systemctl reload nginx"
  fi
else
  cat > "${SITE}" <<NGINX
# LP-HDJunior (dibuat oleh install.sh)
server {
    listen 80;
    listen [::]:80;
    server_name ${DOMAIN} www.${DOMAIN};
    root ${WEBROOT};
    index index.html;

    location = / { return 302 /FormDaftar/; }
    location = /FormDaftar { return 301 /FormDaftar/; }
    location /FormDaftar/ { try_files \$uri \$uri/ /FormDaftar/index.html; }

    location ~* \.(webp|png|jpg)\$ { expires 30d; add_header Cache-Control "public"; }
    location ~ /\.git { deny all; }
    location ~ \.(sh|md)\$ { deny all; }
}
NGINX
  ln -sf "${SITE}" "/etc/nginx/sites-enabled/${DOMAIN}"
fi
nginx -t
systemctl reload nginx

echo "== 4. Firewall (kalau ufw aktif)"
if command -v ufw >/dev/null && ufw status | grep -q "Status: active"; then
  ufw allow 'Nginx Full'
fi

echo "== 5. HTTPS dengan Let's Encrypt"
if [ -d "/etc/letsencrypt/live/${DOMAIN}" ]; then
  echo "Sertifikat sudah ada, lewati."
else
  echo "Pastikan DNS ${DOMAIN} dan www.${DOMAIN} sudah mengarah ke IP VPS ini."
  certbot --nginx -d "${DOMAIN}" -d "www.${DOMAIN}" --redirect || {
    echo "Certbot gagal. Biasanya karena DNS belum mengarah ke VPS. Situs tetap jalan di http://${DOMAIN}/FormDaftar/"
    echo "Setelah DNS benar, jalankan: sudo certbot --nginx -d ${DOMAIN} -d www.${DOMAIN} --redirect"
  }
fi

echo
echo "Selesai. Buka: https://${DOMAIN}/FormDaftar"
echo "Update nanti cukup: sudo git -C ${WEBROOT} pull"
