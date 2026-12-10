# Review: feat/feature-plan-verify-review, 2026-12-10

**Cakupan:** 13 file, branch terhadap main (`git diff fd956e7 3b8c46d`)
**Rencana fitur:** tidak ada (kontrak: pesan commit 3b8c46d dan kartu K-002 di `context/decisions.md`)
**Verdict:** Changes requested

## Ringkasan
PR ini menambahkan rencana fitur tertulis dengan acceptance criteria (`context/features/_template.md`), langkah verifikasi sendiri, dan skill `/review` dengan subagent berkonteks baru, lalu menyelaraskan `CLAUDE.md`, `/new-feature`, `/start-session`, `/end-session`, `/audit`, `testing.md`, `PLAYBOOK.md`, `README.md`, glossary, dan K-002. Semua yang dijanjikan pesan commit memang ada, dan urutan siklus konsisten di `CLAUDE.md`, `/new-feature`, `PLAYBOOK.md`, dan `testing.md`. Masalah utamanya ada di cara `/review` menentukan cakupan: karena `/new-feature` baru melakukan commit di langkah terakhir, file baru yang belum di-track git kemungkinan besar tidak ikut di-review. Sisanya celah kecil seputar review ulang setelah perbaikan, penolakan temuan, dan pembatasan tulis reviewer yang hanya berupa instruksi.

## Major
### 🟠 Cakupan `/review` melewatkan file baru yang belum di-commit, `.claude/skills/review/SKILL.md:11`
**Masalah:** Cakupan didefinisikan sebagai `git diff main...HEAD` "ditambah perubahan yang belum di-commit". Di `/new-feature`, commit pertama baru terjadi di langkah 10 (`.claude/skills/new-feature/SKILL.md:29`), sedangkan review berjalan di langkah 8 (`:27`). Saat review, hampir semua kode fitur masih belum di-commit, dan file baru masih *untracked*. `git diff` dan `git diff main...HEAD` sama sekali tidak menampilkan file *untracked*. Agent yang menerjemahkan "perubahan yang belum di-commit" sebagai `git diff`/`git diff HEAD` akan mengirim diff tanpa file baru (komponen baru, modul logika baru, file rencana `context/features/NN-*.md`), dan reviewer tidak akan memeriksanya. Jumlah file di langkah 1 juga jadi salah, dan reviewer bisa menyimpulkan bahwa AC tidak terpenuhi, padahal kodenya ada di file yang tidak terlihat.
**Kenapa penting:** Bagian yang paling berisiko di sebuah fitur, yaitu kode yang benar-benar baru, justru bisa lolos dari pemeriksaan bug dan keamanan, padahal laporan ke pemilik menyebutnya "sudah di-review" (`PLAYBOOK.md:58`, `README.md:85`).
**Usulan:** Tulis langkah cakupan secara eksplisit: daftar file dari `git status --porcelain` (termasuk `??` *untracked*) ditambah `git diff --name-only main...HEAD`. Instruksikan reviewer untuk membaca isi penuh file *untracked* karena tidak muncul di diff. Alternatif: tambahkan langkah `git add -N .` (*intent-to-add*) sebelum diff, atau commit WIP di branch fitur sebelum `/review`. Terapkan hal yang sama di `.claude/skills/audit/SKILL.md:9`, yang memakai definisi serupa (sudah ada sebelum PR ini, jadi ini di luar scope).

**Dikonfirmasi (sesi utama):** sudah dicek di `.claude/skills/review/SKILL.md:11` dan `.claude/skills/new-feature/SKILL.md:27-29`. Langkah 1 hanya menyebut `git diff`, yang tidak menampilkan file *untracked*, padahal commit baru terjadi di langkah 10, setelah review di langkah 8. Temuan nyata.

## Minor
### 🟡 Larangan reviewer mengubah file hanya berupa instruksi, `.claude/skills/review/SKILL.md:16`
**Masalah:** Reviewer dijalankan sebagai subagent "tipe umum", yang di Claude Code punya akses Edit/Write/Bash penuh. Larangan "jangan mengubah file apa pun selain file temuan" (`:19`) hanya ada di prompt. Reviewer membaca kode dan dokumen yang bisa berisi teks menyesatkan (misalnya komentar, README dari dependency, atau konten hasil unduhan), dan tidak ada pembatas teknis yang mencegahnya menulis ke file lain.
**Kenapa penting:** Klaim "Tidak mengubah kode" di deskripsi skill dan di `PLAYBOOK.md:107` tidak dijamin oleh mekanismenya. Risikonya rendah, tetapi ini menyangkut independensi dan keamanan.
**Usulan:** Pilih salah satu: (a) definisikan agent reviewer di `.claude/agents/` dengan tools terbatas (Read, Grep, Glob, dan Bash untuk perintah git yang hanya membaca), lalu sesi utama yang menulis file temuan dari balasan reviewer; atau (b) tambahkan langkah verifikasi setelah reviewer selesai, yaitu `git status` harus sama dengan sebelum review kecuali file temuan.

