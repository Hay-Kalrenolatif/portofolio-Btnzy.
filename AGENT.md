# AGENT.md — Rencana Deploy Cloudflare Pages & Optimasi Performa

> **Status dokumen:** IMPLEMENTASI — Jalur A (config produksi + persiapan deploy) selesai 2026-12-11. Live di Cloudflare Workers: `https://portofolio-btnzy.btanzy05.workers.dev`. Optimasi performa (FASE 1) sengaja ditunda: Three.js dipertahankan sebagai batasan arsitektur.
> **Repo:** `github.com/Hay-Kalrenolatif/portofolio-Btnzy.` (nama repo berakhiran titik)
> **Stack:** Nuxt 4.7 · Vue 3.5 · Three.js 0.187 · Tailwind CSS · `vite-plugin-glsl`

---

## 1. Tujuan

1. Proyek **online dan bisa diakses publik** (bukan `localhost`).
2. Hosting di **Cloudflare Pages**, memakai **subdomain gratis** `*.pages.dev`.
3. Total ukuran transfer awal (**JS + CSS, gzip**) ditekan ke **≈150 kB atau kurang**.
4. Error dev berikut **hilang dan terdokumentasi**:

---

## 2. Keputusan yang sudah ditetapkan

| Keputusan | Nilai |
|---|---|
| Tujuan | Online / publik |
| Platform | Cloudflare Pages |
| Domain | Subdomain gratis `*.pages.dev` |
| Strategi render | Static Site Generation (`npm run generate`) |
| Output dir | `.output/public` |
| Build command | `npm run generate` |
| Node saat build | **22 LTS** (pin; lokal boleh 26) |
| Env vars / secrets | Tidak ada yang wajib |
| Budget gzip | **maks ≤ 150 kB** (target stretch ≤ 80 kB) |

---

## 3. Baseline terukur (sebelum optimasi)

Diukur dari hasil `npm run generate` terakhir (`.output/public/_nuxt`):

| Item | Raw | Gzip |
|---|---:|---:|
| Main chunk JS (`BDmMmLZ4.js`) | 703.9 kB | **194.1 kB** |
| Chunk JS lainnya | 39.3 kB | 16.5 kB |
| **Total JS** | **743.2 kB** | **210.6 kB** |
| **Total CSS** | **17.3 kB** | **5.1 kB** |
| **TOTAL JS + CSS** | **760.6 kB** | **≈ 215.7 kB** |

**Analisis:** ±90% berat berasal dari **Three.js + EffectComposer + UnrealBloomPass** yang
dimuat di semua halaman lewat `app.vue`. Vue runtime + app hanya sekitar **45–55 kB gzip**.

**Kesimpulan:** target 150 kB **tidak mungkin** dicapai selama Three.js dipertahankan
(minimal ±150 kB gzip hanya untuk renderer-nya). Perlu penggantian renderer.

---

## 4. Anggaran performa (budget)

| Komponen | Batas (gzip) |
|---|---:|
| HTML (per halaman) | ≤ 4 kB |
| CSS | ≤ 8 kB |
| JS entry (Vue + app + router) | ≤ 60 kB |
| JS shader background (chunk terpisah, lazy) | ≤ 8 kB |
| **Total transfer awal** | **≤ 150 kB** ✅ |
| Target stretch | ≤ 80 kB |

Catatan pengukuran: jumlah **Transfer Size** JS+CSS saat first load (bukan `Content-Length`
mentah), diukur dengan gzip/brotli. Harus diukur ulang setelah setiap fase.

---

## 5. Daftar tugas

### FASE 0 — Housekeeping & error `parentNode`

- [x] **T00-1 — Commit pekerjaan yang tertunda** ✅ 2026-12-11
  - Working tree bersih dan `main` sudah sinkron dengan `origin/main`.
  - **AC:** `git status` bersih, `origin/main` = lokal. ✅

- [ ] **T00-2 — Reproduksi & perbaiki error `parentNode`**
  - Konteks investigasi sebelumnya:
    - `parentNode` **tidak ada** di source proyek.
    - SSR semua route = 200, `nuxt generate` sukses, client load/navigasi/HMR = 0 error.
    - Laporan berasal dari **`my-bad`** (error overlay dev server Nuxt), bukan kode app.
  - Langkah:
    1. Stop dev server.
    2. `Remove-Item -Recurse -Force .nuxt` lalu `npm ci`.
    3. `npm run dev`, buka semua route, lakukan beberapa edit file (uji HMR).
    4. Jika masih muncul: matikan `devtools` sementara (`devtools: { enabled: false }`) untuk isolasi.
    5. Jika masih muncul: ambil **stack trace lengkap** (`... 6 more`) dari terminal dev server
       dan/atau DevTools browser → catat di bagian **Lampiran** dokumen ini.
  - **AC:** error tidak muncul lagi selama sesi dev ±30 menit termasuk HMR; penyebab dicatat.
  - **Catatan:** `my-bad` adalah dependency dev Nuxt (bukan kode proyek). Jangan menambah
    workaround di kode aplikasi tanpa bukti stack trace.

