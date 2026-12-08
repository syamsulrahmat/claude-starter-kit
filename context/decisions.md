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
