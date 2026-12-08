# Code Standards

Standar umum untuk semua stack. Paket di `packs/<stack>/` menambahkan aturan spesifik. Tujuannya mencegah *pattern drift*: gaya kode yang bergeser dari sesi ke sesi.

## Mindset
- **Pahami dulu, baru tulis.** Baca konteks dan kode yang ada sebelum menambah kode baru.
- **Scope itu sakral.** Hanya kerjakan fitur yang aktif. Temuan di luar scope dicatat, bukan langsung dikerjakan.
- **Jelas lebih baik daripada pintar.** Kode harus bisa dibaca developer junior.
- **Kecil dan bertahap.** Perubahan kecil yang teruji, bukan perubahan besar sekaligus.
- **Gunakan ulang sebelum membuat baru.** Cari fungsi atau komponen yang sudah ada.

## Penamaan
- Nama menjelaskan **maksud**, bukan tipe: `loadRenderPasses`, bukan `handleData2`.
- Konsisten dengan konvensi paket stack (huruf besar/kecil, nama file).
- Kode, komentar, dan pesan commit dalam bahasa Inggris. Teks yang dilihat pengguna mengikuti bahasa aplikasi, tetapi **istilah teknis dan nama tools tetap bahasa Inggris** (mis. Eyedropper, Export, Layer). Kalimat penjelasan, pesan, dan tombol aksi mengikuti bahasa aplikasi.

## Struktur
- Satu file, satu tanggung jawab utama. Ratusan baris yang mencampur banyak hal berarti saatnya dipecah.
- Logika bisnis terpisah dari tampilan, supaya bisa dites tanpa tampilan.
- Tidak ada kode mati, kode yang di-comment-out, atau `TODO` tanpa catatan di tracker.

## Error
- Setiap operasi yang bisa gagal (file, jaringan, perangkat) ditangani.
- Pengguna melihat pesan yang bisa dipahami, bukan pesan error mentah.
- Error dicatat (log) dengan konteks: di mana dan data apa, supaya bisa dilacak.
- Jangan menelan error diam-diam (`catch {}` kosong) tanpa alasan tertulis.
- Tidak ada notifikasi "berhasil!" yang mengganggu. Beri tahu saat gagal.

## Keamanan & rahasia
- Rahasia (API key, password) hanya di `.env.*` yang tidak di-commit. Sediakan `.env.example` tanpa nilai.
- Validasi semua input dari luar: pengguna, file, jaringan.
- Data pribadi atau data klien hanya diproses sesuai `project-overview.md` (bagian Batasan).

## Dependensi
- Library baru wajib lewat Kartu Keputusan dan dicatat di `library-docs.md`.
- Pilih library yang terawat dan populer. Jangan tambah library untuk hal yang bisa diselesaikan dengan beberapa baris kode.

## Git
- Kerja di branch `feature/<nama>`. `main` selalu dalam keadaan jalan.
- Pesan commit memakai Conventional Commits, dalam bahasa Inggris: `feat: ...`, `fix: ...`, `docs: ...`, `refactor: ...`, `test: ...`, `chore: ...`.
- Satu commit, satu perubahan logis.
- Jangan commit `.env`, hasil build, `node_modules`, atau file besar (render, video).
