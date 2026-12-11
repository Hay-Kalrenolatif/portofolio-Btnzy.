<script setup lang="ts">
useHead({ title: 'BTANZY // About' })

const { setSceneMode } = useShaderState()

onMounted(() => setSceneMode('about'))

const skills = [
  { name: 'Vue / Nuxt', level: 90 },
  { name: 'TypeScript', level: 82 },
  { name: 'Tailwind CSS', level: 88 },
  { name: 'Three.js / GLSL', level: 65 },
]

const timeline = [
  { year: '2026', title: 'Creative Developer', detail: 'Membangun portofolio dan produk web berbasis Nuxt.' },
  { year: '2025', title: 'Frontend Engineer', detail: 'Dashboard realtime, design system, dan integrasi API.' },
  { year: '2024', title: 'Mulai Menjelajah Web', detail: 'Belajar Vue, Tailwind, dan dasar-dasar animasi web.' },
]
</script>

<template>
  <section class="mx-auto min-h-dvh w-full max-w-6xl px-4 pt-28 pb-16 md:px-8">
    <header class="mb-12">
      <div class="flex items-center gap-3 font-mono text-[10px] uppercase tracking-[0.35em] text-[#FFD700]/70">
        <span class="h-px w-10 bg-[#FFD700]/50" />
        <span>Profil Operator</span>
      </div>

      <h1 class="mt-4 text-4xl font-semibold tracking-tight sm:text-6xl">
        ABOUT<span class="text-[#FFD700]">.ME</span>
      </h1>
    </header>

    <div class="grid gap-6 lg:grid-cols-[1.15fr_1fr]">
      <div class="space-y-6">
        <div class="rounded-lg border border-[#FFD700]/25 bg-[#080A12]/70 p-6 backdrop-blur-sm">
          <p class="font-mono text-[10px] uppercase tracking-[0.3em] text-zinc-500">Ringkasan</p>
          <p class="mt-4 text-sm leading-relaxed text-zinc-300">
            Halo, saya <span class="text-[#FFD700]">Hay Kalrenolatif</span>. Saya menikmati pekerjaan di
            persimpangan antara desain dan kode: membuat antarmuka yang terasa hidup tanpa
            mengorbankan kejelasan dan performa.
          </p>
          <p class="mt-4 text-sm leading-relaxed text-zinc-400">
            Saat ini saya banyak bekerja dengan ekosistem Vue/Nuxt, Tailwind CSS, dan Three.js
            untuk eksperimen visual web. Saya percaya detail kecil — ritme spasi, transisi, dan
            tipografi — yang membuat sebuah produk terasa selesai. Selain itu, saya juga mengerjakan proyek mobile-web panel dengan integrasi API ke satu database terpusat.
          </p>
        </div>

        <div class="rounded-lg border border-white/10 bg-[#080A12]/70 p-6 backdrop-blur-sm">
          <p class="font-mono text-[10px] uppercase tracking-[0.3em] text-zinc-500">Jejak Waktu</p>
          <ol class="mt-5 space-y-5">
            <li v-for="item in timeline" :key="item.year" class="flex gap-4">
              <span class="w-12 shrink-0 font-mono text-xs text-[#FFD700]/80">{{ item.year }}</span>
              <div class="border-l border-[#FFD700]/25 pl-4">
                <p class="text-sm font-medium text-white">{{ item.title }}</p>
                <p class="mt-1 text-xs leading-relaxed text-zinc-500">{{ item.detail }}</p>
              </div>
            </li>
          </ol>
        </div>
      </div>

      <div class="space-y-6">
        <div class="rounded-lg border border-white/10 bg-[#080A12]/70 p-6 backdrop-blur-sm">
          <p class="font-mono text-[10px] uppercase tracking-[0.3em] text-zinc-500">Stack</p>
          <ul class="mt-5 space-y-4">
            <li v-for="skill in skills" :key="skill.name">
              <div class="flex items-center justify-between font-mono text-[11px] uppercase tracking-wider">
                <span class="text-zinc-300">{{ skill.name }}</span>
                <span class="text-[#FFD700]/70">{{ skill.level }}%</span>
              </div>
              <div class="mt-2 h-1 overflow-hidden rounded-full bg-white/10">
                <div
                  class="h-full rounded-full bg-[#FFD700]"
                  :style="{ width: `${skill.level}%` }"
                />
              </div>
            </li>
          </ul>
        </div>

        <div class="rounded-lg border border-[#FFD700]/25 bg-[#FFD700]/5 p-6">
          <p class="font-mono text-[10px] uppercase tracking-[0.3em] text-[#FFD700]/80">
            Ketersediaan
          </p>
          <p class="mt-3 text-sm font-medium text-zinc-200">
            Terbuka untuk proyek freelance, kolaborasi, dan peluang penuh waktu.
          </p>
          <NuxtLink
            to="/contact"
            class="mt-5 inline-flex items-center gap-2 font-mono text-xs uppercase tracking-[0.25em] text-[#FFD700] transition hover:gap-3"
          >
            Mulai Percakapan <span>→</span>
          </NuxtLink>
        </div>
      </div>
    </div>
  </section>
</template>
