<template>
    <div>
        <!-- Loading State -->
        <div v-if="pending"
            class="min-h-screen flex items-center justify-center bg-linear-to-br from-amber-50 via-white to-emerald-50">
            <div class="text-center">
                <div
                    class="w-16 h-16 border-4 border-emerald-200 border-t-emerald-600 rounded-full animate-spin mx-auto mb-4">
                </div>
                <p class="text-gray-500">Memuat konten...</p>
            </div>
        </div>

        <!-- Error State -->
        <div v-else-if="!potensi"
            class="min-h-screen flex items-center justify-center bg-linear-to-br from-amber-50 via-white to-emerald-50">
            <div class="text-center max-w-md mx-auto px-4">
                <div class="w-24 h-24 bg-gray-100 rounded-full flex items-center justify-center mx-auto mb-6">
                    <svg xmlns="http://www.w3.org/2000/svg" class="w-12 h-12 text-gray-400" fill="none"
                        viewBox="0 0 24 24" stroke="currentColor">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                            d="M9.172 16.172a4 4 0 015.656 0M9 10h.01M15 10h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                    </svg>
                </div>
                <h1 class="text-2xl font-bold text-gray-900 mb-2">Potensi Tidak Ditemukan</h1>
                <p class="text-gray-500 mb-6">Maaf, halaman potensi yang Anda cari tidak tersedia.</p>
                <NuxtLink to="/potensi"
                    class="inline-flex items-center gap-2 px-6 py-3 bg-emerald-600 text-white rounded-full font-medium hover:bg-emerald-700 transition">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                        stroke="currentColor" stroke-width="2">
                        <line x1="19" y1="12" x2="5" y2="12"></line>
                        <polyline points="12 19 5 12 12 5"></polyline>
                    </svg>
                    Kembali ke Potensi Desa
                </NuxtLink>
            </div>
        </div>

        <!-- Content -->
        <template v-else>
            <!-- Hero Section -->
            <section class="relative pt-28 pb-20 overflow-hidden">
                <!-- Dynamic Background -->
                <div v-if="potensi.image_url" class="absolute inset-0">
                    <img :src="potensi.image_url" :alt="potensi.title" class="w-full h-full object-cover opacity-40"
                        @error="onImgError" />
                    <div
                        class="absolute inset-0 bg-gradient-to-br from-gray-900/80 to-emerald-900/80 mix-blend-multiply">
                    </div>
                </div>
                <div v-else :class="['absolute inset-0 bg-linear-to-br', potensi.gradient_class]"></div>
                <div class="absolute inset-0 bg-black/30"></div>

                <!-- Pattern Overlay -->
                <div class="absolute inset-0 opacity-10"
                    style="background-image: url('data:image/svg+xml,%3Csvg width=&quot;40&quot; height=&quot;40&quot; viewBox=&quot;0 0 40 40&quot; xmlns=&quot;http://www.w3.org/2000/svg&quot;%3E%3Cg fill=&quot;%23fff&quot; fill-opacity=&quot;0.4&quot; fill-rule=&quot;evenodd&quot;%3E%3Cpath d=&quot;M0 40L40 0H20L0 20M40 40V20L20 40&quot;/%3E%3C/g%3E%3C/svg%3E')">
                </div>

                <!-- Decorative Circles -->
                <div class="absolute top-10 right-10 w-72 h-72 bg-white/10 rounded-full blur-3xl"></div>
                <div
                    class="absolute bottom-0 left-0 w-96 h-96 bg-black/10 rounded-full blur-3xl -translate-x-1/2 translate-y-1/2">
                </div>

                <div class="container mx-auto px-4 relative z-10">
                    <NuxtLink to="/potensi"
                        class="inline-flex items-center gap-2 text-white/80 hover:text-white transition mb-8 group">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2"
                            class="group-hover:-translate-x-1 transition-transform">
                            <line x1="19" y1="12" x2="5" y2="12"></line>
                            <polyline points="12 19 5 12 12 5"></polyline>
                        </svg>
                        Kembali ke Potensi Desa
                    </NuxtLink>

                    <div class="max-w-4xl">
                        <!-- Category Badge -->
                        <div
                            class="inline-flex items-center gap-2 px-4 py-2 bg-white/20 backdrop-blur-sm rounded-full text-white text-sm font-semibold mb-6 border border-white/30">
                            <span class="w-2 h-2 bg-white rounded-full animate-pulse"></span>
                            {{ potensi.category }}
                        </div>

                        <!-- Title -->
                        <h1
                            class="text-4xl md:text-5xl lg:text-6xl font-bold text-white mb-6 leading-tight drop-shadow-lg">
                            {{ potensi.title }}
                        </h1>

                        <!-- Description -->
                        <p class="text-xl text-white/90 leading-relaxed max-w-2xl">
                            {{ potensi.description }}
                        </p>
                    </div>
                </div>
            </section>

            <!-- Stats Cards -->
            <section class="relative -mt-10 z-20">
                <div class="container mx-auto px-4">
                    <div class="max-w-5xl mx-auto">
                        <div v-if="parsedStats.length" class="grid grid-cols-2 md:grid-cols-4 gap-4">
                            <div v-for="(stat, index) in parsedStats" :key="index"
                                class="bg-white rounded-2xl p-6 shadow-xl border border-gray-100 text-center hover:shadow-2xl hover:-translate-y-1 transition-all duration-300">
                                <div
                                    class="text-3xl md:text-4xl font-bold bg-linear-to-r from-emerald-600 to-teal-600 bg-clip-text text-transparent mb-2">
                                    {{ stat.value }}
                                </div>
                                <div class="text-sm text-gray-500 font-medium">{{ stat.label }}</div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Content Section -->
            <section class="py-20 bg-white">
                <div class="container mx-auto px-4">
                    <div class="max-w-3xl mx-auto">
                        <!-- Content -->
                        <article class="prose prose-lg prose-emerald max-w-none">
                            <div v-html="potensi.content"
                                class="text-gray-700 leading-relaxed [&>p]:mb-6 [&>p]:text-lg [&>h3]:text-2xl [&>h3]:font-bold [&>h3]:text-gray-900 [&>h3]:mt-10 [&>h3]:mb-4 [&>ul]:my-6 [&>ul]:space-y-3 [&>ul>li]:text-gray-700 [&>ul>li]:pl-2 [&>ul]:list-none [&>ul>li]:relative [&>ul>li]:before:content-['✓'] [&>ul>li]:before:text-emerald-500 [&>ul>li]:before:font-bold [&>ul>li]:before:mr-3">
                            </div>
                        </article>

                        <!-- Tags -->
                        <div v-if="potensi.tags?.length" class="mt-16 pt-8 border-t border-gray-100">
                            <h4 class="text-sm font-semibold text-gray-500 uppercase tracking-wider mb-4">Kata Kunci
                            </h4>
                            <div class="flex flex-wrap gap-3">
                                <span v-for="tag in potensi.tags" :key="tag"
                                    :class="['px-5 py-2.5 rounded-full text-sm font-medium border transition', getCategoryStyle(potensi.category)]">
                                    {{ tag }}
                                </span>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Gallery Section -->
            <section class="py-20 bg-linear-to-br from-gray-50 to-slate-100">
                <div class="container mx-auto px-4">
                    <div class="text-center mb-12">
                        <span
                            :class="['font-semibold text-sm uppercase tracking-wider', getCategoryTextColor(potensi.category)]">Dokumentasi</span>
                        <h2 class="text-3xl font-bold text-gray-900 mt-2">Galeri {{ potensi.title }}</h2>
                    </div>
                    <div class="max-w-5xl mx-auto">
                        <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
                            <div v-for="i in 4" :key="i" :class="[
                                'rounded-2xl overflow-hidden hover:scale-105 transition-transform duration-300 cursor-pointer shadow-lg',
                                i === 1 ? 'col-span-2 row-span-2' : ''
                            ]">
                                <div
                                    :class="['w-full h-full bg-linear-to-br flex items-center justify-center', potensi.gradient_class, i === 1 ? 'min-h-64' : 'aspect-square']">
                                    <svg xmlns="http://www.w3.org/2000/svg" :width="i === 1 ? 64 : 48"
                                        :height="i === 1 ? 64 : 48" viewBox="0 0 24 24" fill="none"
                                        stroke="currentColor" stroke-width="1" class="text-white/40">
                                        <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                                        <circle cx="8.5" cy="8.5" r="1.5"></circle>
                                        <polyline points="21 15 16 10 5 21"></polyline>
                                    </svg>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- CTA Section -->
            <section class="py-20 bg-white">
                <div class="container mx-auto px-4">
                    <div class="max-w-4xl mx-auto">
                        <div :class="['rounded-3xl p-10 md:p-14 text-center bg-linear-to-br', potensi.gradient_class]">
                            <div class="max-w-2xl mx-auto">
                                <h3 class="text-3xl md:text-4xl font-bold text-white mb-4 drop-shadow-lg">Tertarik untuk
                                    Mengunjungi?</h3>
                                <p class="text-white/90 text-lg mb-8">
                                    Hubungi kami untuk informasi lebih lanjut atau kunjungi langsung lokasi {{
                                        potensi.title }}.
                                </p>
                                <div class="flex flex-wrap justify-center gap-4">
                                    <NuxtLink to="/kontak"
                                        class="inline-flex items-center gap-2 px-8 py-4 bg-white text-gray-900 rounded-full font-semibold hover:bg-gray-100 transition shadow-xl hover:shadow-2xl hover:-translate-y-1">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20"
                                            viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                            <path
                                                d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z">
                                            </path>
                                        </svg>
                                        Hubungi Kami
                                    </NuxtLink>
                                    <a href="#"
                                        class="inline-flex items-center gap-2 px-8 py-4 bg-white/20 backdrop-blur-sm text-white rounded-full font-semibold hover:bg-white/30 transition border border-white/30">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20"
                                            viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                            <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path>
                                            <circle cx="12" cy="10" r="3"></circle>
                                        </svg>
                                        Lihat di Peta
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Related Potensi -->
            <section v-if="relatedPotensi.length" class="py-20 bg-linear-to-br from-gray-50 to-slate-100">
                <div class="container mx-auto px-4">
                    <div class="text-center mb-12">
                        <span class="text-emerald-600 font-semibold text-sm uppercase tracking-wider">Jelajahi
                            Lainnya</span>
                        <h2 class="text-3xl font-bold text-gray-900 mt-2">Potensi Desa Lainnya</h2>
                    </div>
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-8 max-w-6xl mx-auto">
                        <NuxtLink v-for="item in relatedPotensi" :key="item.id" :to="`/potensi/${item.slug}`"
                            class="group">
                            <div
                                class="bg-white rounded-3xl overflow-hidden border border-gray-100 hover:border-emerald-200 shadow-sm hover:shadow-xl transition-all duration-300 h-full">
                                <div :class="['h-48 bg-linear-to-br relative overflow-hidden', item.gradient_class]">
                                    <div class="absolute inset-0 bg-black/10 group-hover:bg-black/0 transition"></div>
                                    <div class="absolute bottom-4 left-4">
                                        <span
                                            class="px-3 py-1 bg-white/90 backdrop-blur rounded-full text-xs font-bold text-gray-800">
                                            {{ item.category }}
                                        </span>
                                    </div>
                                </div>
                                <div class="p-6">
                                    <h3 class="text-xl font-bold text-gray-900 group-hover:text-emerald-600 transition">
                                        {{ item.title }}
                                    </h3>
                                </div>
                            </div>
                        </NuxtLink>
                    </div>
                </div>
            </section>
        </template>
    </div>
