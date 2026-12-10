# Glossary

Definisi istilah teknis dan istilah domain yang dipakai di project ini, supaya tim, stakeholder, dan Claude memakai bahasa yang sama. Claude menambahkan entri saat istilah pertama kali muncul. Urutkan sesuai abjad.

Format: **Istilah**: definisi 1–2 kalimat. *Di project ini:* peran atau lokasinya.

Istilah teknis dan nama tools ditulis dalam bahasa Inggris sebagai entri utama. Padanan Indonesia boleh di dalam kurung bila membantu pencarian, mis. **Eyedropper (pipet)**.

---

**Acceptance criteria (AC, kriteria penerimaan)**: daftar perilaku bernomor yang harus terbukti benar sebelum sebuah fitur dianggap selesai. Setiap poin bisa dijawab ya atau tidak. *Di project ini:* ditulis di rencana fitur `context/features/NN-*.md`, disetujui pemilik sebelum kode dibuat, lalu dipakai untuk test, verifikasi sendiri, review, dan langkah cek pemilik.

**Agent Skill**: petunjuk kerja yang dibaca Claude sebelum mengerjakan tugas tertentu. *Di project ini:* perintah seperti `/new-feature` adalah skill milik project; skill resmi dari pembuat teknologi dicatat di `context/library-docs.md`.

**Asumsi**: status Kartu Keputusan untuk pilihan yang dipakai sementara sebelum diputuskan pemilik. *Di project ini:* dicatat di `context/decisions.md` dan diingatkan di setiap `/start-session`.

**Code review**: pemeriksaan kode oleh pihak yang tidak ikut menulisnya, untuk menangkap bug, celah keamanan, dan penyimpangan dari rencana. Temuan diberi tingkat **Blocker** (wajib diperbaiki), **Major** (sebaiknya diperbaiki), **Minor** (boleh menyusul), dan **Nit** (soal selera). *Di project ini:* dijalankan lewat `/review` oleh subagent dengan konteks baru, dan hasilnya disimpan di `context/reviews/`.

**Headless browser**: browser yang berjalan tanpa jendela, dikendalikan oleh program seperti Playwright. *Di project ini:* dipakai Claude untuk mencoba tampilan dan mengambil screenshot saat verifikasi sendiri.

**Subagent**: Claude kedua yang dijalankan untuk satu tugas, tanpa mengetahui isi percakapan yang sedang berlangsung. *Di project ini:* menjadi reviewer di `/review`, supaya penilaiannya tidak terpengaruh oleh penulis kode.

**Verdict**: kesimpulan akhir sebuah review: *Approve* (aman), *Approve with nits* (aman, ada catatan kecil), *Changes requested* (ada Major), atau *Blocked* (ada Blocker).
