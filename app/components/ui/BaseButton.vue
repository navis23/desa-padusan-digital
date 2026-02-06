<template>
  <button
    :class="[
      'inline-flex items-center justify-center font-bold px-6 py-3 md:px-8 md:py-4 rounded-full transition-all duration-300 cursor-pointer',
      (!variant || variant === 'primary') ? 'bg-emerald-600 text-white hover:bg-emerald-700 shadow-lg shadow-emerald-900/20 hover:shadow-xl hover:-translate-y-0.5' : '',
      variant === 'secondary' ? 'bg-white text-gray-700 border border-gray-200 hover:bg-gray-50 hover:border-gray-300' : '',
      variant === 'outline' ? 'bg-white/10 backdrop-blur-md text-white border border-white/20 hover:bg-white/20' : '',
      variant === 'ghost' ? 'text-emerald-600 hover:text-emerald-700 hover:bg-emerald-50 px-4' : ''
    ]"
  >
    <slot />
  </button>
</template>

<script setup lang="ts">
withDefaults(defineProps<{
  variant?: 'primary' | 'secondary' | 'outline' | 'ghost'
}>(), {
  variant: 'primary'
})
</script>
