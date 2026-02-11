<template>
    <div>
        <!-- Hero Section -->
        <section class="relative py-20 bg-linear-to-br from-amber-50 via-white to-emerald-50 overflow-hidden">
            <div
                class="absolute top-0 right-0 w-96 h-96 bg-amber-100/50 rounded-full blur-3xl -translate-y-1/2 translate-x-1/2">
            </div>
            <div class="container mx-auto px-4 relative z-10">
                <div class="max-w-3xl">
                    <div
                        class="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-amber-100 text-amber-700 text-sm font-semibold mb-6">
                        <span class="w-2 h-2 rounded-full bg-amber-500"></span>
                        Kekayaan Desa
                    </div>
                    <h1 class="text-4xl md:text-5xl font-bold text-gray-900 mb-6 leading-tight">
                        Potensi Desa
                    </h1>
                    <p class="text-lg text-gray-600 leading-relaxed">
                        Jelajahi berbagai potensi dan sumber daya yang dimiliki desa kami, dari pertanian hingga wisata
                        dan UMKM lokal.
                    </p>
                </div>
            </div>
        </section>

        <!-- Potensi Cards -->
        <section class="py-16 bg-white">
            <div class="container mx-auto px-4">
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
                    <NuxtLink v-for="(item, index) in potentials" :key="index" :to="`/potensi/${item.slug}`"
                        class="group bg-white rounded-3xl overflow-hidden border border-gray-100 hover:border-emerald-100 shadow-sm hover:shadow-xl transition-all duration-300">
                        <div class="h-48 relative overflow-hidden bg-gray-100">
                            <!-- Real image -->
                            <img v-if="item.image_url" :src="item.image_url" :alt="item.title"
                                class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500"
                                @error="onImgError" />
                            <!-- Gradient Fallback -->
                            <div v-else class="h-full w-full relative" :class="item.gradient">
                                <div class="absolute inset-0 flex items-center justify-center text-white/30"></div>
                                <div class="absolute inset-0 bg-linear-to-t from-black/40 to-transparent"></div>
                                <div class="absolute bottom-4 left-4 right-4">
                                    <span
                                        class="px-3 py-1 rounded-full bg-white/20 backdrop-blur text-white text-xs font-medium">
                                        {{ item.category }}
                                    </span>
                                </div>
                            </div>
                            <!-- Overlay Label for Real Image -->
                            <div v-if="item.image_url" class="absolute bottom-4 left-4 right-4">
                                <span
                                    class="px-3 py-1 rounded-full bg-white/90 backdrop-blur text-gray-800 text-xs font-bold shadow-xs">
                                    {{ item.category }}
                                </span>
                            </div>
                        </div>
                        <div class="p-6">
                            <h3
                                class="text-xl font-bold text-gray-900 mb-3 group-hover:text-emerald-600 transition-colors">
                                {{ item.title }}
                            </h3>
                            <p class="text-gray-600 leading-relaxed mb-4">
                                {{ item.description }}
                            </p>
                            <div class="flex flex-wrap gap-2">
                                <span v-for="tag in item.tags" :key="tag"
                                    class="px-3 py-1 rounded-full bg-gray-100 text-gray-600 text-xs font-medium">
                                    {{ tag }}
                                </span>
                            </div>
                        </div>
                    </NuxtLink>
                </div>
            </div>
        </section>

        <!-- Statistics -->
        <section class="py-16 bg-gray-50">
            <div class="container mx-auto px-4">
                <div class="text-center mb-12">
                    <h2 class="text-3xl font-bold text-gray-900 mb-4">Angka Potensi Desa</h2>
                    <p class="text-gray-600">Data potensi ekonomi dan sumber daya desa</p>
                </div>
                <div class="grid grid-cols-2 md:grid-cols-4 gap-6">
                    <div class="bg-white rounded-2xl p-6 text-center shadow-sm border border-gray-100">
                        <div class="text-4xl font-bold text-emerald-600 mb-2">450</div>
                        <div class="text-gray-600 text-sm">Hektar Sawah</div>
                    </div>
                    <div class="bg-white rounded-2xl p-6 text-center shadow-sm border border-gray-100">
                        <div class="text-4xl font-bold text-blue-600 mb-2">127</div>
                        <div class="text-gray-600 text-sm">UMKM Aktif</div>
                    </div>
                    <div class="bg-white rounded-2xl p-6 text-center shadow-sm border border-gray-100">
                        <div class="text-4xl font-bold text-orange-600 mb-2">5</div>
                        <div class="text-gray-600 text-sm">Destinasi Wisata</div>
                    </div>
                    <div class="bg-white rounded-2xl p-6 text-center shadow-sm border border-gray-100">
                        <div class="text-4xl font-bold text-purple-600 mb-2">12</div>
                        <div class="text-gray-600 text-sm">Kelompok Tani</div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Gallery -->
        <section class="py-16 bg-white">
            <div class="container mx-auto px-4">
                <div class="text-center mb-12">
                    <h2 class="text-3xl font-bold text-gray-900 mb-4">Galeri Potensi</h2>
                    <p class="text-gray-600">Dokumentasi keindahan dan kekayaan desa</p>
                </div>
                <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
                    <div v-for="i in 8" :key="i"
                        class="aspect-square bg-linear-to-br from-gray-200 to-gray-300 rounded-2xl overflow-hidden hover:scale-105 transition-transform duration-300 cursor-pointer">
                        <div class="w-full h-full flex items-center justify-center text-gray-400">
                            <svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="1" stroke-linecap="round"
                                stroke-linejoin="round">
                                <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                                <circle cx="8.5" cy="8.5" r="1.5"></circle>
                                <polyline points="21 15 16 10 5 21"></polyline>
                            </svg>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </div>
