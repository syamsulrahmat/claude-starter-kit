---
name: explain
description: Menjelaskan istilah, teknologi, atau bagian kode kepada pemilik produk secara ringkas dengan contoh konkret, lalu mencatatnya di kamus project. Gunakan saat pemilik bertanya "apa itu X" atau saat istilah baru muncul.
argument-hint: "[istilah, teknologi, atau bagian kode]"
---

Yang ditanyakan: $ARGUMENTS

Jelaskan dalam 4 bagian pendek:
1. **Apa itu**: definisi 1–2 kalimat. Istilah lain yang dipakai ikut didefinisikan.
2. **Contoh konkret**: sebaiknya dari domain project (lihat `project-overview.md`).
3. **Di project ini**: dipakai atau tidak, untuk apa, dan di bagian mana.
4. **Perlu Anda pedulikan?**: apakah ada keputusan atau tindakan yang perlu diambil pemilik, atau cukup dipahami saja.

Lalu tambahkan atau perbarui entri di `context/glossary.md` (urutan abjad). Istilah teknis dan nama tools memakai nama bahasa Inggris sebagai entri utama, jangan diterjemahkan.

Untuk pertanyaan tentang bagian kode: jelaskan **apa yang dilakukannya dan kenapa**, bukan membaca kodenya baris per baris.