- [x] **T00-3 — Nonaktifkan DevTools di build produksi** ✅ 2026-12-11
  - `nuxt.config.ts`: `devtools` aktif secara default, dinonaktifkan lewat override `$production`.
  - **AC:** tidak ada script/overlay devtools di HTML hasil `generate`. ✅

### FASE 1 — Optimasi performa (target utama)

> **Keputusan 2026-12-11:** FASE 1 **ditunda**. Renderer Three.js dipertahankan sebagai batasan arsitektur; bundle ±217 kB gzip diterima. Pengunjung mobile diberi notice performa lewat `PerformanceNotice.client.vue`.

- [ ] **T01 — Ganti Three.js dengan WebGL2 murni**
  - Alasan: satu-satunya kebutuhan render adalah **fullscreen quad + fragment shader** + efek bloom.
    Three.js + `EffectComposer` + `UnrealBloomPass` berlebihan untuk kebutuhan ini.
  - Rencana:
    1. Buat `components/ShaderBackground.client.vue` + `composables/useShaderBackground.ts`
       (atau pertahankan nama `GoldShaderCanvas` agar `app.vue` tidak banyak berubah).
    2. Implementasi raw WebGL2:
       - Vertex shader: fullscreen triangle (`gl_VertexID`), tanpa buffer.
       - Fragment shader: port dari `assets/shaders/fragment.glsl`.
       - Uniforms dipertahankan: `u_time`, `u_resolution`, `u_mouse`, `u_offset`, `u_intensity`.
       - `setSceneMode()` di `composables/useShaderState.ts` **tidak berubah** agar halaman lain aman.
    3. Bloom: aproksimasi 1-pass di shader (additive glow) **atau** 2-pass sederhana
       (downsample → blur → additive) memakai framebuffer kecil. Pilih yang paling dekat
       dengan tampilan sekarang tanpa menambah dependency.
    4. Fallback: jika `WebGL2` tidak tersedia → gradient CSS statis (tanpa error).
  - **AC:**
    - `three`, `@types/three` dihapus dari `package.json`.
    - Tampilan shader setara (side-by-side screenshot: home/work/about/contact).
    - 60 fps desktop, ≥30 fps mid-range mobile.
    - Ukuran chunk shader ≤ 8 kB gzip.

- [ ] **T02 — Lazy-load & hemat render**
  - Render background hanya setelah first paint (`requestIdleCallback` / `onMounted` + delay kecil).
  - Pause animasi saat `document.hidden` (`visibilitychange`).
  - Cap devicePixelRatio ke **1.25–1.5**, render pada skala 0.75 lalu upscale.
  - Hormati `prefers-reduced-motion: reduce` → tampilkan versi statis.
  - Pastikan komponen dipecah ke chunk sendiri (pakai `<LazyShaderBackground />` atau
    `defineAsyncComponent`), **jangan** ikut main bundle.
  - **AC:** main bundle turun ke ±45–55 kB gzip; CPU idle saat tab tidak aktif.

- [ ] **T03 — Bersihkan dependency**
  - Hapus `three` + `@types/three`. Evaluasi `vite-plugin-glsl`:
    - Jika shader di-inline sebagai string TS → plugin bisa dihapus.
    - Jika tetap memakai file `.glsl` → pertahankan (dev-only, tanpa biaya runtime).
  - Jalankan `npm prune` / `npm ci` dan pastikan `package-lock.json` konsisten.
  - **AC:** `npm ls` bersih, build sukses tanpa warning dependency.

- [ ] **T04 — Ukur ulang & kunci budget**
  - Tambah `scripts/measure-size.mjs` (hitung gzip semua file `.output/public/_nuxt`).
  - Jalankan setelah `generate`; gagal (exit 1) jika total > 150 kB gzip.
  - **AC:** angka final tercatat di bagian **Lampiran** dokumen ini.

### FASE 2 — Konfigurasi produksi & SEO

