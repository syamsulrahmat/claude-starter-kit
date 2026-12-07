# Claude Starter Kit

Kerangka kerja untuk pengembangan produk bersama **Claude Code** yang terencana, terdokumentasi, dan dapat diaudit.

Kit ini bukan template kode. Isinya **aturan, alur kerja, dan dokumen** yang membuat Claude bekerja sebagai *technical lead* bersama pemilik produk:
- merencanakan dan mengonfirmasi scope sebelum menulis kode,
- menyajikan setiap keputusan teknis dengan rekomendasi, trade-off, dan biaya,
- menegakkan standar kode lewat pemeriksaan otomatis,
- mencatat keputusan dan progres, sehingga setiap sesi melanjutkan dari posisi yang jelas.

Hasilnya: pengembangan berbantuan AI yang konsisten antar sesi dan antar project, dengan dokumentasi yang siap ditunjukkan ke tim, klien, atau investor.

---

## Isi kit

```
CLAUDE.md                 Aturan utama, dibaca Claude otomatis di setiap sesi
PLAYBOOK.md               Panduan Anda: tahapan project + prompt siap-copy
.claude/
  settings.json           Pengaman: perintah berbahaya diblokir
  skills/                 Alur kerja yang bisa dipanggil dengan /nama
context/                  "Memori" project, dibaca Claude sebelum bekerja
  project-overview.md     [ISI] Apa yang dibangun, untuk siapa, apa yang TIDAK dibangun
  tech-stack.md           Ringkasan teknologi untuk stakeholder
  architecture.md         Detail teknis untuk Claude
  build-plan.md           [ISI] Daftar fitur bernomor
  progress-tracker.md     Posisi kerja saat ini (diperbarui tiap sesi)
  decisions.md            Kartu Keputusan yang sudah Anda setujui
  glossary.md             Kamus istilah project
  code-standards.md       Standar kode (untuk Claude)
  testing.md              Definisi "selesai" dan cara menguji
  library-docs.md         Catatan library, mencegah Claude mengarang
  lessons-learned.md      Pelajaran dari kesalahan, untuk memperbaiki kit
  ui/                     Aturan tampilan: workflow, rules, tokens, registry
  designs/                Gambar referensi desain
packs/                    Tambahan per jenis teknologi (pilih yang dipakai)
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
| `/debug` | Ada error: Claude mencari akar masalah dulu, tidak menebak-nebak |
| `/build-ui` | Membuat tampilan: wajib ada referensi desain |
| `/audit` | Memeriksa apakah hasil kerja masih sesuai standar |
| `/end-session` | Akhir sesi: memperbarui progres, keputusan, dan pelajaran |

## Cara pakai untuk project baru

1. Di GitHub, klik **Use this template** di halaman repo ini, atau salin semua file ke folder project baru.
2. Pilih paket teknologi di `packs/` (Claude bisa membantu memilih lewat `/start-project`).
3. Buka Claude Code di folder project, lalu ketik `/start-project`.
4. Ikuti [PLAYBOOK.md](./PLAYBOOK.md).

## Prinsip

1. **Rencana sebelum kode.** Claude menulis rencana dan bertanya dulu, baru membangun.
2. **Satu fitur sampai tuntas.** Selesai berarti sudah dicek oleh Anda sendiri, bukan sekadar klaim AI.
3. **Anda memegang keputusan produk; Claude menjelaskan keputusan teknis.**
4. **Semua tercatat.** Progres, keputusan, istilah, dan pelajaran disimpan di `context/`.
5. **Pemeriksaan otomatis.** Mesin yang menegakkan aturan, bukan hanya tulisan.
6. **Diagnosis sebelum perbaikan.** Setelah 2 percobaan gagal, berhenti, kumpulkan bukti, lalu lanjutkan dengan konteks baru.

## Kredit

- Struktur `context/`, gerbang UI, dan alur `/plan-app` → `/new-feature` → `/update-context` diadaptasi dari [claude-context-kit](https://github.com/Asdarsaid377/claude-context-kit).
- Praktik AI-assisted development dari Jake In Motion: peran yang jelas untuk AI, rencana sebelum kode, klarifikasi sebelum eksekusi, pesan error yang deskriptif, konteks baru saat buntu, dan pengetahuan project yang terdokumentasi.
