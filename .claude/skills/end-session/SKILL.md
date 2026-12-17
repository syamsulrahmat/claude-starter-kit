---
name: end-session
description: Menutup sesi kerja dengan menyinkronkan semua dokumen hidup (progres, keputusan, kamus, registry, library, README, lessons learned), memastikan pekerjaan tersimpan, dan mengusulkan langkah Kirim bila fiturnya sudah dicek pemilik.
disable-model-invocation: true
---

1. **Bandingkan** apa yang berubah di sesi ini (`git status`, `git log` sejak sesi dimulai) dengan dokumen di `context/`.
2. **Perbarui:**
   - `progress-tracker.md`: checklist, Status (terakhir selesai / berikutnya / penghalang), satu baris log sesi, dan catatan untuk sesi berikutnya
   - `features/NN-*.md` yang sedang dikerjakan: Status dan bagian Hasil sesuai kenyataan, supaya sesi berikutnya bisa melanjutkan tepat dari situ
   - `decisions.md`: kartu yang disetujui di sesi ini
   - `glossary.md`: istilah baru yang muncul
   - `ui/registry.md`: komponen baru atau yang berubah
   - `library-docs.md`: library baru
   - `.env.example`: nama variabel env baru (tanpa nilai)
   - `README.md`: bagian status, fitur, dan "Cara menjalankan" bila ada yang berubah (misalnya fitur selesai atau perintah baru)
3. **Tanyakan ke diri sendiri:** "Apa yang di sesi ini membuat saya salah, bingung, atau berputar-putar?" Catat di `lessons-learned.md`. Tandai `[KIT]` jika berlaku untuk semua project. Usulkan tambahan aturan ke `CLAUDE.md` bila perlu (dengan persetujuan pemilik).
4. **Simpan:** pekerjaan yang belum di-commit → commit dengan pesan yang jelas (setelah pemilik setuju jika masih setengah jadi).
   - Sudah berada di `main` karena fiturnya baru di-merge? Hanya catatan dan dokumen yang boleh di-commit di sana, lalu push setelah pemilik setuju, supaya `main` lokal tidak berbeda dari GitHub. Ada perubahan kode → buat branch baru.
5. **Laporkan** ke pemilik maksimal 7 baris: yang selesai, yang berikutnya, **satu baris saran tugas berikutnya beserta model dan sesinya** (ikuti mode lanjut di skill `model-advisor`, bagian 6; baca setelah `progress-tracker.md` diperbarui), dan status kirim: commit yang belum di-push atau PR yang belum di-merge. Fiturnya sudah dicek pemilik → usulkan langkah **Kirim** (`AGENTS.md` bagian 4). Belum selesai → usulkan push branch-nya saja sebagai cadangan.
