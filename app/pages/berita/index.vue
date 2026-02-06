<template>
    <div>
        <!-- Hero Section -->
        <section class="relative py-20 bg-gradient-to-br from-rose-50 via-white to-orange-50 overflow-hidden">
            <div
                class="absolute top-0 left-0 w-96 h-96 bg-rose-100/50 rounded-full blur-3xl -translate-y-1/2 -translate-x-1/2">
            </div>
            <div class="container mx-auto px-4 relative z-10">
                <div class="max-w-3xl">
                    <div
                        class="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-rose-100 text-rose-700 text-sm font-semibold mb-6">
                        <span class="w-2 h-2 rounded-full bg-rose-500"></span>
                        Kabar Terkini
                    </div>
                    <h1 class="text-4xl md:text-5xl font-bold text-gray-900 mb-6 leading-tight">
                        Berita Desa
                    </h1>
                    <p class="text-lg text-gray-600 leading-relaxed">
                        Ikuti perkembangan terbaru, kegiatan, dan informasi penting seputar desa kami.
                    </p>
                </div>
            </div>
        </section>

        <!-- Category Filter -->
        <section class="py-6 bg-white border-b border-gray-100 sticky top-16 z-40">
            <div class="container mx-auto px-4">
                <div class="flex flex-wrap gap-3">
                    <button v-for="cat in categories" :key="cat.id" @click="selectedCategory = cat.id" :class="[
                        'px-4 py-2 rounded-full text-sm font-medium transition-all',
                        selectedCategory === cat.id
                            ? 'bg-emerald-600 text-white shadow-lg shadow-emerald-500/20'
                            : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
                    ]">
                        {{ cat.name }}
                    </button>
                </div>
            </div>
        </section>

        <!-- News Grid -->
        <section class="py-16 bg-gray-50">
            <div class="container mx-auto px-4">
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
                    <NuxtLink v-for="(news, index) in newsItems" :key="index" :to="`/berita/${news.slug}`"
                        class="group bg-white rounded-3xl overflow-hidden border border-gray-100 hover:border-emerald-100 shadow-sm hover:shadow-xl transition-all duration-300">
                        <div class="h-48 bg-gradient-to-br from-gray-200 to-gray-300 relative overflow-hidden">
                            <div
                                class="absolute inset-0 flex items-center justify-center text-gray-400 group-hover:scale-110 transition-transform duration-500">
                                <svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="1" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                                    <circle cx="8.5" cy="8.5" r="1.5"></circle>
                                    <polyline points="21 15 16 10 5 21"></polyline>
                                </svg>
                            </div>
                            <div class="absolute top-4 left-4">
                                <span
                                    class="px-3 py-1 rounded-full bg-white/90 backdrop-blur text-gray-800 text-xs font-bold">
                                    {{ news.date }}
                                </span>
                            </div>
                        </div>
                        <div class="p-6">
                            <div class="flex items-center gap-2 mb-3">
                                <span :class="['px-2 py-1 rounded-full text-xs font-medium', news.categoryColor]">
                                    {{ news.category }}
                                </span>
                            </div>
                            <h3
                                class="text-xl font-bold text-gray-900 mb-3 group-hover:text-emerald-600 transition-colors line-clamp-2">
                                {{ news.title }}
                            </h3>
                            <p class="text-gray-600 leading-relaxed line-clamp-3 mb-4">
                                {{ news.excerpt }}
                            </p>
                            <span
                                class="inline-flex items-center text-emerald-600 font-semibold group-hover:gap-2 transition-all">
                                Baca Selengkapnya
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round" class="ml-1">
                                    <line x1="5" y1="12" x2="19" y2="12"></line>
                                    <polyline points="12 5 19 12 12 19"></polyline>
                                </svg>
                            </span>
                        </div>
                    </NuxtLink>
                </div>

                <!-- Pagination -->
                <div class="mt-12 flex justify-center gap-2">
                    <button class="w-10 h-10 rounded-full bg-emerald-600 text-white font-medium">1</button>
                    <button
                        class="w-10 h-10 rounded-full bg-white text-gray-600 font-medium hover:bg-gray-100 border border-gray-200">2</button>
                    <button
                        class="w-10 h-10 rounded-full bg-white text-gray-600 font-medium hover:bg-gray-100 border border-gray-200">3</button>
                    <button
                        class="w-10 h-10 rounded-full bg-white text-gray-600 font-medium hover:bg-gray-100 border border-gray-200">
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
                            class="mx-auto">
                            <polyline points="9 18 15 12 9 6"></polyline>
                        </svg>
                    </button>
                </div>
            </div>
        </section>
    </div>
