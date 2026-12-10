# Fitur NN: [nama fitur]

**Status:** Rencana · **Branch:** `feature/NN-nama-singkat` · **Disetujui:** —

> **TEMPLATE.** `/new-feature` menyalin file ini menjadi `context/features/NN-nama-singkat.md`, lalu mengisi semuanya sampai **Rencana uji** sebelum kode ditulis. Hapus blok ini dan semua petunjuk dalam kurung siku di file salinannya.
>
> Status berurutan: **Rencana** (ditulis Claude) → **Disetujui** (pemilik) → **Dibangun** (verifikasi sendiri dan review sudah lewat) → **Selesai** (pemilik sudah mengecek, sudah di-commit).

## Tujuan
[1–3 kalimat: apa yang didapat pengguna setelah fitur ini selesai. Bahasa pemilik, bukan bahasa kode.]

## Di luar scope
[Apa yang sengaja TIDAK dikerjakan di fitur ini, supaya batasnya jelas. Contoh: "Belum menyimpan ke server; data hilang saat halaman ditutup."]

## Konteks yang dibaca
[File `context/`, `packs/`, desain, dan kode yang diperiksa sebelum rencana ini ditulis.]

## Keputusan & asumsi
[Pilihan teknis kecil yang diambil, masing-masing dengan alasan singkat. Pilihan besar (teknologi, struktur data, layanan, keamanan) → Kartu Keputusan dulu, tulis nomornya di sini (mis. "K-004"). Hal yang ditebak ditandai **Asumsi:** supaya pemilik bisa mengoreksi.]

## File yang disentuh
| File | Baru / Ubah | Untuk apa |
| :--- | :--- | :--- |
| | | |

## Keamanan & privasi
[Data apa yang masuk dan keluar, rahasia apa yang dipakai dan di mana disimpan, apa yang berjalan di browser dan apa di server, dan apakah ada endpoint yang memanggil layanan berbayar (perlu batas pemakaian). Tidak ada yang relevan? Tulis "Tidak ada", beserta alasannya.]

## Acceptance criteria
Kontrak fitur ini: daftar perilaku yang harus terbukti benar sebelum fitur dianggap selesai. Setiap poin bisa dicek dengan jawaban ya atau tidak.

- **AC-1:** [mis. "Saat file selain gambar dipilih, muncul pesan 'Format tidak didukung' dan tidak ada yang dimuat."]
- **AC-2:**

## Rencana uji
| AC | Test otomatis | Langkah cek pemilik |
| :--- | :--- | :--- |
| AC-1 | [nama test, atau "—" jika hanya tampilan] | [buka apa, klik apa, harus terlihat apa] |

---

## Hasil
_Diisi setelah dibangun. Tulis yang benar-benar terjadi, bukan yang diharapkan._

### Pemeriksaan otomatis
[Perintah yang dijalankan dan hasilnya.]

### Verifikasi sendiri
| AC | Hasil | Bukti |
| :--- | :--- | :--- |
| AC-1 | ✅ / ❌ / Perlu pemilik | [apa yang dicoba dan apa yang terlihat: output, screenshot, ukuran layar] |

### Review
**Verdict:** [Approve / Approve with nits / Changes requested / Blocked] · **Putaran:** [N] · **File:** `context/reviews/...`
[Verdict putaran terakhir. Blocker dan Major beserta tindak lanjutnya: diperbaiki, ditolak dengan alasan, atau diputuskan pemilik.]

### Perubahan dari rencana
[Apa yang berbeda dari rencana yang disetujui, kenapa, dan kapan pemilik menyetujuinya. Kosong berarti tidak ada.]
