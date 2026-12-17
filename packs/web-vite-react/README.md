# Paket: web-vite-react

## Ringkasan
Aplikasi web *client-side*: seluruh logika berjalan di browser pengguna tanpa backend. Output build berupa file statis yang bisa di-host di mana saja (CDN, Nginx, Docker).

| Teknologi | Peran |
| :--- | :--- |
| **TypeScript** | Bahasa utama. Sistem tipe statis menangkap kesalahan sebelum aplikasi dijalankan. |
| **React** | Library UI berbasis komponen. |
| **Vite** | Dev server dan build tool; menghasilkan bundle statis yang siap di-deploy. |
| **Tailwind CSS** | Styling berbasis utility class, dengan nilai dari design token. |
| **Zustand** | State management global yang ringan. |
| **Vitest** | Test runner untuk unit test. |
| **ESLint / Prettier** | Linter (deteksi kesalahan dan pola berisiko) dan formatter (gaya kode seragam). |

## Yang dipasang
- `files/eslint.config.js`, `files/.prettierrc.json`, `files/.prettierignore`: pemeriksa kode.
- `files/.github/workflows/ci.yml`: pemeriksaan otomatis di GitHub setiap push.
- `files/.github/workflows/agent-trailer.yml`: tiap commit di PR wajib punya baris `Agent:` (aturan lintas agent, `AGENTS.md` bagian 8).
- `files/.githooks/commit-msg` + `files/scripts/check-agent-trailer.sh`: hook lokal dengan pemeriksaan yang sama. Pasang sekali per clone: `git config core.hooksPath .githooks`.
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
