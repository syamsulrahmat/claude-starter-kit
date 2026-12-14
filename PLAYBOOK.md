# Playbook

Panduan langkah demi langkah untuk membangun project bersama Claude, dengan prompt yang siap disalin.

**Aturan emas:** jangan melompati tahap. Revisi di atas kertas itu murah; revisi setelah kode jadi itu mahal.

---

## Tahap 0: Persiapan (sekali per project)

1. Buat repo baru dari template ini (tombol **Use this template** di GitHub), lalu salin ke komputer atau server Anda.
2. Buka folder project di VS Code, lalu buka Claude Code.

## Tahap 1: Ide → Rencana

```
/start-project [ceritakan ide Anda dalam 1–3 kalimat]
```

Claude akan mewawancarai Anda satu topik per giliran: masalah, pengguna, alur, fitur awal, data, dan batasan. Setelah itu Claude merangkum, meminta persetujuan, lalu menulis rencana. Claude juga merekomendasikan teknologi lewat **Kartu Keputusan**.

**Sebelum lanjut, pastikan:**
- [ ] `context/project-overview.md` terisi, termasuk bagian **Tidak Dibangun**
- [ ] `context/build-plan.md` berisi fitur bernomor (01, 02, …)
- [ ] `context/tech-stack.md` terisi, dan Anda paham kenapa setiap teknologi dipilih
- [ ] Anda sudah membaca ulang semuanya dan setuju
- [ ] Hasilnya sudah di-commit dan di-push ke `main` (Claude meminta persetujuan Anda di akhir `/start-project`)

## Tahap 2: Desain (kalau ada tampilan)

Taruh gambar referensi di `context/designs/` (screenshot, export Figma, atau desain dari Claude Design), lalu:

```
Baca semua gambar di context/designs/. Ambil warna, font, jarak, dan sudut membulat yang berulang, lalu isi context/ui/tokens.md dan context/ui/rules.md. Tunjukkan dulu ke saya sebelum menyimpan, dan tandai nilai yang kamu ragukan. Setelah saya setuju, commit dan push ke main.
```

## Tahap 3: Fondasi (fitur 01)

```
/new-feature 01
```

Biasanya ini menyiapkan kerangka project dan pemeriksaan otomatis. Claude akan memberi langkah untuk Anda cek sendiri, misalnya "buka alamat ini, harusnya muncul halaman kosong berwarna X".

## Tahap 4: Siklus utama (ulangi per fitur)

1. **Satu sesi untuk satu fitur.** Buka sesi baru, lalu ketik:
   ```
   /start-session
   /new-feature [nomor]
   ```
2. **Baca rencananya.** Claude menulis rencana fitur di `context/features/NN-nama-singkat.md`, lalu berhenti dan meminta persetujuan. Bagian terpenting untuk Anda:
   - **Di luar scope**: apa yang sengaja belum dikerjakan.
   - **Acceptance criteria** (AC-1, AC-2, …): daftar perilaku yang harus terbukti. Ini kontraknya. Kalau ada yang kurang, salah, atau berlebihan, koreksi sekarang, karena mengubahnya di atas kertas jauh lebih murah.
   - **Asumsi**: tebakan Claude yang perlu Anda luruskan.

   Balas "setuju", atau minta perubahan.
3. Kalau Claude berhenti dan bertanya di tengah jalan, itu memang disengaja. Jawab pertanyaannya.
4. Sebelum melapor, Claude **mencoba sendiri** setiap AC dan menjalankan **review** oleh reviewer dengan konteks baru. Laporan yang Anda terima berisi hasil review dan langkah cek per AC.
5. **Verifikasi** hasilnya mengikuti langkah dari Claude sebelum menyetujui.
6. Setelah Anda menyatakan sesuai, tutup catatan sesi dengan:
   ```
   /end-session
   ```
   Jalankan ini **sebelum** merge, supaya catatannya ikut masuk ke PR yang sama.
7. **Kirim.** Claude mengusulkan urutan push → PR → merge → deploy, lalu menjalankannya setelah Anda setuju. Kalau Claude tidak diizinkan melakukan merge, Anda akan diberi link PR: klik **Merge pull request**, lalu **Delete branch**, lalu balas "sudah di-merge". Jangan lewati kabar ini: Claude perlu mengambil versi terbaru dari GitHub sebelum fitur berikutnya dimulai.

