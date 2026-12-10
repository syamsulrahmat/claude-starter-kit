# Library Docs

Catatan library yang dipakai. Tujuannya mencegah Claude mengarang API dari ingatan yang sudah usang.

**Aturan:** jika tidak 100% yakin dengan sebuah API, cek versi di file dependensi (mis. `package.json`) dan baca dokumentasi resmi atau type definition yang terpasang. Kalau masih ragu, katakan ragu.

## Format entri

```markdown
### [nama] v[x.y]
- **Ringkasan:** ...
- **Dipakai untuk:** ...
- **Pola standar di project ini:** ...
- **Jebakan (gotcha):** ...
- **Dokumentasi:** link
```

## Agent Skills
**Agent Skill** adalah petunjuk resmi dari pembuat sebuah teknologi yang dibaca Claude sebelum memakainya, sehingga tidak mengandalkan ingatan lama.

1. **Tanya pemilik dulu**, sebelum mencari: cari dan pasang / tidak perlu / nanti. Sebutkan bahwa CLI-nya (`npx skills`, butuh Node.js 22.20 ke atas) mengirim data pemakaian anonim ke skills.sh. Mematikannya (`DISABLE_TELEMETRY=1`) ikut mematikan peringatan keamanan skill, jadi biarkan menyala kecuali pemilik keberatan.
2. **Cari:** `npx skills find <teknologi>`, lalu lihat isinya dengan `npx skills add <owner>/<repo> --list`. Jangan sebut nama project atau klien di kata pencarian.
3. **Saring:** hanya dari pembuat teknologinya. Sebelum memasang, periksa **seluruh isi folder skill** di GitHub, bukan hanya `SKILL.md`: script, file rujukan, dan perintah yang disuruh dijalankan. Skill adalah instruksi yang akan dijalankan Claude. Tidak ada yang resmi? Katakan tidak ada.
4. **Pasang** yang dipilih pemilik saja: `npx skills add <owner>/<repo> --skill <nama> -a claude-code`. Commit hasilnya beserta `skills-lock.json`. Aturan di `CLAUDE.md` menang bila bertentangan dengan isi skill.
5. **Catat** di tabel ini, termasuk yang ditolak, supaya tidak ditawarkan lagi.

| Skill | Sumber | Dipakai saat | Status |
| :--- | :--- | :--- | :--- |
| _Belum ada_ | | | Terpasang / Ditolak / Nanti |

---

_Belum ada entri library. Paket di `packs/` membawa entri awal untuk stack-nya._
