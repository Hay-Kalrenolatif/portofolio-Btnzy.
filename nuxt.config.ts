import glsl from 'vite-plugin-glsl'



// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  modules: ['@nuxtjs/tailwindcss'],
  compatibilityDate: '2025-07-15',
  devtools: { enabled: true },
  css: ['~/assets/css/main.css'],
  vite: {
    plugins: [glsl()]
  },
  app: {
    head: {
      title: 'Portfolio'
    }
  }
})
