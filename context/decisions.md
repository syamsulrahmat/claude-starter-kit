# Keputusan

Setiap keputusan penting dicatat sebagai **Kartu Keputusan** setelah pemilik menyetujuinya, atau dengan status **Asumsi** bila belum diputuskan. Yang terbaru di atas. Kartu tidak dihapus: jika keputusan berubah, buat kartu baru yang menyebut kartu lama.

## Format Kartu Keputusan

```markdown
### K-001 — [judul singkat]
**Tanggal:** YYYY-MM-DD · **Status:** Disetujui / Asumsi / Diganti oleh K-00X
**Masalahnya:** satu-dua kalimat, bebas jargon.
**Pilihan:**
1. [A]: penjelasan singkat + contoh konkret. Plus / minus.
2. [B]: ...
**Rekomendasi Claude:** [A], karena ...
**Keputusan pemilik:** [A]
**Mahal kalau diganti nanti?** Mudah / Sedang / Sulit, karena ...
**Dampak:** apa yang berubah di project.
```

## Status Asumsi
Dipakai saat pemilik meminta "lanjut dulu" sebelum sebuah pilihan besar diputuskan. Tebakannya tetap dicatat sebagai kartu, supaya tidak hilang di chat:
- **Keputusan pemilik** diisi "Belum, sementara memakai [A]", dan **Dampak** menyebut fitur yang dibangun di atasnya.
- Tidak boleh dipakai untuk data pengguna, keamanan, atau biaya. Untuk ketiganya, tunggu keputusan.
- Asumsi tidak menghalangi fitur dinyatakan selesai, tetapi muncul di setiap `/start-session` sampai diputuskan. Setelah itu, ubah Status kartu yang sama menjadi Disetujui, atau Diganti bila pilihannya lain.

---

_Belum ada keputusan._
