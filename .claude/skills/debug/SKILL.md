---
name: debug
description: Mencari akar masalah sebuah error secara sistematis - reproduksi, hipotesis, bukti, perbaikan minimal, test regresi - dengan aturan eskalasi setelah 2 kali gagal. Gunakan saat ada bug, error, atau perilaku aneh, dan saat perbaikan berulang kali tidak berhasil.
argument-hint: "[gejala, langkah yang dilakukan, pesan error atau screenshot]"
---

Masalah: $ARGUMENTS

## Langkah
1. **Pahami gejalanya.** Apa yang diharapkan dan apa yang terjadi? Langkah apa yang memicunya? Kalau pemilik memberi screenshot, baca teksnya. Informasi kurang? Tanyakan maksimal 2 hal.
2. **Reproduksi.** Usahakan masalahnya terjadi lagi secara pasti, idealnya dengan test kecil yang gagal.
3. **Hipotesis.** Tulis 1–3 kemungkinan penyebab, masing-masing dengan bukti pendukung atau pembantah.
4. **Kumpulkan bukti** sebelum mengubah kode: log sementara di titik-titik kunci, baca kode terkait, cek dokumentasi resmi untuk API yang dipakai. Jika gagal tanpa pesan apa pun, tambahkan log bertahap untuk melihat sampai mana kode berjalan.
5. **Perbaiki akar masalahnya** dengan perubahan sekecil mungkin. Jangan merapikan hal lain.
6. **Buktikan:** test yang tadi gagal sekarang lulus, dan semua pemeriksaan hijau. Hapus log sementara.
7. **Laporkan** dengan bahasa awam: penyebabnya apa, apa yang diubah, dan cara pemilik mengecek.
8. Catat di `context/lessons-learned.md` jika ada pelajarannya.

## Aturan eskalasi
Jika pendekatan yang sama sudah gagal **2 kali**:
- **Berhenti.** Jangan menebak variasi berikutnya, dan jangan mengklaim "sudah diperbaiki" tanpa bukti.
- Buat **Ringkasan Masalah** untuk sesi baru:
  ```
  ## Ringkasan Masalah
  Gejala: ...
  Cara reproduksi: ...
  Sudah dicoba (dan hasilnya): 1. ... 2. ...
  Hipotesis tersisa: ...
  File terkait: ...
  ```
- Sarankan pemilik membuka **sesi baru** dan menempelkan ringkasan itu. Konteks yang bersih sering langsung menemukan masalahnya.
