# Review: feat/review-fixes-and-stage-2, 2026-12-10

**Cakupan:** 21 file (0 di antaranya baru dan belum di-commit), branch terhadap main (`395adf1..5368362`, tanpa `kit/reviews` dan `context/reviews`)
**Putaran:** 2
**Rencana fitur:** tidak ada
**Verdict:** Approve with nits

## Ringkasan
Commit `5368362` membereskan satu-satunya Major putaran 1: setelah merge, `main` lokal disegarkan, dan branch fitur baru dibuat dari sana. Semua Minor dan Nit yang diklaim diperbaiki memang ada perbaikannya di file. Tidak ada Blocker atau Major baru. Yang tersisa satu Minor akibat perbaikan itu: `/start-project` dan `/end-session` bisa meninggalkan perubahan di `main` lokal, yang lalu menghentikan alur `/new-feature`.

## Status temuan putaran 1

| Temuan | Status | Bukti |
| :--- | :--- | :--- |
| 🟠 `main` lokal tidak disegarkan setelah merge | **Beres** | `CLAUDE.md:63`, `new-feature/SKILL.md:13-14`, `start-session/SKILL.md:8`, `PLAYBOOK.md:65`. Dicoba di repo percobaan dengan squash merge di remote: setelah `git switch main` dan `git pull --ff-only`, cakupan fitur 02 hanya berisi file fitur 02. |
| 🟡 Pembuangan `kit/` dan pengaman yang terlambat | **Beres** | Pemeriksaan repo ada di awal (`start-project/SKILL.md:12-13`). Langkah 9 membedakan folder yang sudah dan belum punya commit. |
| 🟡 Putaran ulang `PR N` dan `A..B` | **Beres** | `review/SKILL.md:17`, `:30`, `:46`. Penomoran putarannya masih kurang jelas (lihat Nit). |
| 🟡 `snapshot.sh` gagal di tengah jalan | **Beres** | Symlink ke folder, symlink rusak, dan repo bersarang terhitung. Perubahan pada file sesudahnya terdeteksi. Repo tanpa commit dan kegagalan `hash-object` yang disimulasikan menghasilkan kode keluar bukan 0 tanpa mencetak nilai. |
| 🟡 `snapshot.sh` tidak melihat file temuan lama | **Beres** | Menimpa file r1 mengubah nilai, menulis file r2 tidak. File yang di-ignore tetap tidak tercakup, dan batas itu tertulis di `snapshot.sh:6` dan `review/SKILL.md:36`. |
| 🟡 Larangan Asumsi tidak disebut | **Beres** | `new-feature/SKILL.md:17`, `decide/SKILL.md:29`. |
| 🟡 Pemeriksaan Agent Skill hanya `SKILL.md` | **Beres** | `context/library-docs.md:23`. |
| ⚪ Urutan `/end-session` sebelum Kirim | **Beres** | `CLAUDE.md:62`. |
| ⚪ `kit/reviews/` tidak diabaikan | **Beres** | `review/SKILL.md:21`. |
| ⚪ Kalimat pembuka keputusan | **Beres** | `context/decisions.md:3`, `README.md:32`. |
| ⚪ Nama repo kit tidak persis | **Beres** | `start-project/SKILL.md:13`. |

## Minor
### 🟡 Perubahan yang tertinggal di `main` lokal menghentikan `/new-feature`, `.claude/skills/new-feature/SKILL.md:14`
**Masalah:** Aturan baru "ada perubahan yang belum di-commit → berhenti" bertemu dengan langkah lain yang tidak menutup pekerjaannya:
- `/start-project` menulis banyak file dan membuang `kit/`, tetapi tidak menyebut commit maupun push. `PLAYBOOK.md` Tahap 1 dan 2 juga tidak. Bila alurnya diikuti apa adanya, `/new-feature 01` berhenti di langkah 2.
- Bila perubahan itu di-commit di `main` lokal tanpa push, lalu PR fitur 01 di-*squash merge*, `git pull --ff-only` gagal. Saya mencobanya: `Not possible to fast-forward`, `ahead 1, behind 1`. Dengan merge commit biasa, pull berhasil.
- Hal serupa bisa terjadi bila pemilik memilih "langsung kirim" (`new-feature/SKILL.md:32`). Setelah merge, Claude pindah ke `main`, lalu `/end-session` langkah 4 membuat commit catatan di sana.

