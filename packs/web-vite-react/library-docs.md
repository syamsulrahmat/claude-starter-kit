# Library docs: web-vite-react

Salin entri yang relevan ke `context/library-docs.md` project.

### React 19
- **Jebakan:** di mode development, `StrictMode` menjalankan effect dua kali. Effect harus aman dijalankan ulang dan punya cleanup.
- Event `onWheel` dan `onTouch*` milik React bersifat *passive*, jadi `preventDefault()` diabaikan. Pasang listener manual.

### Vite 6
- Variabel env yang terbaca di browser wajib berawalan `VITE_`, dan **semuanya ikut terkirim ke browser**. Jangan simpan rahasia di sana.
- File di `public/` disajikan apa adanya, tanpa diproses.

### Tailwind CSS v4
- Tidak ada `tailwind.config.js` untuk token. Token ditulis di CSS: `@import "tailwindcss"; @theme { --color-accent: #F5A524; }`, lalu otomatis tersedia sebagai `bg-accent`, `text-accent`, dan seterusnya.
- Sintaks v3 (`@tailwind base;`) sudah tidak dipakai.
- Plugin Vite: `@tailwindcss/vite`.

### Zustand 5
- Selector yang mengembalikan objek baru wajib dibungkus `useShallow` (`import { useShallow } from 'zustand/react/shallow'`). Tanpa itu, komponen render ulang terus-menerus.
- Di luar komponen: `useStore.getState()`.

### Vitest 3
- Lingkungan default `node` (tanpa DOM). Untuk test yang membutuhkan DOM, pasang `jsdom` dan set `environment` per file.

### ESLint 9
- Memakai *flat config* (`eslint.config.js`). File `.eslintrc` lama tidak dibaca lagi.
