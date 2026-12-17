# Claude Starter Kit

Kerangka kerja untuk pengembangan produk bersama **Claude Code** yang terencana, terdokumentasi, dan dapat diaudit.

Kit ini bukan template kode. Isinya **aturan, alur kerja, dan dokumen** yang membuat Claude bekerja sebagai *technical lead* bersama pemilik produk:
- merencanakan setiap fitur secara tertulis, lengkap dengan acceptance criteria, dan menunggu persetujuan sebelum menulis kode,
- membuktikan sendiri setiap acceptance criteria dan meminta review dari reviewer independen sebelum menyerahkan hasil,
- menyajikan setiap keputusan teknis dengan rekomendasi, trade-off, dan biaya,
- menegakkan standar kode lewat pemeriksaan otomatis,
- mencatat keputusan dan progres, sehingga setiap sesi melanjutkan dari posisi yang jelas.

Hasilnya: pengembangan berbantuan AI yang konsisten antar sesi dan antar project, dengan dokumentasi yang siap ditunjukkan ke tim, klien, atau investor.

---

## Isi kit

```
AGENTS.md               Aturan utama (dibaca Codex dan agent lain); CLAUDE.md memuatnya untuk Claude
PLAYBOOK.md               Panduan Anda: tahapan project + prompt siap-copy
.claude/
  settings.json           Pengaman: perintah berbahaya diblokir
  skills/                 Alur kerja yang bisa dipanggil dengan /nama
context/                  "Memori" project, dibaca Claude sebelum bekerja
  project-overview.md     [ISI] Apa yang dibangun, untuk siapa, apa yang TIDAK dibangun
  tech-stack.md           Ringkasan teknologi untuk stakeholder
  architecture.md         Detail teknis untuk Claude
  build-plan.md           [ISI] Daftar fitur bernomor
  features/               Rencana tertulis per fitur, dengan acceptance criteria dan bukti verifikasi
  reviews/                Hasil /review (dibuat otomatis)
  progress-tracker.md     Posisi kerja saat ini (diperbarui tiap sesi)
  decisions.md            Kartu Keputusan: yang disetujui dan yang masih Asumsi
  glossary.md             Kamus istilah project
  code-standards.md       Standar kode (untuk Claude)
  testing.md              Definisi "selesai" dan cara menguji
  library-docs.md         Catatan library dan Agent Skills, mencegah Claude mengarang
  lessons-learned.md      Pelajaran dari kesalahan, untuk memperbaiki kit
  ui/                     Aturan tampilan: workflow, rules, tokens, registry
  designs/                Gambar referensi desain
packs/                    Tambahan per jenis teknologi (pilih yang dipakai)
global-skills/            Perintah yang dipasang sekali per komputer (/new-project)
kit/                      Riwayat kit ini sendiri; dibuang /start-project di project baru
```

## Skills (perintah alur kerja)

Ketik di Claude Code:

| Perintah | Kapan dipakai |
| :--- | :--- |
| `/start-project` | Project baru: Claude mewawancarai Anda, lalu menyusun rencana |
| `/start-session` | Setiap membuka sesi: Claude membaca progres dan mengonfirmasi rencana hari ini |
| `/new-feature 03` | Mengerjakan satu fitur bernomor sampai tuntas |
| `/decide` | Ada pilihan teknis: Claude membuat Kartu Keputusan |
| `/explain` | Penjelasan ringkas sebuah istilah, teknologi, atau bagian kode |
| `/model-advisor` | Saran model Claude dan effort yang cocok untuk sebuah tugas |
| `/debug` | Ada error: Claude mencari akar masalah dulu, tidak menebak-nebak |
| `/build-ui` | Membuat tampilan: wajib ada referensi desain |
| `/review` | Reviewer dengan konteks baru mencari bug dan celah keamanan sebelum merge |
| `/audit` | Memeriksa apakah hasil kerja masih sesuai standar |
| `/end-session` | Akhir sesi: memperbarui progres, keputusan, dan pelajaran |

## Cara pakai untuk project baru

Cara tercepat: ketik `/new-project nama-project` di Claude Code (lihat "Perintah global" di bawah). Cara manual:

1. Di GitHub, klik **Use this template** di halaman repo ini, atau salin semua file ke folder project baru.
2. Pilih paket teknologi di `packs/` (Claude bisa membantu memilih lewat `/start-project`).
3. Buka Claude Code di folder project, lalu ketik `/start-project`.
4. Ikuti [PLAYBOOK.md](./PLAYBOOK.md).

## Perintah global `/new-project`

Berbeda dengan skill lain yang hanya ada di dalam project, `/new-project` dipasang **sekali per komputer** dan bisa dipakai dari folder mana saja. Perintah ini membuat repo private dari template ini, menyalinnya ke folder yang aman (bukan folder OneDrive, Nextcloud, dan sejenisnya), lalu menunjukkan langkah berikutnya.

Pemasangan: salin folder `global-skills/new-project/` ke folder skill pribadi Claude Code:
- Linux / macOS: `~/.claude/skills/new-project/`
- Windows: `%USERPROFILE%\.claude\skills\new-project\`

Atau minta Claude: *"Pasang skill global new-project dari repo claude-starter-kit."*

Syarat: `git` dan GitHub CLI (`gh`) yang sudah login. Jika belum ada, `/new-project` akan memandu pemasangannya.

## Prinsip

1. **Rencana sebelum kode.** Claude menulis rencana fitur sebagai file, lengkap dengan acceptance criteria, lalu menunggu persetujuan Anda sebelum membangun.
2. **Satu fitur sampai tuntas.** Selesai berarti sudah dibuktikan oleh Claude, sudah di-review, dan sudah dicek oleh Anda sendiri, bukan sekadar klaim AI.
3. **Anda memegang keputusan produk; Claude menjelaskan keputusan teknis.**
4. **Semua tercatat.** Progres, keputusan, istilah, dan pelajaran disimpan di `context/`.
5. **Pemeriksaan otomatis.** Mesin yang menegakkan aturan, bukan hanya tulisan.
6. **Diagnosis sebelum perbaikan.** Setelah 2 percobaan gagal, berhenti, kumpulkan bukti, lalu lanjutkan dengan konteks baru.