</template>

<script setup lang="ts">
useSeoMeta({
    title: 'Berita Desa - Desa Digital',
    description: 'Berita terkini, kegiatan, dan informasi penting seputar desa. Ikuti perkembangan pembangunan dan aktivitas masyarakat.'
})

const categories = [
    { id: 'all', name: 'Semua' },
    { id: 'pembangunan', name: 'Pembangunan' },
    { id: 'kegiatan', name: 'Kegiatan' },
    { id: 'pengumuman', name: 'Pengumuman' },
    { id: 'sosial', name: 'Sosial' },
]

const selectedCategory = ref('all')

const newsItems = [
    {
        title: 'Musyawarah Perencanaan Pembangunan Desa Tahun 2027',
        slug: 'musrenbangdes-2027',
        date: '12 Okt 2026',
        category: 'Pembangunan',
        categoryColor: 'bg-emerald-100 text-emerald-700',
        excerpt: 'Masyarakat desa berkumpul untuk membahas prioritas pembangunan tahun depan demi kemajuan bersama dalam forum musrenbangdes.'
    },
    {
        title: 'Penyaluran Bantuan Langsung Tunai (BLT) Tahap 3',
        slug: 'penyaluran-blt-tahap-3',
        date: '10 Okt 2026',
        category: 'Sosial',
        categoryColor: 'bg-blue-100 text-blue-700',
        excerpt: 'Pemerintah desa kembali menyalurkan bantuan kepada warga yang membutuhkan sesuai data terpadu kesejahteraan sosial.'
    },
    {
        title: 'Gotong Royong Membersihkan Saluran Irigasi',
        slug: 'gotong-royong-irigasi',
        date: '05 Okt 2026',
        category: 'Kegiatan',
        categoryColor: 'bg-orange-100 text-orange-700',
        excerpt: 'Warga desa bahu-membahu membersihkan saluran irigasi untuk mengantisipasi musim hujan dan menjaga kelancaran pertanian.'
    },
    {
        title: 'Pelatihan Digital Marketing untuk UMKM Desa',
        slug: 'pelatihan-digital-marketing',
        date: '01 Okt 2026',
        category: 'Kegiatan',
        categoryColor: 'bg-orange-100 text-orange-700',
        excerpt: 'Sebanyak 50 pelaku UMKM desa mengikuti pelatihan pemasaran digital untuk meningkatkan penjualan produk lokal.'
    },
    {
        title: 'Pengumuman Jadwal Posyandu Bulan Oktober',
        slug: 'jadwal-posyandu-oktober',
        date: '28 Sep 2026',
        category: 'Pengumuman',
        categoryColor: 'bg-purple-100 text-purple-700',
        excerpt: 'Pemerintah desa mengumumkan jadwal pelaksanaan posyandu di setiap dusun untuk bulan Oktober 2026.'
    },
    {
        title: 'Peresmian Jalan Desa Hasil Dana Desa 2026',
        slug: 'peresmian-jalan-desa-2026',
        date: '25 Sep 2026',
        category: 'Pembangunan',
        categoryColor: 'bg-emerald-100 text-emerald-700',
        excerpt: 'Kepala desa meresmikan jalan beton sepanjang 2 kilometer yang menghubungkan dusun-dusun di wilayah selatan.'
    }
]
</script>
