<template>
    <div>
        <!-- Hero Section -->
        <section class="relative py-20 bg-linear-to-br from-emerald-50 via-white to-teal-50 overflow-hidden">
            <div
                class="absolute top-0 right-0 w-96 h-96 bg-emerald-100/50 rounded-full blur-3xl -translate-y-1/2 translate-x-1/2">
            </div>
            <div class="container mx-auto px-4 relative z-10">
                <div class="max-w-3xl">
                    <div
                        class="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-emerald-100 text-emerald-700 text-sm font-semibold mb-6">
                        <span class="w-2 h-2 rounded-full bg-emerald-500"></span>
                        Profil Desa
                    </div>
                    <h1 class="text-4xl md:text-5xl font-bold text-gray-900 mb-6 leading-tight">
                        Tentang Desa Kami
                    </h1>
                    <p class="text-lg text-gray-600 leading-relaxed">
                        Mengenal lebih dekat sejarah, visi misi, dan struktur pemerintahan desa kami yang berkomitmen
                        untuk melayani masyarakat.
                    </p>
                </div>
            </div>
        </section>

        <!-- Village Leader Welcome -->
        <section class="py-16 bg-white">
            <div class="container mx-auto px-4">
                <div class="grid grid-cols-1 lg:grid-cols-2 gap-12 items-center">
                    <div class="relative">
                        <div
                            class="aspect-[4/5] bg-linear-to-br from-emerald-100 to-teal-100 rounded-3xl overflow-hidden">
                            <div class="absolute inset-0 flex items-center justify-center text-emerald-300">
                                <svg xmlns="http://www.w3.org/2000/svg" width="120" height="120" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="1" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                                    <circle cx="12" cy="7" r="4"></circle>
                                </svg>
                            </div>
                        </div>
                        <div
                            class="absolute -bottom-6 -right-6 bg-white rounded-2xl shadow-xl p-4 border border-gray-100">
                            <div class="text-sm text-gray-500">Masa Jabatan</div>
                            <div class="text-xl font-bold text-emerald-600">2024 - 2030</div>
                        </div>
                    </div>
                    <div>
                        <h2 class="text-3xl font-bold text-gray-900 mb-6">Sambutan Kepala Desa</h2>
                        <div class="prose prose-lg text-gray-600" v-if="sambutan">
                            <p v-for="(paragraph, i) in sambutan.split('\n').filter((p: string) => p.trim())" :key="i">
                                {{ paragraph }}
                            </p>
                        </div>
                        <div class="prose prose-lg text-gray-600" v-else>
                            <p>
                                Assalamu'alaikum Warahmatullahi Wabarakatuh,
                            </p>
                            <p>
                                Puji syukur kami panjatkan kehadirat Allah SWT atas segala rahmat dan karunia-Nya.
                                Website resmi desa ini hadir sebagai wujud komitmen kami untuk memberikan pelayanan yang
                                transparan dan akuntabel kepada seluruh warga.
                            </p>
                            <p>
                                Melalui platform digital ini, kami berharap dapat mempermudah akses informasi,
                                meningkatkan partisipasi masyarakat, dan mewujudkan desa yang lebih maju, mandiri, dan
                                sejahtera.
                            </p>
                            <p class="font-semibold text-gray-900">
                                Wassalamu'alaikum Warahmatullahi Wabarakatuh
                            </p>
                        </div>
                        <div class="mt-8 pt-6 border-t border-gray-100">
                            <div class="font-bold text-xl text-gray-900">{{ kepalaDesa }}</div>
                            <div class="text-emerald-600 font-medium">Kepala Desa</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Population Statistics -->
        <section class="py-16 bg-gray-50">
            <div class="container mx-auto px-4">
                <div class="text-center mb-12">
                    <h2 class="text-3xl font-bold text-gray-900 mb-4">Statistik Kependudukan</h2>
                    <p class="text-gray-600">Data penduduk desa tahun {{ popYear }}</p>
                </div>
                <div class="grid grid-cols-2 md:grid-cols-4 gap-6">
                    <div class="bg-white rounded-2xl p-6 text-center shadow-sm border border-gray-100">
                        <div class="w-14 h-14 mx-auto mb-4 rounded-full bg-blue-100 flex items-center justify-center">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="text-blue-600">
                                <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                                <circle cx="9" cy="7" r="4"></circle>
                                <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                                <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                            </svg>
                        </div>
                        <div class="text-3xl font-bold text-gray-900 mb-1">{{ totalPenduduk.toLocaleString('id-ID') }}
                        </div>
                        <div class="text-gray-500 text-sm">Total Penduduk</div>
                    </div>
                    <div class="bg-white rounded-2xl p-6 text-center shadow-sm border border-gray-100">
                        <div
                            class="w-14 h-14 mx-auto mb-4 rounded-full bg-emerald-100 flex items-center justify-center">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="text-emerald-600">
                                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                                <circle cx="12" cy="7" r="4"></circle>
                            </svg>
                        </div>
                        <div class="text-3xl font-bold text-gray-900 mb-1">{{ lakilaki.toLocaleString('id-ID') }}</div>
                        <div class="text-gray-500 text-sm">Laki-laki</div>
                    </div>
                    <div class="bg-white rounded-2xl p-6 text-center shadow-sm border border-gray-100">
                        <div class="w-14 h-14 mx-auto mb-4 rounded-full bg-pink-100 flex items-center justify-center">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="text-pink-600">
                                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                                <circle cx="12" cy="7" r="4"></circle>
                            </svg>
                        </div>
                        <div class="text-3xl font-bold text-gray-900 mb-1">{{ perempuan.toLocaleString('id-ID') }}</div>
                        <div class="text-gray-500 text-sm">Perempuan</div>
                    </div>
                    <div class="bg-white rounded-2xl p-6 text-center shadow-sm border border-gray-100">
                        <div class="w-14 h-14 mx-auto mb-4 rounded-full bg-orange-100 flex items-center justify-center">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="text-orange-600">
                                <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
                                <polyline points="9 22 9 12 15 12 15 22"></polyline>
                            </svg>
                        </div>
                        <div class="text-3xl font-bold text-gray-900 mb-1">{{ kepalaKeluarga.toLocaleString('id-ID') }}
                        </div>
                        <div class="text-gray-500 text-sm">Kepala Keluarga</div>
                    </div>
                </div>

                <!-- Gender Ratio Bar -->
                <div v-if="lakilaki && perempuan" class="mt-8 max-w-2xl mx-auto">
                    <div class="bg-white rounded-2xl p-6 shadow-sm border border-gray-100">
                        <div class="text-center text-sm font-semibold text-gray-600 mb-4">Rasio Gender</div>
                        <div class="flex h-8 rounded-full overflow-hidden bg-gray-200">
                            <div class="bg-blue-500 transition-all duration-700 flex items-center justify-center text-white text-sm font-bold"
                                :style="{ width: genderMalePct + '%' }">
                                👨 {{ genderMalePct }}%
                            </div>
                            <div class="bg-pink-500 transition-all duration-700 flex items-center justify-center text-white text-sm font-bold"
                                :style="{ width: genderFemalePct + '%' }">
                                👩 {{ genderFemalePct }}%
                            </div>
                        </div>
                        <div class="flex justify-between mt-3 text-xs text-gray-500">
                            <span>Laki-laki: {{ lakilaki.toLocaleString('id-ID') }} jiwa</span>
                            <span>Perempuan: {{ perempuan.toLocaleString('id-ID') }} jiwa</span>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Vision & Mission -->
        <section class="py-16 bg-white">
            <div class="container mx-auto px-4">
                <div class="grid grid-cols-1 lg:grid-cols-2 gap-12">
                    <div class="bg-linear-to-br from-emerald-500 to-teal-600 rounded-3xl p-8 text-white">
                        <div class="w-14 h-14 rounded-2xl bg-white/20 flex items-center justify-center mb-6">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round">
                                <circle cx="12" cy="12" r="10"></circle>
                                <circle cx="12" cy="12" r="6"></circle>
                                <circle cx="12" cy="12" r="2"></circle>
                            </svg>
                        </div>
                        <h3 class="text-2xl font-bold mb-4">Visi</h3>
                        <p class="text-white/90 text-lg leading-relaxed">
                            "{{ visi }}"
                        </p>
                    </div>
                    <div class="bg-gray-50 rounded-3xl p-8">
                        <div
                            class="w-14 h-14 rounded-2xl bg-emerald-100 flex items-center justify-center mb-6 text-emerald-600">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round">
                                <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
                                <polyline points="22 4 12 14.01 9 11.01"></polyline>
                            </svg>
                        </div>
                        <h3 class="text-2xl font-bold text-gray-900 mb-4">Misi</h3>
                        <ul class="space-y-3 text-gray-600">
                            <li v-for="(item, index) in misi" :key="index" class="flex items-start gap-3">
                                <span
                                    class="w-6 h-6 rounded-full bg-emerald-100 text-emerald-600 flex items-center justify-center text-sm font-bold shrink-0 mt-0.5">{{
                                        index + 1 }}</span>
                                {{ item }}
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </section>

        <!-- Organizational Structure -->
        <section class="py-16 bg-gray-50">
            <div class="container mx-auto px-4">
                <div class="text-center mb-12">
                    <h2 class="text-3xl font-bold text-gray-900 mb-4">Struktur Organisasi</h2>
                    <p class="text-gray-600">Perangkat Pemerintahan Desa</p>
                </div>
                <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-5 gap-6">
                    <div v-for="(official, index) in officials" :key="index"
                        class="bg-white rounded-2xl p-6 text-center shadow-sm border border-gray-100 hover:shadow-lg hover:border-emerald-100 transition-all duration-300">
                        <div
                            class="w-20 h-20 mx-auto mb-4 rounded-full bg-linear-to-br from-emerald-100 to-teal-100 flex items-center justify-center">
                            <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="text-emerald-500">
                                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                                <circle cx="12" cy="7" r="4"></circle>
                            </svg>
                        </div>
                        <div class="font-bold text-gray-900 mb-1">{{ official.nama }}</div>
                        <div class="text-emerald-600 text-sm font-medium">{{ official.jabatan }}</div>
                    </div>
                </div>
            </div>
        </section>
    </div>
