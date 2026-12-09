# Keputusan

Setiap keputusan penting dicatat sebagai **Kartu Keputusan** setelah pemilik menyetujuinya. Yang terbaru di atas. Kartu tidak dihapus: jika keputusan berubah, buat kartu baru yang menyebut kartu lama.

## Format Kartu Keputusan

```markdown
### K-001 — [judul singkat]
**Tanggal:** YYYY-MM-DD · **Status:** Disetujui / Diganti oleh K-00X
**Masalahnya:** satu-dua kalimat, bebas jargon.
**Pilihan:**
1. [A]: penjelasan singkat + contoh konkret. Plus / minus.
2. [B]: ...
**Rekomendasi Claude:** [A], karena ...
**Keputusan pemilik:** [A]
**Mahal kalau diganti nanti?** Mudah / Sedang / Sulit, karena ...
**Dampak:** apa yang berubah di project.
```

---

### K-002 — Rencana fitur tertulis, verifikasi sendiri, dan review independen
**Tanggal:** 2026-12-10 · **Status:** Disetujui
**Masalahnya:** Rencana fitur hanya ada di chat dan hilang setelah sesi selesai. Pemilik menjadi orang pertama yang mencoba fitur, dan tidak ada pemeriksaan kedua atas bug atau keamanan sebelum hasil diserahkan.
**Pilihan:**
1. Adaptasi ide dari workflow JS Mastery (video "Build and Deploy a Full Stack Learning Platform", panduan AGENTS.md, dan repo `jsmastery-pro/skills`) ke skill kit sendiri: rencana fitur sebagai file dengan acceptance criteria bernomor, verifikasi sendiri per AC, dan skill `/review` dengan subagent berkonteks baru. Plus: tetap berbahasa Indonesia, tetap berpusat pada pemilik, struktur `context/` tidak berubah. Minus: kit harus dirawat sendiri.
2. Pasang 9 skill JS Mastery apa adanya. Plus: lengkap dan dirawat pihak lain. Minus: berbahasa Inggris dan ditujukan untuk engineer, tumpang tindih dengan skill kit, dan memakai struktur `docs/` serta `AGENTS.md` yang berbeda.
3. Tidak berubah. Plus: tidak ada kerja. Minus: celah di atas tetap ada.
**Rekomendasi Claude:** Pilihan 1, karena kit sudah sejalan dengan pendekatan itu dan hanya perlu menambal celahnya.
**Keputusan pemilik:** Pilihan 1, dikerjakan dua tahap. Tahap 1 (ini): rencana tertulis, acceptance criteria, `/review`, verifikasi sendiri. Tahap 2 (berikutnya): batas dan jebakan di `CLAUDE.md`, status keputusan Asumsi, Agent Skills resmi per tool, kebersihan sesi.
**Mahal kalau diganti nanti?** Mudah, karena berupa dokumen dan skill; project lama tetap jalan tanpa file rencana.
**Dampak:** folder baru `context/features/` (dengan `_template.md`) dan `context/reviews/`; skill baru `/review`; `/new-feature`, `/start-session`, `/end-session`, `/audit`, `CLAUDE.md`, `testing.md`, `PLAYBOOK.md`, dan `README.md` disesuaikan.

### K-001 — Paket backend tidak terikat ke Supabase
**Tanggal:** 2026-12-08 · **Status:** Disetujui
**Masalahnya:** Paket untuk aplikasi dengan database bernama `nextjs-supabase`, seolah setiap project wajib memakai Supabase. Padahal untuk aplikasi pribadi, pemilik sudah punya server Unraid, dan sering kali backend yang lebih sederhana sudah cukup.
**Pilihan:**
1. Paket umum `web-fullstack`: backend dipilih per project (SQLite, PostgreSQL, Supabase self-hosted, atau cloud). Plus: fleksibel, tidak ada kerumitan berlebih. Minus: aturan khusus teknologi baru ditulis setelah dipilih.
2. Tetap `nextjs-supabase`. Plus: aturan sudah spesifik sejak awal. Minus: memaksa satu vendor yang berat (belasan container) untuk aplikasi kecil.
**Rekomendasi Claude:** Pilihan 1, karena project pribadi di Unraid umumnya cukup dengan SQLite atau PostgreSQL.
**Keputusan pemilik:** Pilihan 1
**Mahal kalau diganti nanti?** Mudah, karena baru berupa dokumentasi; belum ada project yang memakai paket ini.
**Dampak:** `packs/nextjs-supabase/` diganti nama menjadi `packs/web-fullstack/`; README paket ditulis ulang tanpa vendor tertentu; untuk aplikasi pribadi, pilihan awalnya self-host di Unraid lewat Docker.
