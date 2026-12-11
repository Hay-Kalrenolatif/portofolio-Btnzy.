<script setup lang="ts">
useHead({ title: 'BTANZY // Contact' })

const { setSceneMode } = useShaderState()

onMounted(() => setSceneMode('contact'))

const channels = [
  { label: 'Email', value: 'btanzy05@gmail.com', href: 'mailto:btanzy05@gmail.com' },
  { label: 'GitHub', value: 'github.com/Hay-Kalrenolatif', href: 'https://github.com/Hay-Kalrenolatif' },
  { label: 'Instagram', value: '@botan.gelap', href: 'https://www.instagram.com/botan.gelap/' },
  { label: 'Whatsapp', value: '+62 83825968533', href: 'https://wa.me/6283825968533' },
]
</script>

<template>
  <section class="mx-auto flex min-h-dvh w-full max-w-6xl flex-col justify-center px-4 pt-28 pb-16 md:px-8">
    <header class="mb-10">
      <div class="flex items-center gap-3 font-mono text-[10px] uppercase tracking-[0.35em] text-[#FFD700]/70">
        <span class="h-px w-10 bg-[#FFD700]/50" />
        <span>Saluran Komunikasi</span>
      </div>

      <h1 class="mt-4 text-4xl font-semibold tracking-tight sm:text-6xl">
        CONTACT<span class="text-[#FFD700]">.ME</span>
      </h1>
      <p class="mt-3 max-w-xl text-sm leading-relaxed text-zinc-400">
        Punya ide, pertanyaan, atau ingin bekerja sama? Kirim pesan dan saya akan membalas
        secepatnya.
      </p>
    </header>

    <div class="grid gap-6 lg:grid-cols-[1fr_1.1fr]">
      <div class="space-y-4">
        <a
          v-for="channel in channels"
          :key="channel.label"
          :href="channel.href"
          target="_blank"
          rel="noopener noreferrer"
          class="group flex items-center justify-between rounded-lg border border-white/10 bg-[#080A12]/70 px-5 py-4 backdrop-blur-sm transition hover:border-[#FFD700]/50"
        >
          <div>
            <p class="font-mono text-[10px] uppercase tracking-[0.3em] text-zinc-500">
              {{ channel.label }}
            </p>
            <p class="mt-1 text-sm text-white transition group-hover:text-[#FFD700]">
              {{ channel.value }}
            </p>
          </div>
          <span class="font-mono text-xs text-zinc-600 transition group-hover:text-[#FFD700]">↗</span>
        </a>
      </div>

      <div class="rounded-lg border border-[#FFD700]/25 bg-[#080A12]/70 p-6 backdrop-blur-md">
        <div class="flex items-center justify-between border-b border-white/10 pb-4">
          <p class="font-mono text-[10px] uppercase tracking-[0.3em] text-zinc-500">
            Status
          </p>
          <span class="inline-flex items-center gap-2 font-mono text-[10px] uppercase tracking-[0.2em] text-[#FFD700]">
            <span class="h-2 w-2 animate-pulse rounded-full bg-[#FFD700]" />
            Tersedia
          </span>
        </div>

        <dl class="mt-5 space-y-4 text-sm">
          <div class="flex items-center justify-between gap-4">
            <dt class="font-mono text-[10px] uppercase tracking-[0.25em] text-zinc-500">Respon</dt>
            <dd class="text-zinc-300">± 24 jam</dd>
          </div>
          <div class="flex items-center justify-between gap-4">
            <dt class="font-mono text-[10px] uppercase tracking-[0.25em] text-zinc-500">Zona Waktu</dt>
            <dd class="text-zinc-300">WIB (GMT+7)</dd>
          </div>
          <div class="flex items-center justify-between gap-4">
            <dt class="font-mono text-[10px] uppercase tracking-[0.25em] text-zinc-500">Tipe Proyek</dt>
            <dd class="text-zinc-300">Web / UI / Mobile</dd>
          </div>
        </dl>

        <a
          href="mailto:btanzy05@gmail.com?subject=Halo%20Btanzy"
          class="mt-8 inline-flex w-full items-center justify-center gap-2 rounded border border-[#FFD700]/60 bg-[#FFD700]/10 px-5 py-3 font-mono text-xs uppercase tracking-[0.25em] text-[#FFD700] transition hover:bg-[#FFD700] hover:text-black"
        >
          Tulis Email
          <span>→</span>
        </a>
      </div>
    </div>
  </section>
</template>
