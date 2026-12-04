<script setup lang="ts">
useHead({ title: 'BTANZY // Works' })

const { setSceneMode } = useShaderState()

onMounted(() => setSceneMode('work'))

type Project = {
  code: string
  title: string
  type: string
  year: string
  description: string
  tags: string[]
  repo?: string
}

const projects: Project[] = [
  {
    code: 'PRJ-01',
    title: 'Gold Shader Portfolio',
    type: 'Nuxt / Three.js',
    year: '2026',
    description:
      'Portofolio interaktif dengan latar shader emas, bloom, dan navigasi bergaya HUD.',
    tags: ['Nuxt 4', 'Three.js', 'GLSL'],
  },
  {
    code: 'PRJ-02',
    title: 'Realtime Dashboard',
    type: 'Vue / Supabase',
    year: '2025',
    description:
      'Dashboard operasional dengan data realtime, autentikasi, dan komponen tabel yang ringan.',
    tags: ['Vue 3', 'Supabase', 'Tailwind'],
  },
  {
    code: 'PRJ-03',
    title: 'Landing Page Studio',
    type: 'Nuxt / CMS',
    year: '2025',
    description:
      'Situs profil studio dengan konten dinamis, animasi masuk, dan skor performa tinggi.',
    tags: ['Nuxt', 'Content', 'SEO'],
  },
  {
    code: 'PRJ-04',
    title: 'Flutter Double Panel-Fullstack',
    type: 'Flutter / Fullstack / Supabase / AI Orchestration',
    year: '2024',
    description:
      'Aplikasi Flutter dengan layout double panel dan backend fullstack, menghubungkan antarmuka mobile ke API secara end-to-end.',
    tags: ['Flutter', 'Dart', 'Fullstack', 'Supabase'],
    repo: 'https://github.com/Hay-Kalrenolatif/FullstackProject.git',
  },
]
</script>

<template>
  <section class="mx-auto min-h-dvh w-full max-w-6xl px-4 pt-28 pb-16 md:px-8">
    <header class="mb-12">
      <div class="flex items-center gap-3 font-mono text-[10px] uppercase tracking-[0.35em] text-[#FFD700]/70">
        <span class="h-px w-10 bg-[#FFD700]/50" />
        <span>Arsip Proyek / 04</span>
      </div>

      <h1 class="mt-4 text-4xl font-semibold tracking-tight sm:text-6xl">
        KARYA<span class="text-[#FFD700]"> .LOG</span>
      </h1>
      <p class="mt-3 max-w-2xl text-sm leading-relaxed text-zinc-400">
        Kumpulan proyek yang saya kerjakan — dari antarmuka produk sampai eksperimen visual dan integrasi aplikasi.
      </p>
    </header>

    <div class="grid gap-5 md:grid-cols-2">
      <component
        :is="project.repo ? 'a' : 'article'"
        v-for="project in projects"
        :key="project.code"
        :href="project.repo"
        :target="project.repo ? '_blank' : undefined"
        :rel="project.repo ? 'noopener noreferrer' : undefined"
        class="group block rounded-lg border border-white/10 bg-[#080A12]/70 p-5 backdrop-blur-sm transition hover:border-[#FFD700]/50 hover:bg-[#0B0E18]/80"
        :class="project.repo ? 'cursor-pointer focus:outline-none focus-visible:border-[#FFD700] focus-visible:ring-2 focus-visible:ring-[#FFD700]/40' : ''"
      >
        <div class="flex items-center justify-between font-mono text-[10px] uppercase tracking-[0.3em] text-zinc-500">
          <span>{{ project.code }}</span>
          <span class="text-[#FFD700]/70">{{ project.year }}</span>
        </div>

        <h2 class="mt-4 text-xl font-semibold text-white transition group-hover:text-[#FFD700]">
          {{ project.title }}
        </h2>
        <p class="mt-1 font-mono text-[10px] uppercase tracking-[0.25em] text-zinc-500">
          {{ project.type }}
        </p>
        <p class="mt-4 text-sm leading-relaxed text-zinc-400">
          {{ project.description }}
        </p>

        <ul class="mt-5 flex flex-wrap gap-2">
          <li
            v-for="tag in project.tags"
            :key="tag"
            class="rounded border border-[#FFD700]/25 px-2 py-1 font-mono text-[10px] uppercase tracking-wider text-[#FFD700]/80"
          >
            {{ tag }}
          </li>
        </ul>

        <span
          v-if="project.repo"
          class="mt-4 inline-flex items-center gap-1 font-mono text-[10px] uppercase tracking-[0.25em] text-[#FFD700]/70 transition group-hover:text-[#FFD700]"
        >
          Lihat Repo <span aria-hidden="true">↗</span>
        </span>
      </component>
    </div>

    <div class="mt-12 flex justify-center">
      <NuxtLink
        to="/contact"
        class="inline-flex items-center gap-2 rounded border border-[#FFD700]/50 px-5 py-3 font-mono text-xs uppercase tracking-[0.25em] text-[#FFD700] transition hover:bg-[#FFD700] hover:text-black"
      >
        Diskusikan Proyek
        <span>→</span>
      </NuxtLink>
    </div>
  </section>
</template>