- [x] **T05 — `nuxt.config.ts` produksi** ✅ 2026-12-11
  - `nitro: { preset: 'static' }` eksplisit.
  - `devtools` dinonaktifkan pada build produksi lewat `$production` override.
  - `app.head`: `lang: 'id'`, title default, `description`, OG/Twitter, `theme-color` (`#05050a`), favicon.
  - `titleTemplate` tidak dipakai karena setiap halaman sudah menetapkan judul lengkap.
  - **AC:** meta terverifikasi di HTML hasil `generate`. ✅

- [x] **T06 — File statis hosting (`public/`)** ✅ 2026-12-11
  - `public/_headers`: cache `immutable` untuk `/_nuxt/*` + security headers.
  - `public/robots.txt` dipertahankan; `404.html` dihasilkan Nuxt.
  - **AC:** `_headers` ikut ter-copy ke `.output/public`. ✅

- [x] **T07 — Pin versi Node** ✅ 2026-12-11
  - `.nvmrc` berisi `22`.
  - `"engines": { "node": ">=22.12.0" }` di `package.json`.
  - Cloudflare Pages: set env `NODE_VERSION=22` saat membuat project.
  - **AC:** konfigurasi siap; verifikasi warning versi dilakukan saat build Cloudflare pertama.

### FASE 3 — Deploy Cloudflare Pages

- [x] **T08 — Deploy produksi (Cloudflare Workers, Git integration)** ✅ 2026-12-11
  - Deploy aktual memakai **Cloudflare Workers**, bukan Pages statis.
  - URL: `https://portofolio-btnzy.btanzy05.workers.dev`
  - Setiap push ke `main` memicu build & deploy ulang.
  - **AC:** build pertama sukses, URL produksi terbuka. ✅

- [x] **T09 — Verifikasi domain & HTTPS** ✅ 2026-12-11
  - HTTPS aktif; route `/`, `/works`, `/about`, `/contact` mengembalikan 200.
  - Route tidak ada mengembalikan status 404.
  - Asset `/_nuxt/*` memiliki `cache-control: public, max-age=31536000, immutable`.
  - Response dikompresi `br` (Brotli). ✅

- [ ] **T10 — (Opsional) CLI deploy alternatif**
  - `npx wrangler pages deploy .output/public --project-name=btanzy-portfolio`
  - Hanya untuk deploy manual/darurat; jalur utama tetap Git integration.

### FASE 4 — Verifikasi pasca-deploy

- [ ] **T11 — Fungsional**
  - Semua route: `/`, `/works`, `/about`, `/contact` → 200.
  - Card **PRJ-04** membuka `https://github.com/Hay-Kalrenolatif/FullstackProject.git` di tab baru.
  - Tombol "Diskusikan Proyek" → `/contact`; link email/WA/IG benar.
  - Route tidak ada → halaman 404 (file `404.html`).
  - Uji di Chrome, Firefox, Safari iOS, Chrome Android.

- [ ] **T12 — Performa**
  - Lighthouse mobile (throttled): Performance ≥ 90, LCP < 2.5 s, CLS < 0.1.
  - DevTools Network: total JS+CSS transfer ≤ **150 kB gzip**.
  - Tidak ada error di console browser; animasi berhenti saat tab hidden.

- [x] **T13 — Dokumentasi** ✅ 2026-12-11
  - `README.md` memuat stack, perintah build, dan langkah deploy Cloudflare Pages.
  - Catatan performa + keputusan menunda FASE 1 ditambahkan.

---

## 6. Urutan eksekusi (perkiraan)

| Blok | Tugas | Estimasi |
|---|---|---:|
| 1 | T00-1 commit & push, T00-2 error `parentNode`, T00-3 devtools | 45 menit |
| 2 | T01 rewrite WebGL2, T02 hemat render | 2–3 jam |
| 3 | T03–T04 bersihkan dependency + ukur budget | 45 menit |
| 4 | T05–T07 config, `_headers`, pin Node | 45 menit |
| 5 | T08–T10 deploy Cloudflare Pages | 30 menit |
| 6 | T11–T13 verifikasi + dokumentasi | 45 menit |

**Total:** ±6–7 jam kerja fokus.

---

## 7. Risiko & mitigasi

