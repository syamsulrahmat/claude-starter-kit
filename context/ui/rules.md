# UI Rules

Pola tampilan supaya konsisten. **Gambar di `context/designs/` tetap menang** jika berbeda.

> **TEMPLATE:** Isi bagian `[SESUAIKAN]` dari desain asli (Playbook Tahap 2).

## Font
`[SESUAIKAN]` Font judul, font isi, dan font angka (jika ada).

## Layout
`[SESUAIKAN]` Lebar maksimum, padding halaman, jarak antar bagian, pola navigasi (atas/samping), dan perilaku di HP.

## Hierarki teks
| Level | Ukuran | Tebal | Token warna |
| :--- | :--- | :--- | :--- |
| Judul halaman | `[SESUAIKAN]` | | `text-primary` |
| Judul bagian | | | `text-primary` |
| Isi | | | `text-primary` |
| Keterangan | | | `text-muted` |

## Komponen dasar
`[SESUAIKAN]` Kartu, tombol utama/sekunder, input, badge: warna token, radius, dan padding.

## Keadaan wajib
- **Memuat:** skeleton untuk konten yang bentuknya bisa ditebak; spinner hanya untuk tombol. Jangan ada layar kosong.
- **Kosong:** kalimat singkat + ikon opsional + tombol aksi jika ada langkah lanjutan.
- **Error:** pesan yang dipahami pengguna + cara memperbaikinya.

## Aksesibilitas (wajib)
- Kontras teks minimal 4.5:1.
- Area klik minimal 44×44 px.
- Tombol dan link asli (bisa dipakai dengan keyboard), dan ada label pada ikon tanpa teks.
- Jangan membedakan sesuatu **hanya** dengan warna.

## Jangan
- Warna di luar token. Gradasi dan efek "AI generik" (glow ungu, emoji sebagai ikon) kecuali desain memintanya.
- Lebih dari satu gaya ikon. Pilih satu set ikon dan konsisten.
