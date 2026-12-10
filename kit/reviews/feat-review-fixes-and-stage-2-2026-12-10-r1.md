# Review: feat/review-fixes-and-stage-2, 2026-12-10

**Cakupan:** 21 file (0 di antaranya baru dan belum di-commit), branch terhadap main (`395adf1..4abefd2`, tanpa `kit/reviews` dan `context/reviews`)
**Putaran:** 1
**Rencana fitur:** tidak ada
**Verdict:** Changes requested

## Ringkasan
Branch ini memperbaiki temuan review PR #2 (cakupan file baru, putaran review, penolakan temuan), memisahkan riwayat kit ke `kit/`, dan menambah tahap 2: batas project di `CLAUDE.md`, status Asumsi, Agent Skills, dan langkah Kirim. Kualitasnya baik, dan Major dari review sebelumnya memang sudah beres. Masalah utamanya ada di langkah Kirim: tidak ada instruksi untuk menyegarkan `main` lokal setelah merge, padahal `/review` dan `/audit` menghitung cakupan dari `main` lokal. Sisanya kasus tepi di `snapshot.sh`, `/review PR`, `/start-project`, dan aturan Asumsi.

## Major
### 🟠 Setelah merge, `main` lokal tidak disegarkan, sehingga fitur berikutnya mulai dari dasar yang salah, `CLAUDE.md:62`
**Masalah:** Langkah Kirim berakhir di "merge → hapus branch → deploy". Tidak ada instruksi pindah ke `main` dan `git pull`. Jalur saat pemilik melakukan merge sendiri di GitHub (`PLAYBOOK.md:65`, "lalu kabari Claude") juga tidak menyebut apa yang harus dilakukan Claude setelah dikabari. `/start-session` (`.claude/skills/start-session/SKILL.md:8`) tidak memeriksa apakah `main` lokal tertinggal, dan `/new-feature` (`.claude/skills/new-feature/SKILL.md:12`) hanya berkata "pastikan ada di `feature/...`" tanpa menyebut titik awalnya. Sementara itu `/review` (`.claude/skills/review/SKILL.md:15`) dan `/audit` (`.claude/skills/audit/SKILL.md:9`) memakai `git merge-base main HEAD`, yaitu `main` **lokal**.

Saya coba di repo percobaan, dengan fitur 01 di-merge di remote dan `main` lokal tidak di-pull:
- branch fitur 02 dibuat dari branch lama → cakupan review fitur 02 ikut memuat file fitur 01;
- merge-nya berupa *squash* dan fitur 02 mengubah file yang sama → konflik dengan `main`;
- branch fitur 02 dibuat dari `main` lokal → file fitur 01 tidak ada.

`gh pr merge --delete-branch` mungkin menutupi masalah ini, tetapi perintah itu tidak disebut, dan tidak berlaku bila pemilik yang melakukan merge.
**Kenapa penting:** Jalur ini terjadi mulai fitur kedua. Reviewer bisa melaporkan scope creep palsu, atau pekerjaan dibangun di atas kode yang belum memuat fitur sebelumnya, dan pemilik non-teknis sulit mengenali penyebabnya.
**Usulan:** Tambahkan penutup di langkah Kirim, berlaku juga saat pemilik mengabari merge manual: pastikan PR benar-benar ter-merge, pindah ke `main`, lalu `git pull --ff-only`. Di `/new-feature` langkah 2, sebutkan bahwa branch baru dibuat dari `main` yang sudah disegarkan. Di `/start-session` langkah 2, periksa PR yang belum di-merge dan `main` yang tertinggal.

**Dikonfirmasi:** `CLAUDE.md:62`, `PLAYBOOK.md:65`, `new-feature/SKILL.md:12`, dan `start-session/SKILL.md:8` sudah dibaca. Pencarian di semua file `.md` juga tidak menemukan instruksi pindah ke `main` atau `git pull`. Percobaan git reviewer tidak diulang.

## Minor
### 🟡 Pembuangan `kit/` gagal bila project disalin manual, dan pengamannya terlambat, `.claude/skills/start-project/SKILL.md:30`
**Masalah:** `README.md:66` membolehkan "salin semua file ke folder project baru". Di folder yang bukan repo git, `git remote get-url origin` dan `git rm` sama-sama gagal. Di repo yang baru `git init` tanpa commit, `git rm -r -q kit` gagal dengan `pathspec 'kit' did not match any files` dan foldernya tetap ada (keduanya sudah saya coba). Tidak ada instruksi untuk kondisi itu. Selain itu, pengaman "ini repo kit, berhenti" baru diperiksa di langkah 9, setelah wawancara dan Kartu Keputusan teknologi selesai.
**Kenapa penting:** Riwayat kit tertinggal di project baru, dan selama folder `kit/` ada, `/review` menulis temuan ke `kit/reviews/` (`.claude/skills/review/SKILL.md:27`). Pemilik yang salah folder juga baru tahu setelah sesi panjang.
**Usulan:** Pindahkan pemeriksaan repo ke awal skill. Tentukan perilaku saat belum ada git, belum ada commit, atau belum ada `origin`.