</template>

<script setup lang="ts">
useSeoMeta({
    title: 'Tentang Desa - Desa Digital',
    description: 'Profil lengkap desa, visi misi, struktur organisasi, dan statistik kependudukan desa kami.'
})

// Use cached composables for database data
const { data: cachedInfo, fetch: fetchInfo } = useCachedVillageInfo()
const { data: cachedOfficials, fetch: fetchOfficials } = useCachedOfficials()
const { getPopulationStats } = useVillage()

// Fetch data on mount (will use cache if available)
const villageInfo = ref<Record<string, string>>({})
const officials = ref<Array<{ nama: string; jabatan: string; foto_url?: string }>>([])
const loading = ref(true)

// Population stats from dedicated table
const popYear = ref(new Date().getFullYear())
const totalPenduduk = ref(0)
const lakilaki = ref(0)
const perempuan = ref(0)
const kepalaKeluarga = ref(0)

const genderMalePct = computed(() => {
    const total = lakilaki.value + perempuan.value
    if (!total) return 50
    return Math.round((lakilaki.value / total) * 100)
})
const genderFemalePct = computed(() => 100 - genderMalePct.value)

onMounted(async () => {
    const [info, officialsData, popStats] = await Promise.all([
        fetchInfo(),
        fetchOfficials(),
        getPopulationStats()
    ])

    villageInfo.value = info || {}
    officials.value = (officialsData || []).map((o: any) => ({
        nama: o.nama,
        jabatan: o.jabatan,
        foto_url: o.foto_url
    }))

    // Populate from desaweb_statistik_penduduk
    if (popStats) {
        popYear.value = (popStats as any).tahun || new Date().getFullYear()
        totalPenduduk.value = (popStats as any).total_penduduk || 0
        lakilaki.value = (popStats as any).laki_laki || 0
        perempuan.value = (popStats as any).perempuan || 0
        kepalaKeluarga.value = (popStats as any).kepala_keluarga || 0
    }

    loading.value = false
})

// Computed properties for template
const visi = computed(() => villageInfo.value.visi || 'Terwujudnya Desa yang Maju, Mandiri, Sejahtera, dan Berbudaya melalui Pembangunan yang Berkelanjutan')
const misi = computed(() => {
    const misiText = villageInfo.value.misi || ''
    if (!misiText) return [
        'Meningkatkan kualitas pelayanan publik yang transparan dan akuntabel',
        'Mengembangkan potensi ekonomi lokal berbasis pertanian dan pariwisata',
        'Membangun infrastruktur desa yang berkualitas dan merata',
        'Melestarikan budaya dan kearifan lokal'
    ]
    // Parse misi if it's numbered (1. xxx 2. xxx format)
    return misiText.split(/\d+\.\s*/).filter(Boolean).map((m: string) => m.trim())
})

const sambutan = computed(() => villageInfo.value.sambutan || '')
const kepalaDesa = computed(() => villageInfo.value.kepala_desa || 'Kepala Desa')
</script>
