# Btanzy. — Portfolio

Portofolio pribadi **Hay Kalrenolatif (Btanzy)**: antarmuka bergaya HUD dengan aksen emas dan latar shader WebGL.

## Stack

- **Nuxt 4** / Vue 3
- **Tailwind CSS**
- **Three.js + GLSL** (`vite-plugin-glsl`)
- **Static Site Generation (SSG)** — output siap di-hosting sebagai file statis

## Development

Node **22 LTS** disarankan (lihat `.nvmrc`).

```bash
npm ci
npm run dev
```

Dev server berjalan di `http://localhost:3000`.

## Build & Preview

```bash
npm run generate   # menghasilkan .output/public
npm run preview    # pratinjau hasil build produksi
npm run typecheck  # cek TypeScript
```

Output produksi berada di **`.output/public`**.

## Deploy — Cloudflare Pages

Gunakan integrasi Git (bukan upload manual) agar setiap push ke `main` otomatis ter-deploy.

| Setting | Value |
|---|---|
| Framework preset | `None` |
| Build command | `npm run generate` |
| Build output directory | `.output/public` |
| Production branch | `main` |
| Environment variable | `NODE_VERSION=22` |

Langkah singkat:

1. Cloudflare Dashboard → **Workers & Pages** → **Create** → **Pages** → **Connect to Git**.
2. Pilih repo `portofolio-Btnzy.` (perhatikan titik di akhir nama repo).
3. Isi pengaturan build seperti tabel di atas.
4. Deploy, lalu buka `https://<nama-project>.pages.dev`.
5. Jika nama project bukan `btanzy-portfolio`, perbarui `siteUrl` di `nuxt.config.ts` agar `og:url` benar.

`public/_headers` otomatis ikut ter-copy ke output dan mengatur cache asset serta header keamanan.

## Catatan Performa

- Bundle awal saat ini **±217 kB gzip**, didominasi **Three.js**.
- Renderer WebGL/Three.js **sengaja dipertahankan** sebagai bagian dari arsitektur visual; optimasi renderer ditunda.
- Karena itu, pengunjung di perangkat mobile/tablet melihat pemberitahuan singkat agar membuka situs di laptop/PC untuk pengalaman paling lancar.

## Struktur Singkat

```
app.vue                        # shell + background + navbar + notice
components/GoldShaderCanvas.client.vue  # renderer Three.js
components/HudNavbar.vue       # navigasi HUD
components/PerformanceNotice.client.vue # notice mobile
pages/                         # /, /works, /about, /contact
composables/useShaderState.ts  # state transisi shader antar halaman
public/                        # favicon, robots.txt, _headers
```
