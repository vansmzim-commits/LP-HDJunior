# Landing page HD Junior

Halaman pendaftaran trial class HD Junior (Januari 2027): **https://hdjunior.online/FormDaftar**

Halaman statis (HTML + gambar WebP), tanpa build dan backend. Formulir menyusun pesan lalu membuka WhatsApp admin (0858-9221-9991).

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

Cari `6285892219991` dan `0858-9221-9991` di `FormDaftar/index.html`. Nomor juga tercetak di gambar `banner.webp`.
