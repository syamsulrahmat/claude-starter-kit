# Gerbang UI: wajib sebelum membuat tampilan

Tujuannya agar tampilan sesuai keinginan pemilik, bukan "selera default" AI.

## Prinsip
1. **Desain adalah sumber kebenaran.** Gambar referensi selalu menang atas asumsi.
2. **Tidak ada referensi, tidak ada UI.** Lebih baik bertanya sekali daripada membuat halaman yang harus dibuang.
3. **Cek registry dulu.** Komponen yang mirip sudah ada? Pakai atau kembangkan yang itu.

## Checklist (berurutan)

**1. Cari referensi** di `context/designs/`.
- Ada: buka gambarnya, lalu jelaskan singkat apa yang kamu lihat (layout, bagian, komponen) sebagai konfirmasi.
- Tidak ada: **BERHENTI** dan tanyakan:
  > Saya tidak menemukan referensi desain untuk **[nama layar/komponen]**. Pilih salah satu:
  > 1. Taruh gambar desain di `context/designs/[nama].png`
  > 2. Beri link Figma, Claude Design, atau website yang mau ditiru gayanya
  > 3. Izinkan saya membuat berdasarkan `ui/rules.md` + `ui/tokens.md` saja (kemungkinan perlu revisi)

  Jika pemilik memilih opsi 3, catat di `progress-tracker.md`.

**2. Cek `ui/registry.md`**: pakai ulang sebelum membuat yang baru. Dilarang membuat duplikat dengan nama berbeda.

**3. Baca `ui/rules.md` dan `ui/tokens.md`**: semua warna, font, dan jarak dari token. Dilarang menulis kode warna langsung di komponen.

**4. Bangun** dengan data contoh dulu, supaya pemilik bisa mengecek tampilannya sebelum disambung ke data asli. Siapkan tiga keadaan: memuat, kosong, dan error.

**5. Perbarui `ui/registry.md`** untuk setiap komponen baru.

## Boleh melewati langkah 1 jika
- Komponennya dasar tanpa perubahan visual (mis. tombol bawaan library UI), ATAU
- Pemilik di pesan yang sama berkata "tanpa referensi, pakai rules saja".

Perintah singkat seperti "buatkan halaman settings" **bukan** izin untuk melewati langkah 1.
