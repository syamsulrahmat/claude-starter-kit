# Standar kode: web-vite-react

Tambahan untuk `context/code-standards.md`.

## TypeScript
- `strict: true`. Dilarang `any`: pakai `unknown`, lalu persempit tipenya.
- Hindari `as` kecuali benar-benar perlu, dan beri komentar alasannya.
- Fungsi yang diekspor punya tipe parameter dan return yang eksplisit.
- Promise tidak boleh "mengambang". Selalu `await`, atau `void` dengan penanganan error.

## React
- Komponen berupa fungsi dengan **named export**. Satu komponen utama per file. Nama file PascalCase (`PassesPanel.tsx`).
- Urutan di dalam file: import eksternal → import internal → tipe Props → komponen (state → nilai turunan → handler → JSX).
- Logika berat (perhitungan, parsing, GPU) ditaruh di `src/engine/` atau `src/lib/`, bukan di komponen, supaya bisa dites.
- Ambil state global dengan selector (`useStore(useShallow(...))`), bukan seluruh store.
- Data yang berubah setiap frame (posisi mouse, pan) disimpan di `useRef`, bukan state, supaya tidak memicu render ulang.
- Event listener yang perlu `preventDefault` (wheel, touch) dipasang manual dengan `{ passive: false }`.

## Styling
- Warna, font, dan radius **hanya dari token** (`@theme` di CSS utama). Dilarang warna bawaan Tailwind (`bg-neutral-900`) dan hex langsung di komponen.
- Tanpa inline `style`, kecuali untuk nilai dinamis (posisi, ukuran hasil hitungan).

## Struktur folder
```
src/
  components/   komponen tampilan (per fitur jika sudah banyak)
  engine/       logika inti tanpa React (bisa dites)
  store/        state global
  workers/      Web Workers
  tests/        test (atau *.test.ts di samping file)
```

## Browser & LAN
- Aplikasi yang disajikan lewat HTTP biasa (tanpa HTTPS) tidak punya akses ke API "secure context" seperti `crypto.randomUUID` dan clipboard. Sediakan fallback.
