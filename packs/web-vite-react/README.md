# Paket: web-vite-react

## Penjelasan awam
Aplikasi yang **berjalan sepenuhnya di browser** pengguna, tanpa server khusus untuk mengolah data. Hasil build-nya berupa file statis yang bisa disajikan dari mana saja, misalnya Docker + Nginx di Unraid.

| Teknologi | Apa itu |
| :--- | :--- |
| **TypeScript** | Bahasa pemrograman JavaScript yang lebih ketat, sehingga kesalahan ketahuan sebelum aplikasi dijalankan. *Analogi:* pengecek ejaan untuk logika. |
| **React** | Library untuk menyusun tampilan dari potongan-potongan (komponen). *Analogi:* smart object di Photoshop yang dipakai ulang. |
| **Vite** | Alat yang menjalankan aplikasi saat dikembangkan dan menyusunnya menjadi file siap pakai (build). |
| **Tailwind CSS** | Cara menulis gaya tampilan (warna, jarak) langsung di komponen, dengan nilai dari token desain. |
| **Zustand** | Tempat menyimpan "keadaan" aplikasi (file apa yang dibuka, zoom berapa) yang dibaca banyak komponen. |
| **Vitest** | Penjalan test otomatis. |
| **ESLint / Prettier** | Pemeriksa kesalahan umum / perapi format kode otomatis. |

## Yang dipasang
- `files/eslint.config.js`, `files/.prettierrc.json`, `files/.prettierignore`: pemeriksa kode.
- `files/.github/workflows/ci.yml`: pemeriksaan otomatis di GitHub setiap push.
- `files/.claude/hooks/format-file.mjs` + `settings.json`: kode dirapikan otomatis setiap kali Claude mengedit file.
- `files/.editorconfig`.

Dependensi dev yang dipasang:
```bash
npm i -D eslint @eslint/js typescript-eslint eslint-plugin-react-hooks globals prettier
```

Script yang ditambahkan ke `package.json`:
```json
"lint": "eslint .",
"format": "prettier --write .",
"format:check": "prettier --check .",
"check": "npm run format:check && npm run lint && npm run typecheck && npm run test && npm run build"
```

## Aturan tambahan
Lihat [`code-standards.md`](./code-standards.md) dan [`library-docs.md`](./library-docs.md).
