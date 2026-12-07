# Paket: nextjs-supabase (ringkasan)

## Ringkasan
Untuk aplikasi web dengan autentikasi pengguna dan database: sistem kasir, booking, portal klien, dashboard data.

| Teknologi | Peran |
| :--- | :--- |
| **Next.js** | Framework React full-stack: rendering di server, routing, dan API dalam satu codebase. |
| **Supabase** | Platform backend open-source (PostgreSQL, autentikasi, storage, realtime). Bisa dipakai sebagai layanan cloud atau self-hosted. |
| **RLS (Row Level Security)** | Kebijakan akses di level database yang membatasi setiap pengguna hanya ke datanya sendiri. Wajib di setiap tabel. |
| **Migration** | Perubahan skema database dalam file berurutan yang tercatat di Git, sehingga bisa direproduksi di setiap environment. |

## Status
Paket ini belum lengkap. Standar lengkap Next.js + Supabase self-hosted (RLS, migration, client `@supabase/ssr`, perbedaan cloud vs self-hosted, slash command `/db-change`) tersedia di
**[claude-context-kit](https://github.com/Asdarsaid377/claude-context-kit)** (`context/supabase-standards.md`, `context/code-standards.md`, `.claude/commands/db-change.md`).

Saat project pertama dengan stack ini dimulai, Claude akan:
1. mengadaptasi standar tersebut ke format paket ini (ringkasan stakeholder, skill `db-change`, `settings.json` yang memblokir perintah database berbahaya),
2. menambahkan pemeriksa otomatis yang setara dengan paket `web-vite-react`.
