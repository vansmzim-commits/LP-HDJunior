# Landing page HD Junior

Halaman pendaftaran trial class HD Junior (Januari 2027): **https://hdjunior.online/FormDaftar**

Halaman statis (HTML + gambar WebP), tanpa build dan backend. Tombol "Daftar" mengarah ke formulir pendaftaran n8n; tombol WhatsApp ke admin (0858-9221-9991).

```
FormDaftar/
  index.html      halaman utama
  *.webp          foto dan logo
  favicon.png     ikon tab
  og.jpg          gambar pratinjau saat link dibagikan
```

## Cara terpasang di VPS

- Kode: `/var/www/hdjunior.online` (clone repo ini).
- Web server: **Caddy** (`/etc/caddy/Caddyfile`), yang juga melayani aplikasi lain. Jangan pasang Nginx.
- Di blok `hdjunior.online`, sebelum `reverse_proxy 127.0.0.1:3300`:

```caddy
hdjunior.online {
        redir /FormDaftar /FormDaftar/ 308
        handle_path /FormDaftar/* {
                root * /var/www/hdjunior.online/FormDaftar
                file_server
        }
        # ... konfigurasi lama (encode, request_body, reverse_proxy 127.0.0.1:3300) tetap
}
```

Hanya `/FormDaftar` yang dilayani dari folder ini; path lain tetap ke aplikasi hdjunior-app (port 3300). Backup sebelum perubahan: `/etc/caddy/Caddyfile.bak-formdaftar`.

Setiap mengubah Caddyfile:

```bash
caddy validate --config /etc/caddy/Caddyfile --adapter caddyfile && systemctl reload caddy
```

## Update halaman

```bash
git config --global --add safe.directory /var/www/hdjunior.online   # sekali saja
git -C /var/www/hdjunior.online pull
```

Tidak perlu reload Caddy untuk perubahan isi halaman.

## Mengganti nomor WhatsApp

Cari `6285892219991` dan `0858-9221-9991` di `FormDaftar/index.html`.

---

# Landing page HD Star Course

Halaman HD Star Course (Kids Class & Teens Class): **https://hdstar.pilarmas.online/LP**

Folder `HDStar/` (HTML + gambar WebP, tanpa build). Tombol "Daftar" ke formulir https://daftarsiswahd.pilarmas.online/; tombol WhatsApp ke admin HD Star (0811-9782-025). Nomor WA, link formulir, dan Instagram diatur di blok `GANTI DI SINI` di bagian bawah `HDStar/index.html`. Jadwal dan biaya ada di bagian `#biaya`.

## Cara pasang di VPS (Caddy)

Kode sudah ada di `/var/www/hdjunior.online` (repo yang sama), jadi cukup `git pull`. Lalu **tambahkan** blok baru di `/etc/caddy/Caddyfile` (jangan ubah blok lain). Backup dulu:

```bash
cp /etc/caddy/Caddyfile /etc/caddy/Caddyfile.bak-hdstar
```

Kalau `hdstar.pilarmas.online` belum punya blok sama sekali:

```caddy
hdstar.pilarmas.online {
        encode gzip zstd
        redir /LP /LP/ 308
        handle_path /LP/* {
                root * /var/www/hdjunior.online/HDStar
                file_server
        }
}
```

Kalau domain itu sudah punya blok (misalnya untuk aplikasi lain), cukup sisipkan baris `redir` dan `handle_path /LP/*` di atas `reverse_proxy` yang sudah ada.

DNS `hdstar.pilarmas.online` harus mengarah ke IP VPS supaya Caddy bisa membuat sertifikat HTTPS. Lalu:

```bash
caddy validate --config /etc/caddy/Caddyfile --adapter caddyfile && systemctl reload caddy
```
