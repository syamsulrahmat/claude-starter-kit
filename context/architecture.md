# Architecture

Detail teknis untuk Claude. Ringkasan untuk stakeholder ada di `tech-stack.md`.

> **TEMPLATE:** Isi setelah stack dipilih. Mulai dari `packs/<stack>/architecture.md` jika ada.

## Stack
`[ISI]` Versi utama dan perannya.

## Struktur folder
```
[ISI]
```
Aturan: file baru wajib mengikuti struktur ini. Butuh folder baru? Catat alasannya di `decisions.md`.

## Alur data
`[ISI]` Dari input pengguna sampai tampilan: siapa memanggil siapa, dan di mana state disimpan.

## Batas tanggung jawab
| Bagian | Tugasnya | Tidak boleh |
| :--- | :--- | :--- |
| `[ISI]` mis. Browser | Menampilkan UI, memanggil API milik aplikasi sendiri | Menyimpan rahasia, memanggil layanan berbayar langsung |
| `[ISI]` mis. Server | Membaca data privat, memanggil layanan luar | Mengirim rahasia atau data pengguna lain ke browser |
| `[ISI]` mis. Script | Pekerjaan berat yang disiapkan sebelum pengguna membutuhkannya | Dijalankan saat pengguna menunggu |

**Nilai yang aman di browser:** `[ISI]` mis. public key layanan login.
**Nilai yang tidak boleh sampai ke browser:** `[ISI]` mis. secret key, token database, API key AI.

Aplikasi tanpa server: hapus baris yang tidak relevan, dan tulis bahwa tidak boleh ada rahasia sama sekali di kode.

## Batasan teknis (invariant)
`[ISI]` Aturan yang tidak boleh dilanggar. Contoh: "tidak ada backend", "semua warna dari token", "data klien tidak keluar dari perangkat".

## Lingkungan & deploy
`[ISI]` Lokal / produksi, cara deploy, dan di mana rahasia (env) disimpan.
