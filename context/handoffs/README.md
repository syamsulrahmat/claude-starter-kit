# Handoff antar agent

Folder ini berisi catatan serah-terima setiap kali pekerjaan berpindah dari satu agent (Claude, Codex, Antigravity, atau lainnya) ke agent berikutnya, atau ditutup di tengah jalan. Agent berikutnya membaca file terbaru di sini sebelum menyentuh kode.

## Nama file

`YYYY-MM-DD-<agent>-<fitur>.md`, contoh: `2026-12-20-codex-25.md`.

- `<agent>`: `claude`, `codex`, `antigravity`, dan seterusnya (huruf kecil).
- `<fitur>`: nomor fitur dari `build-plan.md`, atau `proses` untuk perubahan di luar fitur.
- Satu file per sesi. Jangan mengedit handoff agent lain; buat file baru bila perlu menambah.

## Template

```markdown
# Handoff: <fitur atau topik> · <agent> · <tanggal>

- **Agent dan model:** <agent>, <model>
- **Branch:** <nama branch>
- **Commit:** <hash awal>..<hash akhir> (`git log --format='%h %an %s' <awal>..<akhir>`)
- **Status:** selesai / sebagian / ditutup di tengah jalan

## Sudah dikerjakan
- ...

## File utama yang berubah
- `path/file.ts`: apa yang berubah dan kenapa

## Bukti
- `npm run check`: hijau / gagal (tempel ringkasan bila gagal)
- Pemeriksaan lain: perintah dan hasilnya

## Keputusan baru
- K-0xx (status: menunggu persetujuan / disetujui), atau "tidak ada"

## Belum selesai dan risiko
- ...

## Langkah berikutnya untuk agent berikutnya
1. ...
```

## Aturan

- Tulis hasil yang bisa diperiksa, bukan niat. "Test X hijau (`npm run test -- X`)" lebih baik dari "sudah diuji".
- Catat yang gagal dan yang belum diuji. Jangan menghapusnya agar terlihat rapi.
- Keputusan teknis besar tidak boleh dianggap disetujui hanya karena tertulis di sini; tunggu persetujuan pemilik.
