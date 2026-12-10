---
name: decide
description: Menyajikan pilihan teknis kepada pemilik produk sebagai Kartu Keputusan - ringkas, bebas jargon, satu rekomendasi dengan trade-off, dan biaya bila diganti nanti. Gunakan setiap ada pilihan teknologi, layanan, struktur data, keamanan, atau biaya.
argument-hint: "[pilihan yang perlu diputuskan]"
---

Pilihan yang diputuskan: $ARGUMENTS

1. Pahami konteksnya dari `context/` (overview, tech-stack, decisions). Kalau topiknya sudah pernah diputuskan, tunjukkan kartu lamanya.
2. Riset jika perlu: versi terbaru, biaya, dan status perawatan dari sumber resmi. Jangan mengandalkan ingatan untuk harga atau versi.
3. Sajikan kartu ke pemilik:

```
### Kartu Keputusan: [judul]
**Masalahnya:** [1–2 kalimat, bebas jargon]
**Pilihan:**
1. **[A]**: [apa itu, dengan contoh konkret]. ✅ [kelebihan] · ⚠️ [kekurangan] · 💰 [biaya]
2. **[B]**: ...
**Rekomendasi saya: [A]**, karena [alasan yang terkait dengan tujuan project].
**Kalau nanti mau ganti:** Mudah / Sedang / Sulit, karena [...]
Balas "setuju", atau tanyakan apa pun.
```

Aturan:
- Maksimal 3 pilihan. Sertakan "tidak memakai apa-apa" jika itu masuk akal.
- Setiap istilah dijelaskan atau ditautkan ke `glossary.md`.
- Jujur soal ketidakpastian.

4. Setelah pemilik menjawab: catat di `context/decisions.md` (nomor K-xxx berikutnya; pemilik menjawab "lanjut dulu" → status `Asumsi`, kecuali menyangkut data pengguna, keamanan, atau biaya, yang harus diputuskan dulu; mengesahkan Asumsi lama → perbarui kartu yang sama), perbarui `tech-stack.md` jika teknologinya berubah, dan tambahkan istilah baru ke `glossary.md`.
