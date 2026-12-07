# Testing & Definisi Selesai

## Tiga lapis pemeriksaan
1. **Otomatis, sangat cepat** (setiap edit): format dan cek tipe. Dijalankan hook di `.claude/settings.json` milik paket stack.
2. **Otomatis, lengkap** (sebelum commit, dan di GitHub lewat CI): lint, test, build. Semua harus hijau.
3. **Manual oleh pemilik**: langkah cek dari laporan Claude. Pemilik yang menyatakan "sesuai".

## Apa yang wajib dites
- Semua logika murni (perhitungan, konversi, aturan bisnis): **wajib** unit test.
- Bug yang sudah diperbaiki: tambahkan test yang dulu gagal (*regression test*).
- Tampilan: dicek manual oleh pemilik; test otomatis hanya untuk alur yang kritis.

## Aturan test
- Nama test menjelaskan perilaku: `"menolak file selain gambar"`.
- Test kecil dan tidak bergantung urutan.
- Data uji kecil disimpan di repo; data uji besar atau rahasia tidak.
- Jangan menghapus atau melemahkan test supaya lulus. Kalau test-nya yang salah, jelaskan kenapa.

## Definisi selesai
Lihat `CLAUDE.md` bagian 5.