</template>

<script setup lang="ts">
import type { Potensi } from '~/types/database.types'

const route = useRoute()
const slug = route.params.slug as string

const { getPotensiBySlug, getRelatedPotensi } = usePotensi()

const { data: potensi, pending } = await useAsyncData<Potensi | null>(
    `potensi-${slug}`,
    () => getPotensiBySlug(slug)
)

const relatedPotensi = ref<any[]>([])

onMounted(async () => {
    if (potensi.value) {
        relatedPotensi.value = await getRelatedPotensi(potensi.value.category, slug, 3)
    }
})

const parsedStats = computed(() => {
    if (!potensi.value?.stats) return []
    const stats = potensi.value.stats as Record<string, string>
    const labelMap: Record<string, string> = {
        luas: 'Luas Lahan',
        kelompok_tani: 'Kelompok Tani',
        produksi: 'Produksi',
        petani: 'Petani Aktif',
        tinggi: 'Tinggi',
        pengunjung: 'Pengunjung',
        fasilitas: 'Fasilitas',
        rating: 'Rating',
        pengrajin: 'Pengrajin',
        produk: 'Jenis Produk',
        ekspor: 'Pasar Ekspor',
        omset: 'Omset',
        populasi: 'Populasi',
        peternak: 'Peternak',
        juara: 'Prestasi',
        harga: 'Harga',
        sanggar: 'Sanggar Seni',
        seniman: 'Seniman',
        pertunjukan: 'Pertunjukan',
        wisatawan: 'Wisatawan'
    }
    return Object.entries(stats).map(([key, value]) => ({
        label: labelMap[key] || key,
        value
    }))
})