**Kapan membuka sesi baru:** semua status tersimpan di file, jadi sesi baru tidak kehilangan apa pun. Percakapan yang panjang justru membuat Claude lebih mudah lupa aturan dan lebih boros kuota. Jalankan `/end-session`, lalu buka sesi baru:
- setiap pindah ke fitur lain;
- setelah rencana fitur besar disetujui, sebelum kodenya dibangun;
- saat Claude mulai mengulang kesalahan yang sama.

Satu repo, satu sesi yang mengubah file. Dua sesi sekaligus di repo yang sama bisa saling menimpa.

**Checklist per fitur:**
- [ ] Anda sudah menyetujui rencana fitur (termasuk acceptance criteria)
- [ ] Pemeriksaan otomatis hijau
- [ ] Claude sudah membuktikan setiap AC, dan setiap Blocker dan Major dari review sudah beres
- [ ] Anda sudah mencoba sendiri dan hasilnya sesuai
- [ ] Progres tercatat
- [ ] Titik simpan (commit) dibuat
- [ ] Sudah dikirim: PR di-merge ke `main`

---

## Prompt situasional

**Melanjutkan di sesi baru:**
```
/start-session
```

**Ada pilihan teknis yang perlu diputuskan:**
```
/decide [jelaskan pilihannya, misalnya: perlu login pengguna atau tidak?]
```

**Butuh penjelasan istilah atau teknologi:**
```
/explain [istilah atau teknologi]
```

**Bingung memilih model untuk sebuah tugas:**
```
/model-advisor [tugas yang akan dikerjakan]
```

**Ada error:**
```
/debug [apa yang terjadi, langkah yang Anda lakukan, dan pesan error atau screenshot]
```

**Claude mulai melenceng dari aturan:**
```
/audit
```

**Ingin pemeriksaan kedua sebelum merge (bug dan keamanan):**
```
/review
```
Reviewer dengan konteks baru memeriksa perubahan di branch ini, lalu menulis temuan berperingkat: 🔴 Blocker (wajib diperbaiki), 🟠 Major (sebaiknya diperbaiki), 🟡 Minor, ⚪ Nit. Temuan yang ditolak Claude ikut dilaporkan beserta alasannya, dan kode tidak diubah tanpa persetujuan Anda.

Jalankan **sebelum** merge. Kalau perubahannya sudah di-merge, sebut nomor PR-nya: `/review PR 2`.

**Mau menambah library atau layanan baru:**
```
Saya ingin memakai [nama] untuk [kebutuhan]. Sebelum memasang: jelaskan singkat apa itu, cek versi terbaru dan dokumentasi resminya, sebutkan biaya dan risikonya, lalu buat Kartu Keputusan. Setelah saya setuju dan selesai dipasang, catat di context/library-docs.md.
```

**Tampilan belum sesuai desain:**
```
Halaman [nama] belum sesuai context/designs/[file]. Sebutkan perbedaannya satu per satu, lalu perbaiki. Jangan mengubah bagian lain.
```

**Sesi terasa berputar-putar (Claude bilang "sudah diperbaiki" tapi tetap rusak):**
1. Ketik `/debug`, lalu minta Claude membuat **ringkasan masalah**.
2. Buka **sesi baru** dan tempel ringkasan itu.
3. Setelah ketemu solusinya, minta penjelasannya dan catat di `context/lessons-learned.md`.

---

## Anti-pattern (jangan lakukan)

- Meminta seluruh aplikasi dibangun sekaligus. Hasilnya volume kode besar yang tidak terverifikasi.
- Mengulang perbaikan tanpa diagnosis. Ikuti aturan eskalasi `/debug`.
- Satu sesi panjang untuk banyak fitur. Dokumen di `context/` adalah memorinya, jadi sesi boleh pendek.
- Menyetujui hasil tanpa mencobanya sendiri.
- Menyetujui rencana fitur tanpa membaca acceptance criteria-nya.
- Menutup sesi tanpa `/end-session`.
- Memasang library atau layanan tanpa Kartu Keputusan.

---

## Ringkasan

```
Tahap 0  buat repo dari template
Tahap 1  /start-project → rencana + teknologi disetujui
Tahap 2  desain → token tampilan
Tahap 3  /new-feature 01 → fondasi dicek
Tahap 4  ulangi: /start-session → /new-feature N → setujui rencana → cek sendiri → /end-session → kirim (PR)
```
