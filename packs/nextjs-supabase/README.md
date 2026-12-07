# Paket: nextjs-supabase (ringkasan)

## Penjelasan awam
Untuk aplikasi web yang membutuhkan **login pengguna dan database**: kasir, booking, portal klien, dashboard data.

| Teknologi | Apa itu |
| :--- | :--- |
| **Next.js** | Kerangka aplikasi web berbasis React yang juga punya "dapur" (server), sehingga halaman bisa mengambil data dengan aman. |
| **Supabase** | Layanan siap pakai yang berisi database (gudang data), sistem login, dan penyimpanan file. Bisa dipasang sendiri (*self-hosted*), misalnya di Unraid. *Analogi:* NAS untuk data aplikasi, lengkap dengan satpam yang mengecek siapa boleh membuka apa. |
| **RLS (Row Level Security)** | Aturan di database yang memastikan setiap pengguna hanya bisa melihat datanya sendiri. Wajib. |
| **Migration** | File berisi perubahan struktur database yang dicatat berurutan. *Analogi:* riwayat versi untuk struktur database. |

## Status
Paket ini belum lengkap. Standar lengkap Next.js + Supabase self-hosted (RLS, migration, client `@supabase/ssr`, perbedaan cloud vs self-hosted, slash command `/db-change`) tersedia di
**[claude-context-kit](https://github.com/Asdarsaid377/claude-context-kit)** (`context/supabase-standards.md`, `context/code-standards.md`, `.claude/commands/db-change.md`).

Saat project pertama dengan stack ini dimulai, Claude akan:
1. mengadaptasi standar tersebut ke format paket ini (bahasa awam, skill `db-change`, `settings.json` yang memblokir perintah database berbahaya),
2. menambahkan pemeriksa otomatis yang setara dengan paket `web-vite-react`.
