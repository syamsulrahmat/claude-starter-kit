# Keputusan tentang kit

Kartu Keputusan tentang starter kit itu sendiri. Formatnya sama dengan `context/decisions.md`. Yang terbaru di atas.

---

### K-006 — Aturan agent di `AGENTS.md`, `CLAUDE.md` hanya memuatnya
**Tanggal:** 2026-12-18 · **Status:** Disetujui ("ya, terapkan perubahan itu di kit, kemudian di project")
**Masalahnya:** Codex membaca `AGENTS.md`, tidak membaca `CLAUDE.md`. Dua file aturan yang disalin akan saling menyimpang, dan agent lain bisa melewatkan aturan penting.
**Pilihan:**
1. Dua file lengkap, disalin dan dijaga manual. Plus: tidak ada ketergantungan. Minus: mudah tidak sinkron.
2. `AGENTS.md` berisi seluruh aturan, `CLAUDE.md` hanya `@AGENTS.md` ditambah bagian khusus Claude (daftar skill). Plus: satu sumber. Minus: rujukan "bagian N" di skill harus diganti.
**Rekomendasi Claude:** 2.
**Keputusan pemilik:** 2.
**Mahal kalau diganti nanti?** Mudah, karena isinya dokumen. Rujukan "bagian N" tetap cocok karena nomor bagian dipertahankan.
**Dampak:**
- `AGENTS.md` baru (bagian 8 "Kerja lintas agent": branch, author, trailer `Agent:`, handoff). `CLAUDE.md` dipangkas menjadi `@AGENTS.md` dan daftar skill.
- Rujukan "`CLAUDE.md` bagian N" di skill dan `context/` diganti menjadi "`AGENTS.md` bagian N". Riwayat di `kit/reviews/` dan kartu lama tidak diubah.
- Paket `web-vite-react` membawa hook `commit-msg`, `scripts/check-agent-trailer.sh`, dan CI `agent-trailer.yml`. Folder `context/handoffs/` baru.

### K-005 — `/model-advisor` menyarankan tugas berikutnya, otomatis dari `/end-session`
**Tanggal:** 2026-12-15 · **Status:** Disetujui
**Masalahnya:** `/model-advisor` hanya membantu sebelum tugas dikerjakan. Sesudah tugas selesai, pemilik masih harus memutuskan sendiri tugas berikutnya, modelnya, dan perlu tidaknya sesi baru, padahal sesi yang terus dipakai untuk tugas lain memboroskan token.
**Pilihan:**
1. Mode lanjut di `model-advisor` (bagian 6), dipanggil otomatis oleh langkah laporan `/end-session`. Plus: pemilik tidak perlu ingat memanggil, satu baris di laporan akhir. Minus: dua skill harus dirawat serasi.
2. Mode lanjut hanya lewat `/model-advisor lanjut`. Plus: `/end-session` tidak berubah. Minus: mudah terlupa.
3. Tidak berubah. Minus: keputusan model dan sesi tetap tebakan.
**Rekomendasi Claude:** Pilihan 1, karena `/end-session` adalah titik yang sudah pasti dilewati dan di situ "berikutnya apa" ditetapkan.
**Keputusan pemilik:** Pilihan 1 (otomatis, dikerjakan di kit dulu, baru disalin ke project)
**Mahal kalau diganti nanti?** Mudah, karena hanya dua skill; project yang sudah menyalin perlu disalin ulang.
**Dampak:** `model-advisor` (bagian 6 dan petunjuk argumen), `end-session` langkah 5 (laporan jadi maksimal 7 baris). Penghematan token hanya perkiraan, tidak diukur.

### K-004 — Skill `/model-advisor` untuk memilih model per tugas
**Tanggal:** 2026-12-15 · **Status:** Disetujui
**Masalahnya:** Pemilik tidak punya pegangan untuk memilih model Claude yang cocok per tugas. Model terlalu kecil di tugas berisiko menghasilkan kesalahan mahal, sedangkan model terbesar di tugas rutin memboroskan biaya dan waktu.
**Pilihan:**
1. Skill `/model-advisor` yang hanya menyarankan: menilai tugas dengan 5 pertanyaan, mengecek daftar model terbaru dari sumber resmi, lalu memberi satu rekomendasi beserta trade-off. Plus: sejalan dengan skill lain, tidak mengubah pengaturan apa pun, tidak basi karena nama model dicek ulang. Minus: tabel pemetaan awal berasal dari penilaian, belum diukur.
2. Tabel model per tugas yang ditulis tetap di `CLAUDE.md`. Plus: tanpa skill baru. Minus: cepat basi saat daftar model berubah, dan tidak menimbang konteks tugas.
3. Tidak berubah. Plus: tidak ada kerja. Minus: pemilihan model tetap tebakan.
**Rekomendasi Claude:** Pilihan 1, karena saran bergantung pada tugas dan daftar model berubah-ubah.
**Keputusan pemilik:** Pilihan 1 (meminta skill dibuat dan K-004 ditambahkan ke PR yang sama)
**Mahal kalau diganti nanti?** Mudah, karena hanya satu skill dan tiga baris daftar.
**Dampak:** skill baru `.claude/skills/model-advisor/`; `README.md`, `CLAUDE.md` bagian 8, dan `PLAYBOOK.md` disesuaikan. Tabel pemetaan perlu ditinjau setelah beberapa kali dipakai.

### K-003 — Riwayat kit dipisah dari template
**Tanggal:** 2026-12-10 · **Status:** Disetujui
**Masalahnya:** Kartu Keputusan dan hasil review tentang kit tersimpan di `context/`, sehingga ikut tersalin ke setiap project baru seolah-olah milik project itu.
**Pilihan:**
1. Folder `kit/` khusus riwayat kit, yang dibuang `/start-project` di project baru. Plus: `context/` di template selalu bersih. Minus: GitHub menyalin seluruh isi template, jadi folder itu sempat ada di project baru sampai `/start-project` dijalankan.
2. Repo terpisah untuk riwayat kit. Plus: tidak pernah tersalin. Minus: satu repo lagi yang dirawat, dan riwayat jauh dari isinya.
3. Tidak berubah. Minus: setiap project baru mulai dengan keputusan milik orang lain.
**Rekomendasi Claude:** Pilihan 1, karena paling sederhana.
**Keputusan pemilik:** Pilihan 1
**Mahal kalau diganti nanti?** Mudah, karena hanya memindahkan dokumen.
**Dampak:** `kit/decisions.md` dan `kit/reviews/`; `context/decisions.md` di template kosong; `/start-project` membuang `kit/` dengan pengaman supaya tidak berjalan di repo kit sendiri; `/review` menulis ke `kit/reviews/` di repo ini.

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
**Tahap 2 (2026-12-10):** `CLAUDE.md` bagian 9 (batas, jangan dipakai, jebakan) dan 10 (jika ragu), status Asumsi, Agent Skills resmi di `library-docs.md`, aturan sesi baru di `PLAYBOOK.md`, dan langkah Kirim.
**Dampak:** folder baru `context/features/` (dengan `_template.md`); folder `context/reviews/` dibuat otomatis saat `/review` pertama kali dijalankan; skill baru `/review`; `/new-feature`, `/start-session`, `/end-session`, `/audit`, `CLAUDE.md`, `testing.md`, `PLAYBOOK.md`, dan `README.md` disesuaikan.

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
