<script setup lang="ts">
const STORAGE_KEY = 'btanzy:perf-notice-dismissed'

const visible = ref(false)
let showTimer: ReturnType<typeof setTimeout> | undefined

const dismiss = () => {
  visible.value = false

  try {
    sessionStorage.setItem(STORAGE_KEY, '1')
  } catch {
    // Storage bisa tidak tersedia (mis. private mode); abaikan.
  }
}

onMounted(() => {
  // Tampilkan hanya di perangkat mobile/tablet.
  if (!window.matchMedia('(max-width: 1023px)').matches) return

  try {
    if (sessionStorage.getItem(STORAGE_KEY) === '1') return
  } catch {
    // Abaikan kegagalan storage.
  }

  showTimer = setTimeout(() => {
    visible.value = true
  }, 1200)
})

onBeforeUnmount(() => {
  if (showTimer) clearTimeout(showTimer)
})
</script>

<template>
  <Transition
    enter-active-class="transition duration-300 ease-out"
    enter-from-class="translate-y-3 opacity-0"
    enter-to-class="translate-y-0 opacity-100"
    leave-active-class="transition duration-200 ease-in"
    leave-from-class="translate-y-0 opacity-100"
    leave-to-class="translate-y-3 opacity-0"
  >
    <div
      v-if="visible"
      role="note"
      aria-label="Pemberitahuan performa"
      class="fixed inset-x-4 bottom-4 z-[60] mx-auto flex max-w-md items-start gap-3 rounded-lg border border-[#FFD700]/40 bg-[#080A12]/95 p-4 shadow-[0_0_24px_rgba(255,215,0,0.12)] backdrop-blur-md sm:inset-x-auto sm:right-6 sm:bottom-6 sm:mx-0 lg:hidden"
    >
      <span class="mt-0.5 text-[#FFD700]" aria-hidden="true">◆</span>

      <p class="flex-1 font-mono text-[11px] leading-relaxed text-zinc-300">
        Untuk performa paling lancar, sebaiknya buka portofolio ini di
        <span class="text-[#FFD700]">laptop atau PC</span>. Animasi WebGL bisa terasa berat di perangkat mobile.
      </p>

      <button
        type="button"
        class="-mr-1 -mt-1 rounded p-1 font-mono text-sm leading-none text-zinc-500 transition hover:text-white focus:outline-none focus-visible:ring-2 focus-visible:ring-[#FFD700]/50"
        aria-label="Tutup pemberitahuan"
        @click="dismiss"
      >
        ×
      </button>
    </div>
  </Transition>
</template>
