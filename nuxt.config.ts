import glsl from 'vite-plugin-glsl'

// URL produksi saat ini (Cloudflare Workers).
const siteUrl = 'https://portofolio-btnzy.btanzy05.workers.dev'
const description =
  'Portofolio Hay Kalrenolatif (Btanzy) — creative developer yang membangun antarmuka web cepat dan eksperimental dengan Nuxt, Vue, dan WebGL.'

export default defineNuxtConfig({
  modules: ['@nuxtjs/tailwindcss'],
  compatibilityDate: '2025-07-15',
  devtools: { enabled: true },
  $production: {
    devtools: { enabled: false },
  },
  css: ['~/assets/css/main.css'],
  nitro: {
    preset: 'static',
  },
  routeRules: {
    '/**': {
      headers: {
        'X-Content-Type-Options': 'nosniff',
        'X-Frame-Options': 'SAMEORIGIN',
        'Referrer-Policy': 'strict-origin-when-cross-origin',
        'Permissions-Policy': 'camera=(), microphone=(), geolocation=()',
        'Strict-Transport-Security': 'max-age=31536000',
      },
    },
  },
  vite: {
    plugins: [glsl()],
  },
  app: {
    head: {
      htmlAttrs: { lang: 'id' },
      title: 'BTANZY // Creative Developer',
      meta: [
        { name: 'description', content: description },
        { name: 'theme-color', content: '#05050a' },
        { property: 'og:type', content: 'website' },
        { property: 'og:site_name', content: 'BTANZY' },
        { property: 'og:title', content: 'BTANZY // Creative Developer' },
        { property: 'og:description', content: description },
        { property: 'og:url', content: siteUrl },
        { property: 'og:locale', content: 'id_ID' },
        { name: 'twitter:card', content: 'summary' },
        { name: 'twitter:title', content: 'BTANZY // Creative Developer' },
        { name: 'twitter:description', content: description },
      ],
      link: [{ rel: 'icon', type: 'image/x-icon', href: '/favicon.ico' }],
    },
  },
})