</template>

<script setup lang="ts">
useSeoMeta({
    title: 'Potensi Desa - Desa Digital',
    description: 'Jelajahi potensi desa kami: pertanian, pariwisata, UMKM, dan sumber daya alam yang melimpah.'
})

// Use cached composable for potensi data
const { data: cachedPotensi, fetch: fetchPotensi } = useCachedPotensi()
const potentials = ref<Array<{
    slug: string;
    title: string;
    category: string;
    description: string;
    tags?: string[];
    gradient: string;
    image_url?: string;
}>>([])
const loading = ref(true)

// Gradient mapping based on category
const getCategoryGradient = (category: string) => {
    const gradients: Record<string, string> = {
        'Pertanian': 'from-emerald-400 to-green-600',
        'Pariwisata': 'from-blue-400 to-cyan-600',
        'UMKM': 'from-amber-400 to-orange-600',
        'Perkebunan': 'from-yellow-600 to-amber-800',
        'Peternakan': 'from-orange-400 to-red-600',
        'Budaya': 'from-purple-400 to-pink-600',
    }
    return gradients[category] || 'from-gray-400 to-gray-600'
}

onMounted(async () => {
    const data = await fetchPotensi()
    potentials.value = (data || []).map((p: any) => ({
        slug: p.slug,
        title: p.title,
        category: p.category || 'Potensi',
        description: p.description || '',
        tags: p.tags || [],
        gradient: p.gradient_class || getCategoryGradient(p.category),
        image_url: p.image_url || null
    }))
    loading.value = false
})
// Image error handler
const onImgError = (e: Event) => {
    const target = e.target as HTMLImageElement
    target.style.display = 'none'
    const parent = target.parentElement
    if (parent) {
        // Fallback to gradient if image fails
        parent.className = 'h-48 relative overflow-hidden bg-linear-to-br from-emerald-400 to-teal-600'
        const overlay = document.createElement('div')
        overlay.className = 'absolute inset-0 bg-linear-to-t from-black/40 to-transparent'
        parent.appendChild(overlay)
    }
}
</script>
