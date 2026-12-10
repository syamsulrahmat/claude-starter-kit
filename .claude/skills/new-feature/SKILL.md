---
name: new-feature
description: Mengerjakan satu fitur bernomor dari build-plan sampai tuntas - rencana tertulis dengan acceptance criteria, persetujuan pemilik, bangun, uji, verifikasi sendiri, review, laporkan, catat.
argument-hint: "[nomor fitur, mis. 03]"
disable-model-invocation: true
---

Fitur: $ARGUMENTS (kosong = ambil "Berikutnya" dari `context/progress-tracker.md`).

1. **Konteks:** baca `progress-tracker.md`, definisi fitur di `build-plan.md`, `architecture.md`, `code-standards.md`, `testing.md`, dan file `packs/` yang relevan. Definisi fitur itu **batas kerjamu**.
   - Sudah ada `context/features/NN-*.md` untuk fitur ini? Baca, lalu lanjutkan dari **Status**-nya. Jangan menulis rencana baru.
2. **Branch:** kerjakan di `feature/<nomor>-<nama-singkat>`.
   - Branch-nya belum ada → buat dari `main` terbaru: `git switch main`, `git pull --ff-only` (lewati bila belum ada remote), lalu `git switch -c feature/...`. Jangan membuatnya dari branch fitur lain.
   - Branch-nya sudah ada → pindah ke sana dan lanjutkan. Perubahan yang belum di-commit di branch itu adalah pekerjaan yang sedang berjalan, bukan alasan berhenti.
   - Saat akan membuat branch baru: ada perubahan yang belum di-commit, PR fitur sebelumnya belum di-merge, atau `pull` gagal → berhenti, jelaskan penyebabnya tanpa jargon, dan usulkan **satu** jalan keluar. Misalnya, dokumen hasil `/start-project` atau tahap desain yang belum disimpan → usulkan commit dan push ke `main`.
3. **Rencana tertulis:** salin `context/features/_template.md` menjadi `context/features/NN-nama-singkat.md`, lalu isi semua bagian sampai **Rencana uji**. Status: `Rencana`.
   - Acceptance criteria (AC) diturunkan dari definisi fitur di build-plan. Bernomor, dan masing-masing bisa dibuktikan ya atau tidak. Tidak menambah perilaku di luar definisi fitur.
   - Ada keputusan teknis besar? Buat Kartu Keputusan (`/decide`) dulu, lalu tulis nomornya di rencana. Pemilik memilih "lanjut dulu"? Catat sebagai kartu berstatus `Asumsi`, **kecuali menyangkut data pengguna, keamanan, atau biaya**: untuk itu tunggu keputusannya (aturan: `context/decisions.md` bagian **Status Asumsi**).
4. **Minta persetujuan:** sampaikan ringkasan maksimal 10 baris (tujuan, daftar AC, file utama, risiko) beserta path file rencana. Tanyakan: "Ada yang perlu saya pastikan sebelum mulai?" Tunggu pemilik menyetujui, lalu ubah Status menjadi `Disetujui` dan isi tanggalnya. **Belum disetujui = belum boleh menulis kode.**
5. **Bangun** bertahap:
   - Fitur menyentuh tampilan → jalankan gerbang `build-ui`.
   - Logika → tulis test untuk setiap AC yang berupa logika, dan catat namanya di tabel Rencana uji.
   - Butuh library baru → Kartu Keputusan.
   - Ternyata harus menyimpang dari rencana (file lain, perilaku lain, AC berubah)? Berhenti, jelaskan ke pemilik, tunggu persetujuan, lalu catat di **Perubahan dari rencana**.
6. **Uji:** jalankan semua pemeriksaan otomatis (format, lint, test, build) sampai hijau. Gagal 2 kali dengan cara yang sama → ikuti aturan eskalasi (`/debug`). Tulis hasilnya di **Hasil → Pemeriksaan otomatis**.
7. **Verifikasi sendiri:** jalankan aplikasinya seperti pemilik akan memakainya, lalu buktikan setiap AC satu per satu.
   - Tampilan: buka di browser (atau browser headless, mis. Playwright, bila tersedia), ambil screenshot di lebar desktop dan mobile, dan periksa keadaan memuat, kosong, dan error.
   - Logika, script, atau API: jalankan dengan input nyata, termasuk input yang salah.
   - Isi tabel **Verifikasi sendiri** dengan bukti yang sebenarnya. AC gagal → perbaiki, lalu ulangi langkah 6. AC yang memang tidak bisa kamu coba (perangkat khusus, akun pemilik) → tandai `Perlu pemilik` beserta alasannya. **Jangan menulis ✅ tanpa benar-benar mencobanya.**
8. **Review:** jalankan skill `review`. Blocker dan Major yang masih di dalam scope fitur → perbaiki, ulangi langkah 6–7 untuk bagian yang tersentuh, lalu jalankan putaran review berikutnya sampai beres menurut definisi di skill itu. Temuan di luar scope atau yang butuh keputusan → bawa ke pemilik, jangan diperbaiki diam-diam. Isi **Hasil → Review**, lalu ubah Status menjadi `Dibangun`.
9. **Laporkan:** apa yang berubah (ringkas, bebas jargon), **langkah cek untuk pemilik** dari tabel Rencana uji (rujuk nomor AC; konkret: buka apa, klik apa, harus terlihat apa), hasil review dalam satu kalimat beserta temuan yang tersisa **dan yang kamu tolak**, dan apa yang belum selesai.
10. Setelah pemilik mengonfirmasi: ubah Status menjadi `Selesai`, perbarui `progress-tracker.md`, `ui/registry.md`, dan `glossary.md`, **baru commit** semuanya bersama kode, file rencana, dan file review (Conventional Commit).
11. **Kirim:** minta pemilik menjalankan `/end-session` dulu, supaya catatan sesi ikut masuk ke PR yang sama. Skill itu yang mengusulkan langkah Kirim (`CLAUDE.md` bagian 4). Pemilik ingin langsung kirim? Usulkan sekarang, lalu tunggu persetujuannya.

Jangan menyentuh fitur berikutnya sebelum fitur ini tuntas.
