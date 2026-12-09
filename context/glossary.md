# Glossary

Definisi istilah teknis dan istilah domain yang dipakai di project ini, supaya tim, stakeholder, dan Claude memakai bahasa yang sama. Claude menambahkan entri saat istilah pertama kali muncul. Urutkan sesuai abjad.

Format: **Istilah**: definisi 1–2 kalimat. *Di project ini:* peran atau lokasinya.

Istilah teknis dan nama tools ditulis dalam bahasa Inggris sebagai entri utama. Padanan Indonesia boleh di dalam kurung bila membantu pencarian, mis. **Eyedropper (pipet)**.

---

**Acceptance criteria (AC, kriteria penerimaan)**: daftar perilaku bernomor yang harus terbukti benar sebelum sebuah fitur dianggap selesai. Setiap poin bisa dijawab ya atau tidak. *Di project ini:* ditulis di rencana fitur `context/features/NN-*.md`, disetujui pemilik sebelum kode dibuat, lalu dipakai untuk test, verifikasi sendiri, review, dan langkah cek pemilik.

**Code review**: pemeriksaan kode oleh pihak yang tidak ikut menulisnya, untuk menangkap bug, celah keamanan, dan penyimpangan dari rencana. Temuan diberi tingkat **Blocker** (wajib diperbaiki), **Major** (sebaiknya diperbaiki), **Minor** (boleh menyusul), dan **Nit** (soal selera). *Di project ini:* dijalankan lewat `/review` oleh subagent dengan konteks baru, dan hasilnya disimpan di `context/reviews/`.
