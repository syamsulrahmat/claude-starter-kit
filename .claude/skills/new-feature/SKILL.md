---
name: new-feature
description: Mengerjakan satu fitur bernomor dari build-plan sampai tuntas - rencana, tanya, bangun, uji, laporkan, catat.
argument-hint: "[nomor fitur, mis. 03]"
disable-model-invocation: true
---

Fitur: $ARGUMENTS (kosong = ambil "Berikutnya" dari `context/progress-tracker.md`).

1. **Konteks:** baca `progress-tracker.md`, definisi fitur di `build-plan.md`, `architecture.md`, `code-standards.md`, `testing.md`, dan file `packs/` yang relevan. Definisi fitur itu **batas kerjamu**.
2. **Branch:** pastikan ada di `feature/<nomor>-<nama-singkat>`.
3. **Rencana** (tunjukkan ke pemilik, maksimal 10 baris): apa yang dibangun, file yang disentuh, cara cek, dan risiko. Ada keputusan teknis besar? Buat Kartu Keputusan dulu.
4. **Tanya:** "Ada yang perlu saya pastikan sebelum mulai?" Tunggu jawaban.
5. **Bangun** bertahap:
   - Fitur menyentuh tampilan → jalankan gerbang `build-ui`.
   - Logika → tulis test.
   - Butuh library baru → Kartu Keputusan.
6. **Uji:** jalankan semua pemeriksaan otomatis (format, lint, test, build) sampai hijau. Gagal 2 kali dengan cara yang sama → ikuti aturan eskalasi (`/debug`).
7. **Laporkan:** apa yang berubah (ringkas, bebas jargon), **langkah cek untuk pemilik** (konkret: buka apa, klik apa, harus terlihat apa), dan apa yang belum.
8. Setelah pemilik mengonfirmasi: commit (Conventional Commit), perbarui `progress-tracker.md`, `ui/registry.md`, dan `glossary.md`.

Jangan menyentuh fitur berikutnya sebelum fitur ini tuntas.
