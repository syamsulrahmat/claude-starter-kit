---
name: build-ui
description: Membuat layar atau komponen tampilan dengan gerbang referensi desain wajib, pemakaian ulang dari registry, dan token desain. Gunakan setiap kali membuat atau mengubah tampilan.
argument-hint: "[nama layar atau komponen]"
---

Yang dibuat: $ARGUMENTS

1. Baca `context/ui/workflow.md` sepenuhnya, lalu ikuti checklist-nya **berurutan**.
2. Cari referensi di `context/designs/`. Ada: buka gambarnya dan deskripsikan singkat sebagai konfirmasi. Tidak ada: BERHENTI dan tanyakan sesuai template di workflow.md. Jangan menulis kode sebelum dijawab.
3. Cek `context/ui/registry.md` untuk komponen yang bisa dipakai ulang.
4. Baca `context/ui/rules.md`, `context/ui/tokens.md`, dan aturan UI di `packs/<stack>/`.
5. Sampaikan rencana singkat (komponen baru vs dipakai ulang, lokasi file), lalu bangun dengan data contoh. Siapkan keadaan memuat, kosong, dan error. Penuhi aturan aksesibilitas di rules.md.
6. Selesai: perbarui `ui/registry.md`, lalu beri pemilik langkah cek visual yang konkret.