### 🟡 Putaran ulang untuk `PR N` dan `A..B` tidak melihat perbaikannya, `.claude/skills/review/SKILL.md:45`
**Masalah:** Setelah perbaikan, langkah 7 meminta "jalankan putaran berikutnya". Untuk PR yang sudah di-merge dan untuk `A..B`, diff-nya tetap, sehingga putaran 2 memeriksa kode lama yang sama. Di PR yang masih terbuka, perbaikan baru terlihat setelah di-push. Baris 17 dan 30 juga tidak menyebut bahwa `<commit>` untuk PR adalah `FETCH_HEAD`, atau lebih aman SHA-nya, jadi reviewer harus menebak.
**Kenapa penting:** `/review PR 2` untuk PR yang sudah di-merge dianjurkan di `PLAYBOOK.md:118`. Menurut aturan tertulis, temuannya tidak akan pernah "lolos putaran berikutnya", lalu berhenti di batas putaran 3.
**Usulan:** Tetapkan bahwa perbaikan untuk kedua target itu dikerjakan di branch baru dan putaran berikutnya me-review branch tersebut, dengan file temuan lama sebagai rujukan. Catat SHA hasil fetch dan kirimkan ke reviewer.

### 🟡 `snapshot.sh` gagal di tengah jalan pada symlink ke folder atau repo bersarang, `.claude/skills/review/snapshot.sh:17`
**Masalah:** `git hash-object` gagal (`fatal: Unable to hash`) bila file yang belum dikenal git berupa symlink ke folder atau repo git di dalam repo. Script keluar dengan kode 128, tetapi **tetap mencetak sidik jari**, dan file sesudahnya tidak ikut dihitung. Saat dicoba, mengubah isi file baru yang urutannya setelah symlink menghasilkan nilai yang sama. Repo tanpa commit juga gagal di `git rev-parse HEAD`.
**Kenapa penting:** Agent yang hanya membandingkan dua nilai bisa menyimpulkan "tidak ada yang berubah", padahal pemeriksaannya tidak lengkap. CLI `skills` mendukung mode symlink, jadi kondisi ini bisa muncul. Saya tidak memastikan seberapa sering mode itu terpakai dengan opsi yang tertulis di kit.
**Usulan:** Tangani symlink (catat tujuannya) dan folder secara terpisah, dan jangan cetak nilai bila ada langkah yang gagal. Di skill, sebutkan bahwa kode keluar selain 0 berarti pemeriksaan tidak sah.

### 🟡 `snapshot.sh` tidak melihat perubahan pada file temuan lama dan file yang di-ignore, `.claude/skills/review/snapshot.sh:8`
**Masalah:** Seluruh `context/reviews/` dan `kit/reviews/` dikecualikan, dan file yang di-ignore seperti `.env` tidak dihitung. Saat dicoba, menimpa file temuan putaran 1 atau mengubah `.env` menghasilkan nilai yang sama. Komentar di baris 3–4 dan klaim di `SKILL.md:36` menyebut file apa pun selain file temuan akan terdeteksi.
**Kenapa penting:** Mulai putaran 2, reviewer membaca file temuan lama. Bila file itu tertimpa, tanda `Ditolak` dan `Diputuskan pemilik` hilang tanpa peringatan, padahal "jangan menimpa" adalah aturan skill ini.
**Usulan:** Kecualikan hanya file temuan putaran ini, misalnya lewat argumen script. Tulis batas untuk file yang di-ignore dengan jujur di komentar.

### 🟡 Larangan Asumsi tidak disebut di tempat keputusan dibuat, `.claude/skills/new-feature/SKILL.md:15`
**Masalah:** `context/decisions.md:23` melarang Asumsi untuk data pengguna, keamanan, atau biaya. `/new-feature` hanya menulis: pemilik memilih "lanjut dulu" → "catat sebagai kartu berstatus `Asumsi`", tanpa pengecualian dan tanpa rujukan ke aturannya. `decisions.md` juga tidak ada di daftar bacaan langkah 1 skill itu. `/decide` merujuk ke aturannya, tetapi hanya di langkah setelah pemilik menjawab.
**Kenapa penting:** Pilihan soal keamanan atau biaya bisa lolos sebagai Asumsi, dan fitur tetap boleh dinyatakan selesai (`context/decisions.md:24`).
**Usulan:** Tambahkan pengecualian itu secara singkat di baris ini, atau rujuk bagian **Status Asumsi** secara eksplisit.

