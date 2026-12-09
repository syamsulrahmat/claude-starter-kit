# Testing & Definisi Selesai

## Lima lapis pemeriksaan
1. **Otomatis, sangat cepat** (setiap edit): format dan cek tipe. Dijalankan hook di `.claude/settings.json` milik paket stack.
2. **Otomatis, lengkap** (sebelum commit, dan di GitHub lewat CI): lint, test, build. Semua harus hijau.
3. **Verifikasi sendiri oleh Claude**: aplikasi dijalankan dan setiap acceptance criteria di rencana fitur dibuktikan satu per satu. Tampilan dicek lewat browser atau screenshot di lebar desktop dan mobile. Buktinya dicatat di file rencana (`context/features/`).
4. **Review dengan konteks baru** (`/review`): subagent yang tidak ikut menulis kode memeriksa kebenaran, keamanan, dan kesesuaian dengan rencana. Temuannya disimpan di `context/reviews/`.
5. **Manual oleh pemilik**: langkah cek dari laporan Claude. Pemilik yang menyatakan "sesuai".

Lapis 3 dan 4 ada supaya pemilik menerima fitur yang sudah dicoba dan sudah di-review, bukan fitur yang baru sekadar lolos build.

## Apa yang wajib dites
- Semua logika murni (perhitungan, konversi, aturan bisnis): **wajib** unit test.
- Bug yang sudah diperbaiki: tambahkan test yang dulu gagal (*regression test*).
- Tampilan: dicek manual oleh pemilik; test otomatis hanya untuk alur yang kritis.

## Aturan test
- Nama test menjelaskan perilaku: `"menolak file selain gambar"`.
- Setiap acceptance criteria yang berupa logika punya minimal satu test. Nama test-nya dicatat di tabel **Rencana uji** pada file rencana fitur.
- Test kecil dan tidak bergantung urutan.
- Data uji kecil disimpan di repo; data uji besar atau rahasia tidak.
- Jangan menghapus atau melemahkan test supaya lulus. Kalau test-nya yang salah, jelaskan kenapa.

## Definisi selesai
Lihat `CLAUDE.md` bagian 5.
