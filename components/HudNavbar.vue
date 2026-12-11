<!-- components/HudNavbar.vue -->
<script setup lang="ts">
const route = useRoute()

const navItems = [
  { code: '01', label: 'HOME', to: '/' },
  { code: '02', label: 'WORKS', to: '/works' },
  { code: '03', label: 'ABOUT', to: '/about' },
  { code: '04', label: 'CONTACT', to: '/contact' },
]
</script>

<template>
  <header class="fixed top-0 left-0 right-0 z-50 px-3 py-3 sm:px-4 sm:py-4 md:px-8">
    <nav
      class="mx-auto flex max-w-6xl items-center justify-between rounded-lg border border-[#FFD700]/25 bg-[#080A12]/75 px-3 py-2.5 backdrop-blur-md sm:px-5 sm:py-3"
    >
      <!-- Identitas / Brand HUD -->
      <NuxtLink to="/" class="flex items-center gap-2 group sm:gap-3">
        <span class="h-2 w-2 rotate-45 border border-[#FFD700] bg-[#FFD700]/30 transition-all duration-300 group-hover:bg-[#FFD700] group-hover:shadow-[0_0_10px_#FFD700] sm:h-2.5 sm:w-2.5"></span>
        <span class="font-mono text-[11px] font-semibold tracking-widest text-white sm:text-sm">
          BTNZY<span class="text-[#FFD700]">.LIB</span>
        </span>
      </NuxtLink>

      <!-- Menu 4 Halaman -->
      <ul class="flex items-center gap-0.5 sm:gap-2">
        <li v-for="item in navItems" :key="item.to">
          <NuxtLink
            :to="item.to"
            class="relative flex items-center gap-1 rounded px-1.5 py-1.5 font-mono text-[10px] tracking-wider transition-all duration-200 sm:gap-1.5 sm:px-3 sm:text-xs"
            :class="
              route.path === item.to
                ? 'bg-[#FFD700]/15 text-[#FFD700] border border-[#FFD700]/50 shadow-[0_0_12px_rgba(255,215,0,0.2)]'
                : 'text-zinc-400 border border-transparent hover:text-white hover:bg-white/5'
            "
          >
            <span class="hidden text-[10px] opacity-60 sm:inline">{{ item.code }}</span>
            <span>{{ item.label }}</span>
          </NuxtLink>
        </li>
      </ul>
    </nav>
  </header>
</template>