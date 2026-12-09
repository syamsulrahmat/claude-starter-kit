---
name: review
description: Review kode dengan "mata segar" sebelum hasil diserahkan ke pemilik atau dibuka PR - subagent dengan konteks baru memeriksa kebenaran, keamanan, dan kesesuaian dengan rencana fitur, lalu menulis temuan berperingkat (Blocker, Major, Minor, Nit). Tidak mengubah kode. Gunakan di akhir setiap fitur, atau kapan saja sebelum merge.
argument-hint: "[kosong = perubahan di branch ini, atau nomor fitur]"
---

Target: $ARGUMENTS

Penulis kode bukan reviewer terbaik untuk kodenya sendiri. Karena itu review dijalankan oleh subagent yang **tidak membawa konteks sesi ini**.

1. **Cakupan:** perubahan di branch ini terhadap `main` (`git diff main...HEAD`) ditambah perubahan yang belum di-commit. Catat jumlah file. Tidak ada perubahan → berhenti dan katakan itu.
2. **Bahan untuk reviewer** (kirim path-nya saja, bukan isinya):
   - `.claude/skills/review/guide.md` (wajib dibaca penuh oleh reviewer)
   - rencana fitur di `context/features/NN-*.md` bila ada (acceptance criteria dan daftar file adalah kontraknya)
   - `CLAUDE.md`, `context/code-standards.md`, `context/testing.md`, `context/decisions.md`, dan aturan di `packs/<stack>/`
3. **Jalankan reviewer** sebagai subagent baru (tipe umum, bukan fork, karena fork membawa konteks sesi ini). Instruksikan:
   - baca `guide.md` penuh, lalu bahan lain sesuai kebutuhan;
   - periksa diff dari langkah 1;
   - **jangan mengubah file apa pun** selain file temuan;
   - tulis temuan ke `context/reviews/<nama-branch>-<YYYY-MM-DD>.md` (ganti `/` di nama branch dengan `-`), lalu balas hanya dengan blok ringkasan dari `guide.md`.

   Subagent tidak tersedia? Lakukan review sendiri dengan membaca `guide.md` dan diff dari awal, lalu tulis di file temuan: *"Review tidak independen: dilakukan di sesi yang sama."*
4. **Periksa ulang** setiap Blocker dan Major: buka file dan baris yang disebut, lalu pastikan temuannya nyata. Temuan yang keliru → tambahkan `**Ditolak:** [alasan]` di bawahnya di file temuan. Jangan menerima atau menolak temuan tanpa membaca kodenya.
5. **Laporkan** ke pemilik secara ringkas dan bebas jargon: verdict, jumlah temuan per tingkat, setiap Blocker dan Major dalam satu kalimat beserta usulan perbaikannya, dan path file temuan.
6. **Perbaikan:**
   - Dipanggil dari `/new-feature` → Blocker dan Major di dalam scope fitur boleh langsung diperbaiki (lihat langkah 8 di sana).
   - Selain itu → perbaiki hanya setelah pemilik setuju. Temuan yang sengaja tidak diperbaiki: catat alasannya di file temuan.