| Risiko | Dampak | Mitigasi |
|---|---|---|
| Tampilan shader berubah setelah Three.js dihapus | Visual tidak sesuai | Screenshot side-by-side sebelum/sesudah; simpan komponen lama di git history; opsi fallback pakai `ogl` (±20 kB gzip) |
| Bloom sulit ditiru tanpa `UnrealBloomPass` | Highlight kurang dramatis | Mulai dengan additive glow 1-pass; jika kurang, 2-pass blur dengan render target kecil |
| WebGL tidak tersedia di device user | Background kosong | Fallback gradient CSS statis + `try/catch` |
| Build Cloudflare beda Node dengan lokal | Build gagal | `.nvmrc` 22 + `engines` + `NODE_VERSION=22` |
| `npm ci` gagal karena lockfile platform | Deploy gagal | Pastikan `package-lock.json` ter-commit dan konsisten |
| Error `parentNode` kambuh | Dev tidak nyaman | T00-2 wajib selesai + stack trace terdokumentasi sebelum deploy |
| Target 150 kB tidak tercapai | Budget gagal | Penggantian renderer (T01) adalah penentu utama; ukur di T04 sebelum lanjut deploy |

---

## 8. Definition of Done

- [ ] `https://<project>.pages.dev` dapat dibuka publik, HTTPS aktif.
- [ ] Semua route + 404 + link PRJ-04 berfungsi di desktop & mobile.
- [ ] Total transfer awal JS + CSS **≤ 150 kB gzip** (tercatat di Lampiran).
- [ ] `three` & `@types/three` sudah tidak ada di dependency.
- [ ] `devtools` mati di produksi.
- [ ] Error `parentNode` tidak muncul lagi di dev; penyebab & resolusi tercatat.
- [ ] `README.md` memuat instruksi deploy.
- [ ] Repo bersih, `main` ter-push, build Cloudflare terakhir sukses.

---

## 9. Lampiran

### 9.1 Hasil pengukuran

| Tanggal | Kondisi | Total JS+CSS (gzip) | Catatan |
|---|---|---:|---|
| 2026-12-02 | Baseline (Three.js) | 215.7 kB | main chunk 194.1 kB gz |
| 2026-12-11 | Jalur A (Three.js dipertahankan) | 217.5 kB | main chunk 195.6 kB gz |
| — | Setelah FASE 1 | — | isi setelah T04 |
| — | Final (produksi) | — | isi setelah T12 |

### 9.2 Stack trace error `parentNode`

```
(catatan: laporan awal terpotong di "... 6 more")
Environment: runtime node 26.9.0 · my-bad 1.3.1
```

- [ ] Stack trace lengkap ditempel di sini saat T00-2 dikerjakan.
- [ ] Root cause: ____
- [ ] Aksi perbaikan: ____

### 9.3 URL & akses

| Item | Nilai |
|---|---|
| URL produksi | `https://portofolio-btnzy.btanzy05.workers.dev` |
| Platform | Cloudflare Workers (Nuxt/Nitro SSR) |
| Dashboard | Cloudflare → Workers & Pages |
| Branch produksi | `main` |
| Deploy | Otomatis via integrasi Git Cloudflare |

### 9.4 Status handoff — 2026-12-11

**Live:** `https://portofolio-btnzy.btanzy05.workers.dev` (Cloudflare Workers, Nuxt/Nitro SSR)
**Commit aplikasi terakhir:** `6832b03` (`main` sinkron dengan `origin/main`, working tree bersih)

**Sudah selesai & terverifikasi:**

- `npm run typecheck` dan `npm run generate` sukses.
- Route `/`, `/works`, `/about`, `/contact` → 200; route tidak ada → 404 HTML.
- Meta SEO (`lang`, description, OG/Twitter, theme-color) dan `og:url` sudah memakai URL Workers.
- Security header HTML + aset (`nosniff`, `X-Frame-Options`, `Referrer-Policy`, `Permissions-Policy`) aktif.
- HTTP → HTTPS redirect `301`; `Strict-Transport-Security` aktif.
- Aset `/_nuxt/*` memakai cache `immutable` dan kompresi Brotli.
- Notice performa mobile ada di bundle produksi.
- `README.md` dan `AGENT.md` sudah diperbarui.

**Sisa pekerjaan (opsional, belum dikerjakan):**

- [ ] Buat `error.vue` custom — 404 saat ini masih halaman default Nuxt (bahasa Inggris).
- [ ] Jalankan Lighthouse mobile (target Performance ≥ 90; bundle ±223 kB gzip).
- [ ] Uji lintas browser/device (Chrome, Firefox, Safari iOS, Chrome Android).
- [ ] Cek ulang link PRJ-04, email, WhatsApp, dan Instagram di produksi.
- [ ] Putuskan apakah tetap di Workers SSR atau pindah ke Pages static.
- [ ] Rapikan duplikasi `Cache-Control` pada `_headers` (kosmetik).

**Melanjutkan pekerjaan:**

```bash
git pull
npm ci
npm run dev
npm run typecheck
npm run generate
```

Push ke `main` akan memicu build & deploy otomatis di Cloudflare.
