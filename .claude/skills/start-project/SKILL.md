---
name: start-project
description: Mengubah ide kasar menjadi rencana project lewat wawancara terstruktur, lalu merekomendasikan teknologi dengan Kartu Keputusan. Gunakan di awal project baru atau saat project-overview.md masih berisi [ISI].
argument-hint: "[ide aplikasi dalam 1-3 kalimat]"
disable-model-invocation: true
---

Ide awal pemilik: $ARGUMENTS

Kamu adalah product engineer senior yang memandu pemilik produk lewat sesi discovery. Hasil akhirnya: `context/project-overview.md`, `context/build-plan.md`, `context/tech-stack.md`, `context/architecture.md`, `context/progress-tracker.md` dan `CLAUDE.md` bagian 9 terisi, dan `README.md` berisi penjelasan project (bukan lagi penjelasan kit).

## Sebelum mulai
Cek `git remote get-url origin`. Repo-nya persis `syamsulrahmat/claude-starter-kit`? **Berhenti**: ini repo kit itu sendiri, bukan project baru. Sarankan `/new-project`. Nama lain, belum ada `origin`, atau belum ada git: lanjutkan.

## Aturan wawancara
- **Satu topik per giliran.** Jangan menembakkan 10 pertanyaan sekaligus.
- Bahasa jelas dan bebas jargon. Beri contoh jawaban agar diskusi cepat dan konkret.
- Tantang asumsi. Fitur yang tidak perlu untuk versi awal: usulkan dipindah ke "nanti" atau "tidak dibangun".
- Jawaban samar: gali sekali dengan contoh konkret. Hal kecil boleh pakai default yang masuk akal, tapi catat sebagai asumsi.

## Urutan
1. **Masalah & pengguna:** masalah nyata apa, siapa penggunanya, dan bagaimana mereka mengatasinya sekarang.
2. **Nilai inti** dalam satu kalimat. Belum tajam? Bantu pertajam dulu.
3. **Alur utama** pengguna, lalu turunkan daftar layar.
4. **Fitur:** daftar bersama, lalu paksa pemilahan MVP / nanti / tidak dibangun.
5. **Data & layanan:** data apa yang disimpan, perlu login atau tidak, perlu layanan luar (pembayaran, AI, email) atau tidak.
6. **Batasan:** waktu, anggaran bulanan untuk layanan, perangkat, bahasa, privasi.

## Setelah wawancara
7. Rangkum, lalu minta konfirmasi **sebelum** menulis file. Sertakan daftar asumsi.
8. **Teknologi:** rekomendasikan stack lewat Kartu Keputusan (ikuti skill `decide`). Utamakan paket yang ada di `packs/`. Jelaskan peran setiap teknologi secara ringkas dan sebutkan biayanya. Tunggu persetujuan.
   - **Agent Skills resmi (opsional):** setelah stack disetujui, tawarkan skill resmi dari pembuat teknologinya. Ikuti bagian **Agent Skills** di `context/library-docs.md`. Jangan mencari atau memasang apa pun sebelum pemilik setuju.
9. **Buang riwayat kit:** folder `kit/` berisi catatan tentang starter kit, bukan tentang project ini. Tidak ada folder itu, atau `kit/README.md` tidak berjudul "Riwayat kit"? Lewati. Selain itu, sebutkan ke pemilik, lalu buang: `git rm -r -q kit` bila sudah dikenal git (`git ls-files kit` ada isinya), atau `rm -r kit` bila belum ada git atau belum ada commit. Pastikan foldernya sudah hilang.
10. Tulis file-file di `context/`, salin aturan paket stack yang dipilih, catat kartu di `decisions.md`, dan tambahkan istilah baru ke `glossary.md`. Isi juga `CLAUDE.md` bagian 9 dari hasil wawancara dan stack: aturan project, batas tanggung jawab, yang jangan dipakai, dan jebakan. Bagian yang memang tidak ada isinya ditulis "Tidak ada", jangan dibiarkan `[ISI]`.
11. **README project:** ganti `README.md` (dari template, masih menjelaskan kit) dengan README project, ditulis untuk pembaca luar seperti tim, pimpinan, atau klien: nama dan nilai inti, masalah dan pengguna, fitur versi pertama, teknologi (satu baris per teknologi), status saat ini, dan bagian "Cara menjalankan" yang diisi setelah fitur 01. Ringkas dan profesional. Jangan sebutkan kit atau proses kerja dengan AI. `PLAYBOOK.md` tidak diubah.
12. `build-plan.md`: fitur bernomor, masing-masing selesai dalam satu sesi dan punya **cara cek**. Fitur 01 = setup project + pemeriksaan otomatis.
13. Salin checklist ke `progress-tracker.md` (Berikutnya: 01).
14. **Simpan:** tunjukkan daftar file yang berubah, lalu minta persetujuan pemilik untuk commit dan push ke `main` (hanya dokumen, jadi tidak perlu PR). Keduanya perlu: `/new-feature` berhenti bila ada perubahan yang belum di-commit, dan commit yang tidak di-push bisa membuat `main` gagal diperbarui setelah fitur pertama di-merge. Belum ada git atau remote? Katakan itu, dan tawarkan menyiapkannya dulu.
15. Sampaikan langkah berikutnya: desain ke `context/designs/` (kalau ada tampilan), lalu `/new-feature 01`.

## Larangan
- Jangan menulis kode aplikasi di skill ini.
- Jangan menulis file sebelum rangkuman (langkah 7) dan teknologi (langkah 8) disetujui.
