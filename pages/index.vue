<script setup lang="ts">
useHead({ title: 'BTANZY // Home' })

const { setSceneMode } = useShaderState()

onMounted(() => setSceneMode('home'))

const stats = [
  { label: 'STATUS', value: 'Fresh Graduate' },
  { label: 'FOKUS', value: 'WEB &  Mobile UI / Fullstack' },
  { label: 'COUNTRY', value: 'INDONESIA' },
]
</script>

<template>
  <section class="mx-auto flex min-h-dvh w-full max-w-6xl flex-col justify-center px-4 pt-28 pb-16 md:px-8">
    <div class="mb-8 flex items-center gap-3 font-mono text-[10px] uppercase tracking-[0.35em] text-[#FFD700]/70">
      <span class="h-px w-10 bg-[#FFD700]/50" />
      <span>System Online</span>
      <span class="animate-pulse text-[#FFD700]">●</span>
    </div>

    <div class="grid items-end gap-10 lg:grid-cols-[1.4fr_1fr]">
      <div>
        <p class="font-mono text-xs uppercase tracking-[0.4em] text-zinc-500">
          Creative Developer / Portfolio
        </p>

        <h1 class="mt-4 text-5xl font-semibold leading-none tracking-tight sm:text-7xl lg:text-8xl">
          BTANZY
          <span class="block text-[#FFD700]">.Vis</span>
        </h1>

        <p class="mt-6 max-w-xl text-sm leading-relaxed text-zinc-400 sm:text-base">
          Saya membangun antarmuka web yang bersih, cepat, dan sedikit dramatis.
          Fokus pada Nuxt, Vue, dan eksperimen visual berbasis WebGL.
        </p>

        <div class="mt-10 flex flex-wrap items-center gap-4">
          <NuxtLink
            to="/works"
            class="group inline-flex items-center gap-2 rounded border border-[#FFD700]/60 bg-[#FFD700]/10 px-5 py-3 font-mono text-xs uppercase tracking-[0.25em] text-[#FFD700] transition hover:bg-[#FFD700] hover:text-black"
          >
            Lihat Karya
            <span class="transition-transform group-hover:translate-x-1">→</span>
          </NuxtLink>

          <NuxtLink
            to="/contact"
            class="inline-flex items-center gap-2 rounded border border-white/15 px-5 py-3 font-mono text-xs uppercase tracking-[0.25em] text-zinc-300 transition hover:border-[#FFD700]/50 hover:text-white"
          >
            Hubungi Saya
          </NuxtLink>
        </div>
      </div>

      <div class="rounded-lg border border-[#FFD700]/25 bg-[#080A12]/70 p-5 backdrop-blur-md">
        <div class="mb-4 flex items-center justify-between border-b border-white/10 pb-3 font-mono text-[10px] uppercase tracking-[0.3em] text-zinc-500">
          <span>Console</span>
          <span class="text-[#FFD700]">v1.0</span>
        </div>

        <dl class="space-y-3">
          <div v-for="item in stats" :key="item.label" class="flex items-center justify-between gap-4">
            <dt class="font-mono text-[10px] uppercase tracking-[0.25em] text-zinc-500">
              {{ item.label }}
            </dt>
            <dd class="font-mono text-xs text-white">{{ item.value }}</dd>
          </div>
        </dl>

        <div class="mt-5 border-t border-white/10 pt-4">
          <div class="h-1 w-full overflow-hidden rounded-full bg-white/10">
            <div class="h-full w-2/3 rounded-full bg-[#FFD700]" />
          </div>
          <p class="mt-2 font-mono text-[10px] uppercase tracking-[0.25em] text-zinc-600">
            Rendering pipeline aktif
          </p>
        </div>
      </div>
    </div>
  </section>
</template>
