# Paket: web-fullstack (ringkasan)

## Ringkasan
Untuk aplikasi web yang punya **server sendiri**: menyimpan data, login pengguna, atau upload file. Contoh: sistem kasir, booking, portal klien, dashboard data, alat pribadi yang datanya harus tersimpan.

Paket ini **tidak terikat ke vendor tertentu**. Teknologi backend dipilih per project lewat Kartu Keputusan (`/decide`) saat `/start-project`.

## Pilihan backend

Untuk aplikasi pribadi, pilihan awal adalah **self-host di server Unraid lewat Docker**. Pilih yang paling sederhana yang memenuhi kebutuhan:

| Kebutuhan | Pilihan | Plus | Minus |
| :--- | :--- | :--- | :--- |
| Satu pengguna, data kecil | **SQLite** (database dalam satu file) | Paling ringan, tanpa server database, backup cukup salin file | Kurang cocok untuk banyak pengguna yang menulis bersamaan |
| Data besar, atau dipakai bersama beberapa aplikasi | **PostgreSQL** di Docker | Standar industri, tersedia sebagai template Unraid | Satu container lagi yang perlu dirawat |
| Banyak pengguna dengan login, upload file, update langsung di layar | **Platform backend lengkap** (misalnya Supabase self-hosted) | Login, storage, dan realtime sudah tersedia | Belasan container, lebih berat dirawat |
| Pengguna di luar jaringan rumah/kantor, tanpa mau merawat server | **Layanan cloud terkelola** | Tidak perlu urus server | Biaya bulanan, data di pihak ketiga |

Framework aplikasi (misalnya Next.js) juga diputuskan di Kartu Keputusan yang sama.

## Aturan yang berlaku apa pun pilihannya
- **Backup terjadwal** dan sudah pernah dicoba dipulihkan. Di self-host, ini tanggung jawab kita sendiri.
- **Perubahan struktur database lewat migration**: file perubahan berurutan yang tercatat di Git, sehingga bisa diulang di setiap environment.
- **Rahasia (password database, API key) hanya di `.env`**, tidak di kode dan tidak di-commit.
- **Pembatasan akses data per pengguna** bila ada lebih dari satu pengguna (misalnya RLS (Row Level Security) bila memakai PostgreSQL atau Supabase).

## Status
Paket ini baru berisi ringkasan. Saat project pertama dengan paket ini dimulai, Claude akan:
1. menambahkan aturan khusus teknologi yang dipilih ke `context/` (bila memilih Supabase, standarnya bisa diadaptasi dari **[claude-context-kit](https://github.com/Asdarsaid377/claude-context-kit)**),
2. menambahkan `settings.json` yang memblokir perintah database berbahaya,
3. menambahkan pemeriksa otomatis yang setara dengan paket `web-vite-react`.
