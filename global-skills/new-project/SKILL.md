---
name: new-project
description: Membuat project baru dari Claude Starter Kit - repo GitHub dari template, disalin ke folder lokal yang aman, siap untuk /start-project. Bekerja di server maupun PC lain (Windows, macOS, Linux).
argument-hint: "[nama-project]"
disable-model-invocation: true
---

Nama project: $ARGUMENTS

Template kit: `syamsulrahmat/claude-starter-kit` (GitHub).

## 1. Nama
- Kosong: tanyakan nama project.
- Ubah ke format repo: huruf kecil, kata dipisah tanda hubung (contoh: "Toko Online" → `toko-online`). Tunjukkan hasilnya bila berbeda dari yang diketik.

## 2. Kenali lingkungan
Jangan berasumsi sedang berjalan di mesin tertentu. Cek dan laporkan singkat:
- **Sistem operasi** (Linux, Windows, macOS) dan folder kerja saat ini.
- **git** terpasang atau tidak.
- **GitHub CLI (`gh`)** terpasang dan sudah login (`gh auth status`). Akun yang login menjadi pemilik repo baru.

Jika `git` atau `gh` belum ada atau belum login: **berhenti**. Tawarkan dua jalan:
1. Bantu memasang dan login `gh` (login dilakukan pemilik sendiri lewat browser; jangan pernah meminta token atau password di chat).
2. Jalan manual: di github.com buka template kit → **Use this template** → buat repo private → clone ke folder pilihan (lihat langkah 3).

## 3. Tentukan lokasi folder
Usulkan **satu** lokasi, lalu minta konfirmasi sebelum membuat apa pun:
- Jika folder `/mnt/user/MyApp` ada (server Unraid pemilik): usulkan `/mnt/user/MyApp/<nama>`.
- Selain itu: usulkan folder induk tempat project lain berada (cek folder induk dari folder kerja saat ini). Jika tidak jelas, usulkan `~/Projects/<nama>` (Windows: `C:\Projects\<nama>`).

Tolak lokasi yang **tidak aman**, jelaskan alasannya, dan usulkan alternatif:
- Folder yang disinkronkan layanan cloud: path mengandung `OneDrive`, `Nextcloud`, `Dropbox`, `Google Drive`, `iCloud`, atau sejenisnya. Sinkronisasi cloud pernah merusak repo git; GitHub sudah menjadi cadangannya.
- Folder yang sudah ada dan tidak kosong. Jangan pernah menimpa atau menghapus isinya.

## 4. Cek GitHub
- Repo `<akun>/<nama>` belum ada. Jika sudah ada, tanyakan: pakai nama lain, atau clone repo yang ada.
- Visibilitas default **private**. Public hanya jika pemilik memintanya.

## 5. Buat
1. Buat repo dari template: `gh repo create <akun>/<nama> --template syamsulrahmat/claude-starter-kit --private`.
2. Clone ke lokasi yang disetujui. GitHub butuh beberapa detik menyiapkan repo dari template; bila clone gagal karena repo kosong atau belum siap, tunggu sebentar lalu ulangi (maksimal 3 kali).
3. Verifikasi: `CLAUDE.md`, `PLAYBOOK.md`, `context/`, dan `.claude/skills/start-project/` ada.

## 6. Laporkan (maksimal 6 baris)
- Lokasi folder dan link repo GitHub.
- Langkah berikutnya:
  1. Buka folder itu di VS Code.
  2. Mulai **conversation baru** di folder itu (perintah kit hanya terbaca saat conversation dimulai di sana).
  3. Ketik `/start-project` diikuti ide project.

## Larangan
- Jangan menulis kode atau mengisi `context/`. Itu tugas `/start-project`.
- Jangan menghapus, menimpa, atau memindahkan folder yang sudah ada.
- Jangan membuat repo public atau push apa pun selain yang dijelaskan di atas tanpa persetujuan.
