---
name: audit
description: Memeriksa perubahan terbaru terhadap CLAUDE.md, code-standards, testing, gerbang UI, dan keputusan yang tercatat - untuk menangkap pattern drift. Gunakan saat hasil kerja terasa melenceng, sebelum merge, atau secara berkala.
---

Fokus `/audit` adalah kepatuhan pada aturan project. Untuk mencari bug dan celah keamanan dengan reviewer independen, pakai `/review`.

1. Baca ulang `CLAUDE.md`, `context/code-standards.md`, `context/testing.md`, `context/ui/rules.md`, `context/decisions.md`, dan aturan di `packs/<stack>/`.
2. Lihat perubahan yang diaudit: `git diff $(git merge-base main HEAD)`, ditambah file baru yang belum dikenal git (`git ls-files --others --exclude-standard`), karena `git diff` tidak menampilkannya.
3. Jalankan semua pemeriksaan otomatis.
4. Laporkan temuan dalam tabel: **aturan yang dilanggar · lokasi · dampak · usulan perbaikan**. Urutkan dari yang paling serius. Ringkasan untuk pemilik produk di atas, detail teknis di bawahnya.
5. Perbaiki hanya setelah pemilik setuju. Pelanggaran yang tidak diperbaiki: catat alasannya di `progress-tracker.md`.
