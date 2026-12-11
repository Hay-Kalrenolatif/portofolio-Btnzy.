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

## Deploy — Cloudflare Workers (live)

URL produksi: **https://portofolio-btnzy.btanzy05.workers.dev**

Deployment berjalan sebagai **Cloudflare Worker** (Nuxt/Nitro SSR), bukan Pages statis. Setiap push ke `main` memicu build dan deploy ulang lewat integrasi Git.

Catatan:

- `public/_headers` mengatur cache dan security header untuk aset statis (`/_nuxt/*`).
- Security header untuk response HTML diatur lewat `routeRules` di `nuxt.config.ts`.
- `og:url` mengikuti `siteUrl` di `nuxt.config.ts`; perbarui jika domain berubah.

### Alternatif: Cloudflare Pages (static)

Jika ingin hosting statis murni:

| Setting | Value |
|---|---|
| Framework preset | `None` |
| Build command | `npm run generate` |
| Build output directory | `.output/public` |
| Production branch | `main` |
| Environment variable | `NODE_VERSION=22` |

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
