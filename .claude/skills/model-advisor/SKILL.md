---
name: model-advisor
description: Menyarankan model Claude (dan tingkat effort) yang paling cocok untuk sebuah tugas - menimbang risiko salah, ketidakjelasan, ukuran pekerjaan, kecepatan, dan biaya - lalu memberi satu rekomendasi beserta trade-off. Gunakan sebelum memulai tugas besar, saat memilih model untuk subagent, atau saat pemilik bertanya "pakai model apa untuk ini?".
argument-hint: "[tugas yang akan dikerjakan, atau kosongkan untuk menilai rencana fitur saat ini]"
---

Tugas yang dinilai: $ARGUMENTS

Skill ini **hanya menyarankan**. Jangan mengganti model, mengubah pengaturan, atau memulai tugasnya. Pemilik yang memutuskan dan mengganti sendiri.

## 1. Pahami tugasnya

Kalau $ARGUMENTS kosong, ambil fitur aktif dari `context/progress-tracker.md` dan file rencananya di `context/features/`. Baca seperlunya saja. Kalau tugasnya masih kabur, tanyakan maksimal 1–2 hal.

## 2. Cek model yang tersedia sekarang, jangan dari ingatan

Daftar model, ID, harga, dan batasnya berubah. Sebelum merekomendasikan nama model:
- Pakai skill `claude-api` atau dokumentasi resmi Anthropic untuk daftar model dan harga terbaru.
- Lihat model yang sedang dipakai sesi ini (ada di system prompt) dan apakah `/model` menawarkan pilihan lain.
- Kalau tidak bisa memastikan, katakan terus terang dan rekomendasikan berdasarkan **tingkat** (lihat tabel), bukan nama.

## 3. Nilai tugas dengan 5 pertanyaan

| Pertanyaan | Condong ke model besar bila | Condong ke model kecil bila |
| :--- | :--- | :--- |
| **Biaya salah**: seberapa mahal kalau hasilnya keliru? | Data pengguna, keamanan, uang, migrasi, sulit dibatalkan | Mudah dicek dan dibatalkan |
| **Ketidakjelasan**: apakah jawabannya sudah jelas? | Banyak pilihan, perlu menimbang trade-off, desain baru | Aturannya sudah tertulis, tinggal menjalankan |
| **Cakupan**: seberapa banyak yang harus dipegang sekaligus? | Banyak file saling terkait, alur panjang | Satu file atau satu perubahan kecil |
| **Verifikasi**: apakah ada test atau cek otomatis yang menangkap salah? | Tidak ada, hanya penilaian | Ada, hasilnya langsung ketahuan |
| **Volume dan kecepatan**: banyak kali diulang, atau pemilik menunggu? | Jarang dan penting | Sering, atau butuh respons cepat |

## 4. Pemetaan awal per jenis tugas

Ini titik tolak, bukan aturan mutlak. Sesuaikan dengan hasil bagian 3.

| Jenis tugas | Tingkat model | Effort | Catatan |
| :--- | :--- | :--- | :--- |
| Keputusan arsitektur, Kartu Keputusan (`/decide`), rencana fitur | Terbesar | Tinggi | Salah di sini mahal di semua langkah berikutnya |
| Debugging yang sudah gagal 2 kali (`/debug`, eskalasi) | Terbesar | Tinggi | Hindari mengulang variasi di model yang sama tanpa bukti baru |
| Review keamanan atau review sebelum merge (`/review`, `/audit`) | Terbesar, konteks baru | Tinggi | Reviewer sebaiknya bukan sesi yang menulis kodenya |
| Membangun fitur yang rencananya sudah jelas (`/new-feature`) | Menengah | Sedang | Naikkan bila menyentuh keamanan, data, atau banyak modul |
| Menulis test dari acceptance criteria | Menengah | Sedang | Test yang lemah memberi rasa aman palsu, jadi jangan terlalu kecil |
| Membuat tampilan (`/build-ui`) | Menengah | Sedang | Naikkan bila interaksinya rumit |
| Perbaikan kecil, rename, format, perubahan mekanis | Terkecil | Rendah | Cek otomatis sudah cukup menjaga mutu |
| Dokumen rutin: `progress-tracker`, `glossary`, ringkasan sesi (`/end-session`) | Terkecil | Rendah | Hanya merapikan fakta yang sudah ada |
| Mencari file atau menjelajah kode (subagent Explore) | Terkecil | Rendah | Hasilnya ringkasan, bukan keputusan |
| Penjelasan untuk pemilik (`/explain`) | Terkecil sampai menengah | Rendah | Naik bila topiknya halus atau berisiko |

Tingkat → nama model: cocokkan dengan daftar terbaru dari bagian 2. Sebut nama dan ID yang benar-benar ada.

## 5. Sajikan sebagai Kartu Saran

```
### Saran Model: [tugas]
**Rekomendasi saya: [model] dengan effort [tingkat]**, karena [1–2 alasan dari 5 pertanyaan di atas, terkait tugas ini].
**Trade-off:** ✅ [yang didapat] · ⚠️ [yang dikorbankan: biaya, kecepatan, atau risiko]
**Kapan naik ke model lebih besar:** [pemicu konkret, misalnya "bila test gagal 2 kali"]
**Kapan turun ke model lebih kecil:** [pemicu konkret, bila ada]
**Cara menerapkan:** `/model` di sesi ini, atau [model] untuk subagent tertentu.
```

Aturan:
- **Satu rekomendasi**, bukan daftar pilihan. Alternatif cukup disebut dalam trade-off.
- Untuk tugas besar yang terdiri atas beberapa fase, beri satu baris per fase (misalnya Rencana → Bangun → Review), bukan satu model untuk semuanya.
- Jangan menjanjikan angka harga atau kecepatan yang tidak kamu verifikasi di bagian 2. Tulis "perkiraan" bila memang perkiraan.
- Jujur bila ragu. Lebih baik "belum yakin, coba model menengah dulu dan naik bila X" daripada keyakinan palsu.
- Ini saran, bukan Kartu Keputusan teknis. Tidak perlu dicatat di `decisions.md`, kecuali pemilik ingin menjadikannya aturan tetap project (misalnya "review selalu di model terbesar"); kalau begitu, jalankan `/decide`.