### 🟡 Pemeriksaan Agent Skill hanya mencakup `SKILL.md`, `context/library-docs.md:23`
**Masalah:** Langkah Saring meminta membaca `SKILL.md` saja sebelum memasang. Folder skill bisa memuat script dan file rujukan lain yang ikut terpasang. Skill `review` di repo ini contohnya: `SKILL.md`-nya menyuruh menjalankan `snapshot.sh`.
**Kenapa penting:** Script dari luar bisa dijalankan Claude tanpa pernah dibaca, padahal baris yang sama mengakui bahwa skill adalah instruksi yang akan dijalankan.
**Usulan:** Minta seluruh isi folder skill diperiksa, terutama script dan perintah yang dijalankannya.

## Nit
- ⚪ `CLAUDE.md:62`, langkah Kirim tidak menyebut `/end-session` dijalankan lebih dulu, padahal `/new-feature` langkah 11 dan `PLAYBOOK.md:64` mewajibkan urutan itu.
- ⚪ `.claude/skills/review/SKILL.md:21`, hanya `context/reviews/` yang diabaikan; di repo kit, `kit/reviews/` seharusnya juga diabaikan.
- ⚪ `context/decisions.md:3`, masih berbunyi "dicatat setelah pemilik menyetujuinya", begitu juga `README.md:32`. Keduanya tidak cocok dengan status Asumsi.
- ⚪ `.claude/skills/start-project/SKILL.md:30`, "menunjuk ke `claude-starter-kit`" bisa ikut cocok dengan project bernama mirip, mis. `claude-starter-kit-demo`. Sebut nama repo yang persis.

## Kekuatan
- Cakupan `/review` sekarang benar untuk alur kit ini: `git diff $(git merge-base main HEAD)` ditambah `git ls-files --others` menangkap perubahan yang sudah di-commit, yang belum, dan file baru. Major dari review PR #2 sudah beres.
- Tata kelola temuan jelas: putaran bernomor, penolakan wajib dilaporkan, Blocker hanya boleh ditolak pemilik, dan ada batas 3 putaran.
- Riwayat kit terpisah dari template, sehingga `context/decisions.md` di project baru mulai kosong.
- Klaim tentang CLI `skills` akurat: versi 1.10.1 memang butuh Node.js 22.20 ke atas, dan `DISABLE_TELEMETRY` memang ikut mematikan permintaan audit keamanan.

## Test
Repo ini berisi dokumen dan satu script, tanpa test otomatis. Di repo percobaan saya menguji `snapshot.sh` (file baru, file baru yang berubah, file temuan lama, file yang di-ignore, symlink ke folder, repo bersarang, repo tanpa commit), cakupan `git merge-base` setelah merge biasa dan squash, serta `git rm` di folder tanpa git dan tanpa commit. Untuk kasus umum (file baru dan perubahannya), `snapshot.sh` bekerja benar.

Yang belum diuji: alur `/new-feature` → `/end-session` → Kirim secara utuh, `/start-project` pada project nyata, perintah `gh` terhadap PR sungguhan, pemasangan skill dengan `npx skills`, dan `snapshot.sh` di Windows.

---

## Tindak lanjut (sesi penulis, 2026-12-10)
Semua temuan diperbaiki, menunggu putaran 2. Tidak ada temuan yang ditolak.

- 🟠 **Diperbaiki:** penutup setelah merge di `CLAUDE.md` bagian 4 langkah 9, branch baru dari `main` terbaru di `new-feature/SKILL.md` langkah 2, pemeriksaan PR dan `main` yang tertinggal di `start-session/SKILL.md` langkah 2, dan `PLAYBOOK.md` langkah Kirim.
- 🟡 Pembuangan `kit/` → **Diperbaiki:** pemeriksaan repo pindah ke awal `start-project/SKILL.md`, dan langkah 9 menangani folder tanpa git atau tanpa commit.
- 🟡 Putaran ulang `PR N` dan `A..B` → **Diperbaiki:** `review/SKILL.md` langkah 1, 4, dan 7.
- 🟡 `snapshot.sh` gagal di tengah → **Diperbaiki:** symlink dan repo bersarang ditangani, tidak ada nilai yang dicetak bila gagal.
- 🟡 `snapshot.sh` tidak melihat file temuan lama → **Diperbaiki:** hanya file temuan putaran ini yang dikecualikan. File yang diabaikan git tetap tidak tercakup, dan batas itu sekarang ditulis jelas.
- 🟡 Larangan Asumsi → **Diperbaiki:** disebut di `new-feature/SKILL.md` langkah 3 dan `decide/SKILL.md` langkah 4.
- 🟡 Pemeriksaan Agent Skill → **Diperbaiki:** seluruh isi folder skill.
- ⚪ Keempat Nit → **Diperbaiki.**
