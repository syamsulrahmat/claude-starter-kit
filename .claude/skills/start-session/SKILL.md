---
name: start-session
description: Membuka sesi kerja dengan membaca progres dan konteks project, lalu mengonfirmasi rencana hari ini dengan pemilik sebelum bekerja.
disable-model-invocation: true
---

1. Baca `context/progress-tracker.md`, `context/project-overview.md`, dan `context/decisions.md` (5 kartu terbaru, ditambah semua yang berstatus `Asumsi`). Ada fitur yang belum `Selesai` di `context/features/` (abaikan `_template.md`)? Baca file rencananya: Status dan bagian Hasil menunjukkan posisi terakhir.
2. Cek kondisi kode: branch aktif, perubahan yang belum di-commit, PR yang belum di-merge (`gh pr list`), apakah `main` tertinggal dari GitHub (`git fetch`, lalu `git rev-list --count main..origin/main`; lewati bila belum ada remote), dan hasil pemeriksaan otomatis jika cepat dijalankan.
3. Laporkan ke pemilik dalam maksimal 8 baris, ringkas:
   - Posisi terakhir (fitur yang selesai, yang sedang dikerjakan)
   - Hal yang menggantung (penghalang, pertanyaan terbuka, perubahan belum disimpan, semua kartu berstatus `Asumsi` yang belum diputuskan)
   - **Usulan kerja sesi ini**: satu fitur, plus alasannya
4. Tanyakan: "Lanjut dengan ini, atau ada prioritas lain?" Jangan mulai bekerja sebelum dijawab.