Aturan berhenti itu juga tidak dibatasi pada pembuatan branch baru. Dibaca harfiah, melanjutkan fitur setengah jadi di branch-nya sendiri pun ikut terhenti.
**Kenapa penting:** Bagian pertama terjadi di project baru pada fitur pertamanya. Tidak ada data yang hilang karena Claude berhenti dan melapor, jadi ini bukan Major. Namun pemilik non-teknis menerima laporan masalah git tanpa jalan keluar yang tertulis.
**Usulan:** Tutup `/start-project` dengan commit dan push ke `main` setelah pemilik setuju. Sebutkan hal yang sama untuk hasil Tahap 2. Batasi aturan berhenti pada kasus "branch-nya belum ada". Tentukan juga tempat catatan `/end-session` bila sesi sudah berada di `main` setelah merge.

## Nit
- ⚪ `.claude/skills/start-session/SKILL.md:8`, tidak ada pengecualian untuk repo tanpa remote (`main..origin/main` gagal dengan kode 128), padahal `new-feature/SKILL.md:13` punya.
- ⚪ `.claude/skills/review/SKILL.md:46`, saat target berganti dari `pr-2` ke branch perbaikan, tidak jelas apakah `N` lanjut ke 2 atau mulai lagi dari 1 (`:27`). Batas 3 putaran (`:47`) bergantung pada angka itu.
- ⚪ `.claude/skills/review/SKILL.md:27`, repo kit dikenali hanya dari adanya folder `kit/`. Project yang punya folder `kit/` sendiri akan salah tempat menyimpan temuan. `/start-project` sudah memakai cek judul `kit/README.md`, yang lebih aman.
- ⚪ `.claude/skills/review/guide.md:78`, format file temuan tidak punya tempat untuk status temuan putaran sebelumnya, padahal `review/SKILL.md:31` meminta reviewer memeriksanya.
- ⚪ `.claude/skills/end-session/SKILL.md:3`, deskripsinya masih "mengingatkan pemilik untuk push", sedangkan langkah 5 sekarang mengusulkan Kirim.

## Kekuatan
- Penyegaran `main` dipasang di tiga titik (setelah merge, awal sesi, awal fitur), jadi satu langkah yang terlewat masih tertangkap oleh langkah berikutnya.
- `snapshot.sh` sekarang gagal dengan jelas, dan batas kemampuannya ditulis jujur.
- Larangan Asumsi untuk data pengguna, keamanan, dan biaya kini disebut di tempat keputusan dibuat.

## Test
Repo ini tidak punya test otomatis. Di repo percobaan saya menguji:
- `snapshot.sh`: file temuan baru, file r1 ditambah dan ditimpa, symlink, repo bersarang, file yang di-ignore, repo tanpa commit, argumen kosong, path absolut, dijalankan dari subfolder, dan `hash-object` yang digagalkan;
- alur git: penyegaran `main` setelah squash merge, `main` lokal yang punya commit sendiri (squash dan merge biasa), dan repo tanpa remote;
- `git rm -r -q kit` sebelum dan sesudah commit pertama.

Yang belum diuji: skill dijalankan utuh oleh Claude, perintah `gh` untuk merge dan `gh pr view`, `npx skills` beserta klaim versi dan telemetry-nya, `rm -r kit` di folder tanpa git, dan `snapshot.sh` di Windows atau macOS.

---

## Tindak lanjut (sesi penulis, 2026-12-10)
Minor dan kelima Nit diperbaiki dengan persetujuan pemilik. Tidak ada temuan yang ditolak. Putaran 3 tidak dijalankan karena tidak ada Blocker atau Major, jadi perbaikan di bawah ini **belum di-review secara independen**. Alurnya juga belum dicoba di repo percobaan.

- 🟡 Perubahan yang tertinggal di `main` → **Diperbaiki:** `start-project/SKILL.md` langkah 14 dan `PLAYBOOK.md` Tahap 1–2 ditutup dengan commit dan push, aturan berhenti di `new-feature/SKILL.md` langkah 2 hanya berlaku saat membuat branch baru dan wajib memberi satu jalan keluar, dan `end-session/SKILL.md` langkah 4 mengatur catatan setelah merge.
- ⚪ Repo tanpa remote → **Diperbaiki:** `start-session/SKILL.md` langkah 2.
- ⚪ Penomoran putaran saat target berganti → **Diperbaiki:** `review/SKILL.md` langkah 3, `N` melanjutkan.
- ⚪ Cara mengenali repo kit → **Diperbaiki:** `review/SKILL.md` langkah 3, lewat judul `kit/README.md`.
- ⚪ Tempat status temuan putaran sebelumnya → **Diperbaiki:** bagian baru di format `review/guide.md`.
- ⚪ Deskripsi `end-session` → **Diperbaiki.**
