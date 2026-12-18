# Form pendaftaran HD Star (desain baru)

Halaman ini adalah form di **https://daftarsiswahd.pilarmas.online/**. Kode aslinya tidak ada di GitHub, jadi versi live disalin ke sini (commit pertama), lalu desainnya diperbarui (commit kedua).

## Yang berubah
- Gaya disamakan dengan landing page HD Star (`HDStar/`): font Poppins, navy `#1E2F6B`, oranye `#F7941D`, toska `#1FB5C9`, bintang berkelip, gelombang, balon "Hello!".
- Logo tampil besar tanpa kotak putih, dengan cahaya lembut dan gerakan naik-turun pelan. Favicon baru memakai bintang oranye.
- Penanda langkah bernomor, pilihan jenjang berikon warna, tombol oranye bulat, kotak kode pendaftaran navy-emas.
- Ringkasan di langkah 3 ikut terisi saat nama orang tua dan nomor WA diketik (sebelumnya tampil "-").

## Yang **tidak** berubah
Semua isian, nama field, validasi, alamat kirim (`/kirim`), isi data yang dikirim, dan tautan WhatsApp sama persis.

## Memasang
Ganti HTML yang sekarang disajikan di `daftarsiswahd.pilarmas.online` dengan `index.html` ini. Logo tetap diambil dari alamat `/logo` seperti sebelumnya. `logo.webp`/`logo.png` (640 px, latar transparan) disediakan kalau logo di server mau diganti dengan versi yang lebih tajam.