### 🟡 Perbaikan Blocker/Major tidak di-review ulang, `.claude/skills/new-feature/SKILL.md:27`
**Masalah:** Setelah Blocker/Major diperbaiki, langkah 8 hanya mengulang langkah 6–7 (uji dan verifikasi), tidak menjalankan review lagi. Verdict di file temuan dan di template (`context/features/_template.md:54`) tetap "Blocked" atau "Changes requested", sementara definisi selesai di `CLAUDE.md:72` mensyaratkan "Review tidak menyisakan Blocker atau Major". Tidak jelas apakah "sudah diperbaiki tapi belum dicek ulang" dianggap memenuhi syarat itu. Selain itu, nama file `context/reviews/<branch>-<YYYY-MM-DD>.md` (`.claude/skills/review/SKILL.md:20`) akan tertimpa jika review dijalankan ulang di hari yang sama, sehingga catatan `**Ditolak:**` dan alasan dari putaran pertama hilang.
**Kenapa penting:** Perbaikan yang terburu-buru juga bisa membawa bug baru, dan status akhir review jadi ambigu bagi pemilik.
**Usulan:** Tetapkan aturannya: setelah memperbaiki Blocker/Major, jalankan `/review` lagi (cukup untuk file yang tersentuh) atau tandai setiap temuan di file temuan sebagai `**Diperbaiki:** <commit/lokasi>`, lalu definisikan "tidak menyisakan" sebagai "semua sudah ditandai Diperbaiki, Ditolak, atau diputuskan pemilik". Beri akhiran putaran pada nama file (mis. `-r2`) atau larang menimpa file yang sudah ada.

### 🟡 Penulis kode bisa menolak temuan tanpa pemilik tahu, `.claude/skills/review/SKILL.md:23`
**Masalah:** Langkah 4 mengizinkan sesi utama, yaitu penulis kode yang ingin dihindari biasnya, untuk menandai Blocker/Major sebagai `**Ditolak:**`. Langkah 5 (`:24`) meminta pelaporan "setiap Blocker dan Major", tetapi tidak menyebut temuan yang ditolak beserta alasannya. Agent bisa saja hanya melaporkan temuan yang diterima.
**Kenapa penting:** Ini menggerus manfaat review independen. Pemilik tidak bisa menilai penolakan yang tidak pernah ia lihat.
**Usulan:** Di langkah 5, wajibkan laporan memuat temuan yang ditolak beserta alasannya dalam satu kalimat. Kalau perlu, temuan Blocker hanya boleh ditolak dengan persetujuan pemilik.

### 🟡 Argumen "nomor fitur" tidak punya instruksi, `.claude/skills/review/SKILL.md:4`
**Masalah:** `argument-hint` menawarkan "nomor fitur", tetapi langkah 1–3 tidak menjelaskan apa yang berubah jika argumen itu diberikan. Cakupan tetap berupa diff branch terhadap `main`, dan file rencana disebut "bila ada" tanpa cara memilihnya.
**Kenapa penting:** Agent harus menebak. Misalnya, bila ada beberapa file `context/features/NN-*.md` yang belum `Selesai`, reviewer bisa menerima rencana yang salah.
**Usulan:** Tambahkan satu kalimat: argumen nomor → pakai `context/features/<nomor>-*.md` sebagai rencana; kosong → pakai rencana yang cocok dengan nama branch `feature/<nomor>-...`.

### 🟡 Commit dilakukan sebelum dokumen dicatat, `.claude/skills/new-feature/SKILL.md:29`
**Masalah:** Langkah 10 berbunyi "commit …, lalu perbarui `progress-tracker.md`, `ui/registry.md`, dan `glossary.md`". Pembaruan dokumen itu terjadi setelah commit, sehingga tidak ikut dalam titik simpan fitur dan baru tersimpan di `/end-session` (atau tidak sama sekali). Urutan ini sudah ada sebelum PR, tetapi baris ini disentuh di PR ini dan sekarang juga menyebut file rencana dan file review di dalam commit.
**Kenapa penting:** Definisi selesai (`CLAUDE.md` bagian 5) mensyaratkan tracker diperbarui *dan* ada commit. Dengan urutan sekarang, commit fitur tidak pernah memuat status "selesai" di tracker.
**Usulan:** Balik urutannya: perbarui dokumen dulu, lalu commit semuanya dalam satu commit.

### 🟡 Atribusi MIT mungkin belum cukup, `.claude/skills/review/guide.md:133`
**Masalah:** `guide.md` menyebut rubrik, skala, dan format "diadaptasi dari" `jsmastery-pro/skills` (MIT). Lisensi MIT mewajibkan teks copyright dan izin disertakan bila menyalin "substantial portions". Repo ini tidak punya file LICENSE atau NOTICE pihak ketiga. Saya **ragu** apakah adaptasi yang diterjemahkan ini termasuk "substantial portion" karena saya tidak membandingkannya dengan sumber aslinya.
**Kenapa penting:** Jika kit ini dibagikan, misalnya sebagai template repo publik, kepatuhan lisensi menjadi tanggung jawab pemilik.
**Usulan:** Bandingkan dengan sumber aslinya. Bila struktur atau teks cukup dekat, sertakan teks lisensi MIT beserta baris copyright aslinya (misalnya di `THIRD_PARTY_NOTICES.md` atau di akhir `guide.md`).

