# Form pendaftaran HD Junior (desain baru)

Form ini ada di **https://n8n.pilarmas.online/webhook/form/hdjunior** (tombol Daftar di hdjunior.online/FormDaftar). Kode aslinya ada di workflow n8n, jadi versi live disalin ke sini (commit pertama), lalu desainnya diperbarui (commit kedua).

## Yang berubah
- Gaya mengikuti landing page HD Junior (`FormDaftar/`): latar kuning cerah dengan sinar berputar, font Fredoka + Nunito, tombol pink bulat bergaya 3D, gelombang, bintang berkelip.
- Logo transparan (tanpa kotak putih), lebih besar, dengan cahaya putih lembut dan gerakan naik-turun. Logo ditanam langsung di HTML.
- Penanda langkah bernomor berwarna, pilihan berbentuk kartu, strip pelangi di atas kartu, kotak kode pendaftaran navy-kuning.

## Yang **tidak** berubah
Semua isian, validasi, alamat kirim (`/webhook/form/hdjunior/kirim`), isi data yang dikirim, dan tautan WhatsApp. Kode JavaScript sama persis dengan versi live.

## Cara terpasang
Caddy di blok `n8n.pilarmas.online` menyajikan file ini hanya untuk `GET /webhook/form/hdjunior`. Pengiriman data dan semua alamat n8n lain tetap ke n8n. Clone repo ada di `/var/www/hdstar-form` (dipakai juga oleh form HD Star). Update: `git -C /var/www/hdstar-form pull`.
