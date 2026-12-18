# Landing page HD Junior

Halaman pendaftaran trial class HD Junior (Januari 2027), untuk `https://hdjunior.online/FormDaftar`.

Halaman statis: HTML, gambar WebP, tanpa build dan tanpa backend. Formulir menyusun pesan lalu membuka WhatsApp admin (0858-9221-9991).

## Isi

```
FormDaftar/
  index.html      halaman utama
  *.webp          foto dan logo
  favicon.png     ikon tab
  og.jpg          gambar pratinjau saat link dibagikan (WhatsApp, Facebook)
```

## Pasang di VPS

VPS sudah menjalankan web server lain di port 80/443. Jangan pasang Nginx baru. `/FormDaftar` ditambahkan lewat web server/proxy yang sudah ada.
`install.sh` sekarang hanya mengecek (tidak mengubah apa pun): `sudo bash install.sh`.

## Contoh konfigurasi jika web server-nya Nginx

```bash
sudo mkdir -p /var/www/hdjunior.online
cd /var/www/hdjunior.online
sudo git clone https://github.com/vansmzim-commits/LP-HDJunior.git .
```

Blok server Nginx:

```nginx
server {
    server_name hdjunior.online www.hdjunior.online;
    root /var/www/hdjunior.online;
    index index.html;

    # /FormDaftar -> /FormDaftar/ agar gambar (path relatif) terbaca
    location = /FormDaftar { return 301 /FormDaftar/; }

    location /FormDaftar/ {
        try_files $uri $uri/ /FormDaftar/index.html;
    }

    location ~* \.(webp|png|jpg)$ {
        expires 30d;
        add_header Cache-Control "public";
    }

    # jangan sajikan folder .git
    location ~ /\.git { deny all; }
}
```

Lalu:

```bash
sudo nginx -t && sudo systemctl reload nginx
sudo certbot --nginx -d hdjunior.online -d www.hdjunior.online   # HTTPS
```

## Update halaman

```bash
cd /var/www/hdjunior.online && sudo git pull
```

## Mengganti nomor WhatsApp

Cari `6285892219991` dan `0858-9221-9991` di `FormDaftar/index.html`, ganti semuanya. Nomor juga tercetak di gambar `banner.webp`.
