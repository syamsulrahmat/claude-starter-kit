# Packs: paket per stack teknologi

Kit inti berlaku untuk semua project. Setiap paket menambahkan hal-hal khusus untuk satu jenis teknologi:
- aturan kode tambahan,
- catatan library yang sering dihalusinasi AI,
- **pemeriksa otomatis** (format, lint, CI) siap pakai.

| Paket | Cocok untuk | Status |
| :--- | :--- | :--- |
| [`web-vite-react`](./web-vite-react/) | Aplikasi web yang berjalan sepenuhnya di browser (tanpa server sendiri). Contoh: ArchViz Studio | Dipakai |
| [`web-fullstack`](./web-fullstack/) | Aplikasi web dengan server sendiri: database, login, atau upload file. Backend dipilih per project (self-host di Unraid untuk aplikasi pribadi) | Ringkasan |

**Cara pakai:** saat `/start-project`, Claude merekomendasikan paket lewat Kartu Keputusan. Setelah disetujui, Claude:
1. menyalin isi `files/` ke root project,
2. menggabungkan `settings.json` paket ke `.claude/settings.json`,
3. menambahkan aturan paket ke `context/`.

Paket baru dibuat hanya ketika project nyata membutuhkannya.