## Nit
- ⚪ `.claude/skills/review/SKILL.md:3`, deskripsi berbunyi "Tidak mengubah kode", padahal langkah 6 (`:25-27`) mengizinkan perbaikan. Sebaiknya ditulis "Reviewer tidak mengubah kode".
- ⚪ `CLAUDE.md:54`, `PLAYBOOK.md:51`, nama file ditulis `NN-nama.md`, sedangkan `/new-feature` (`:13`) dan template (`context/features/_template.md:5`) memakai `NN-nama-singkat.md`. Sebaiknya diseragamkan.
- ⚪ `context/glossary.md:13`, istilah yang akan muncul di laporan ke pemilik (`Verdict`, `subagent`, `headless browser`/Playwright) belum masuk glossary, padahal `CLAUDE.md` bagian 2 meminta istilah didefinisikan dan dicatat.
- ⚪ `.claude/skills/review/guide.md:81`, format `**Cakupan:**` hanya memberi pilihan "branch terhadap main | belum di-commit", padahal cakupan `/review` biasanya gabungan keduanya.
- ⚪ `context/decisions.md:52`, K-002 menyebut `context/reviews/` sebagai "folder baru", tetapi folder itu tidak ada di commit (tidak ada `.gitkeep`). Hal ini konsisten dengan `README.md:30` ("dibuat otomatis"), jadi cukup diselaraskan kalimatnya.

## Kekuatan
- Siklus Rencana → Setujui → Bangun → Uji → Verifikasi sendiri → Review → Laporkan → Catat konsisten di `CLAUDE.md:51`, `/new-feature` langkah 3–10, `testing.md` (lima lapis), `PLAYBOOK.md:51-69`, dan definisi selesai. Tidak ada referensi ke file atau skill yang tidak ada, dan `/review` sudah terdaftar di `CLAUDE.md` bagian 8, README, dan PLAYBOOK.
- Desain independensi reviewer sudah dipikirkan: hanya path yang dikirim (bukan isi), fork dilarang secara eksplisit karena membawa konteks, ada fallback jujur ("Review tidak independen"), dan temuan wajib diperiksa ulang dengan membaca kodenya.
- Template rencana memaksa kejujuran: bagian **Di luar scope**, **Asumsi**, **Keamanan & privasi** (termasuk batas pemakaian layanan berbayar), status `Perlu pemilik`, dan larangan menulis ✅ tanpa mencoba. Status di file rencana juga dipakai untuk melanjutkan sesi (`/start-session`, `/end-session`).
- Istilah teknis tetap dalam bahasa Inggris (acceptance criteria, scope, review, Blocker/Major, *race condition*, *rate limit*), sesuai `CLAUDE.md` bagian 2.

## Test
Kit ini berupa dokumen dan skill, tanpa logika yang bisa diuji otomatis, jadi tidak ada test yang diharapkan. Konsistensi antar file saya periksa manual dengan membandingkan isinya dan dengan `grep` untuk referensi path dan skill. Yang belum terbukti adalah perilaku nyata `/review` dan `/new-feature` saat dijalankan pada fitur sungguhan. Disarankan uji coba sekali (*dry run*) pada sebuah fitur contoh yang membuat file baru, untuk membuktikan temuan Major di atas sekaligus perbaikannya.

---

## Tindak lanjut (sesi penulis, 2026-12-10)
Semua temuan diperbaiki di branch `feat/review-fixes-and-stage-2`, menunggu putaran review berikutnya. Tidak ada temuan yang ditolak.

- 🟠 **Diperbaiki:** cakupan memuat file yang belum dikenal git (`review/SKILL.md` langkah 1, `audit/SKILL.md` langkah 2).
- 🟡 Reviewer bisa mengubah file → **Diperbaiki** dengan usulan (b): `review/snapshot.sh` dijalankan sebelum dan sesudah reviewer. Ini mendeteksi, bukan mencegah.
- 🟡 Tidak ada review ulang, file bisa tertimpa → **Diperbaiki:** putaran `-r<N>` dan definisi "review beres".
- 🟡 Penolakan tidak dilaporkan → **Diperbaiki:** wajib dilaporkan, dan Blocker hanya boleh ditolak pemilik.
- 🟡 Argumen nomor fitur → **Diperbaiki:** tabel argumen, termasuk nomor PR dan rentang commit.
- 🟡 Commit sebelum dokumen dicatat → **Diperbaiki:** urutan `/new-feature` langkah 10 dibalik.
- 🟡 Atribusi MIT → **Diperbaiki:** `review/LICENSE-jsmastery.txt`.
- ⚪ Kelima Nit → **Diperbaiki.**