const getCategoryStyle = (category: string) => {
    const styles: Record<string, string> = {
        'Pertanian': 'bg-emerald-50 text-emerald-700 border-emerald-200',
        'Pariwisata': 'bg-blue-50 text-blue-700 border-blue-200',
        'UMKM': 'bg-orange-50 text-orange-700 border-orange-200',
        'Perkebunan': 'bg-amber-50 text-amber-700 border-amber-200',
        'Peternakan': 'bg-red-50 text-red-700 border-red-200',
        'Budaya': 'bg-purple-50 text-purple-700 border-purple-200'
    }
    return styles[category] || 'bg-gray-50 text-gray-700 border-gray-200'
}

const getCategoryTextColor = (category: string) => {
    const colors: Record<string, string> = {
        'Pertanian': 'text-emerald-600',
        'Pariwisata': 'text-blue-600',
        'UMKM': 'text-orange-600',
        'Perkebunan': 'text-amber-600',
        'Peternakan': 'text-red-600',
        'Budaya': 'text-purple-600'
    }
    return colors[category] || 'text-gray-600'
}

useSeoMeta({
    title: () => potensi.value ? `${potensi.value.title} - Potensi Desa` : 'Potensi Tidak Ditemukan',
    description: () => potensi.value?.description || ''
})
// Image error handler
const onImgError = (e: Event) => {
    const target = e.target as HTMLImageElement
    target.style.display = 'none'
    // Fallback logic handled by v-if/v-else structure or could be added here to force gradient
}
</script>
