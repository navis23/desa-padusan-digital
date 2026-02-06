<template>
    <div>
        <!-- Hero Section -->
        <section class="relative py-20 bg-gradient-to-br from-blue-50 via-white to-emerald-50 overflow-hidden">
            <div
                class="absolute top-0 left-0 w-96 h-96 bg-blue-100/50 rounded-full blur-3xl -translate-y-1/2 -translate-x-1/2">
            </div>
            <div class="container mx-auto px-4 relative z-10">
                <div class="max-w-3xl">
                    <div
                        class="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-blue-100 text-blue-700 text-sm font-semibold mb-6">
                        <span class="w-2 h-2 rounded-full bg-blue-500"></span>
                        Transparansi Keuangan Desa
                    </div>
                    <h1 class="text-4xl md:text-5xl font-bold text-gray-900 mb-6 leading-tight">
                        APBDes
                    </h1>
                    <p class="text-lg text-gray-600 leading-relaxed">
                        Anggaran Pendapatan dan Belanja Desa - Wujud komitmen transparansi dan akuntabilitas pengelolaan
                        keuangan desa sesuai Permendagri No. 20 Tahun 2018.
                    </p>
                </div>
            </div>
        </section>

        <!-- Year Selector -->
        <section class="py-6 bg-white border-b border-gray-100 sticky top-16 z-40">
            <div class="container mx-auto px-4">
                <div class="flex flex-wrap items-center gap-4">
                    <span class="text-gray-600 font-medium">Tahun Anggaran:</span>
                    <div class="flex gap-2">
                        <button v-for="year in years" :key="year" @click="selectedYear = year" :class="[
                            'px-4 py-2 rounded-full text-sm font-medium transition-all',
                            selectedYear === year
                                ? 'bg-emerald-600 text-white shadow-lg shadow-emerald-500/20'
                                : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
                        ]">
                            {{ year }}
                        </button>
                    </div>
                </div>
            </div>
        </section>

        <!-- Budget Summary Cards -->
        <section class="py-16 bg-white">
            <div class="container mx-auto px-4">
                <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-12">
                    <div class="bg-gradient-to-br from-emerald-500 to-teal-600 rounded-3xl p-8 text-white">
                        <div class="flex items-center gap-3 mb-4">
                            <div class="w-12 h-12 rounded-xl bg-white/20 flex items-center justify-center">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <polyline points="23 6 13.5 15.5 8.5 10.5 1 18"></polyline>
                                    <polyline points="17 6 23 6 23 12"></polyline>
                                </svg>
                            </div>
                            <span class="text-white/80 font-medium">Total Pendapatan</span>
                        </div>
                        <div class="text-3xl md:text-4xl font-bold">Rp 1,85 M</div>
                        <div class="text-white/70 text-sm mt-2">Tahun {{ selectedYear }}</div>
                    </div>
                    <div class="bg-gradient-to-br from-blue-500 to-indigo-600 rounded-3xl p-8 text-white">
                        <div class="flex items-center gap-3 mb-4">
                            <div class="w-12 h-12 rounded-xl bg-white/20 flex items-center justify-center">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <rect x="1" y="4" width="22" height="16" rx="2" ry="2"></rect>
                                    <line x1="1" y1="10" x2="23" y2="10"></line>
                                </svg>
                            </div>
                            <span class="text-white/80 font-medium">Total Belanja</span>
                        </div>
                        <div class="text-3xl md:text-4xl font-bold">Rp 1,72 M</div>
                        <div class="text-white/70 text-sm mt-2">Realisasi 93%</div>
                    </div>
                    <div class="bg-gradient-to-br from-orange-500 to-red-500 rounded-3xl p-8 text-white">
                        <div class="flex items-center gap-3 mb-4">
                            <div class="w-12 h-12 rounded-xl bg-white/20 flex items-center justify-center">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <path d="M21.21 15.89A10 10 0 1 1 8 2.83"></path>
                                    <path d="M22 12A10 10 0 0 0 12 2v10z"></path>
                                </svg>
                            </div>
                            <span class="text-white/80 font-medium">Surplus/Defisit</span>
                        </div>
                        <div class="text-3xl md:text-4xl font-bold">Rp 130 Jt</div>
                        <div class="text-white/70 text-sm mt-2">Surplus Anggaran</div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Pendapatan Section -->
        <section class="py-12 bg-gray-50">
            <div class="container mx-auto px-4">
                <div class="mb-8">
                    <h2 class="text-2xl font-bold text-gray-900 mb-2">Pendapatan Desa</h2>
                    <p class="text-gray-500">Sumber-sumber pendapatan desa sesuai Permendagri No. 20/2018</p>
                </div>

                <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
                    <!-- PADes -->
                    <div class="bg-white rounded-2xl p-6 border border-gray-100">
                        <div class="flex items-center gap-3 mb-4">
                            <div
                                class="w-10 h-10 rounded-xl bg-emerald-100 flex items-center justify-center text-emerald-600">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
                                    <polyline points="9 22 9 12 15 12 15 22"></polyline>
                                </svg>
                            </div>
                            <div>
                                <h3 class="font-bold text-gray-900">Pendapatan Asli Desa</h3>
                                <div class="text-sm text-gray-500">PADes</div>
                            </div>
                        </div>
                        <div class="text-2xl font-bold text-emerald-600 mb-4">Rp 150.000.000</div>
                        <div class="space-y-3">
                            <div v-for="item in padesItems" :key="item.name" class="flex justify-between text-sm">
                                <span class="text-gray-600">{{ item.name }}</span>
                                <span class="font-medium text-gray-900">{{ item.amount }}</span>
                            </div>
                        </div>
                    </div>

                    <!-- Transfer -->
                    <div class="bg-white rounded-2xl p-6 border border-gray-100">
                        <div class="flex items-center gap-3 mb-4">
                            <div
                                class="w-10 h-10 rounded-xl bg-blue-100 flex items-center justify-center text-blue-600">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <polyline points="17 1 21 5 17 9"></polyline>
                                    <path d="M3 11V9a4 4 0 0 1 4-4h14"></path>
                                    <polyline points="7 23 3 19 7 15"></polyline>
                                    <path d="M21 13v2a4 4 0 0 1-4 4H3"></path>
                                </svg>
                            </div>
                            <div>
                                <h3 class="font-bold text-gray-900">Dana Transfer</h3>
                                <div class="text-sm text-gray-500">APBN & APBD</div>
                            </div>
                        </div>
                        <div class="text-2xl font-bold text-blue-600 mb-4">Rp 1.650.000.000</div>
                        <div class="space-y-3">
                            <div v-for="item in transferItems" :key="item.name" class="flex justify-between text-sm">
                                <span class="text-gray-600">{{ item.name }}</span>
                                <span class="font-medium text-gray-900">{{ item.amount }}</span>
                            </div>
                        </div>
                    </div>

                    <!-- Lain-lain -->
                    <div class="bg-white rounded-2xl p-6 border border-gray-100">
                        <div class="flex items-center gap-3 mb-4">
                            <div
                                class="w-10 h-10 rounded-xl bg-purple-100 flex items-center justify-center text-purple-600">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <circle cx="12" cy="12" r="10"></circle>
                                    <line x1="12" y1="8" x2="12" y2="12"></line>
                                    <line x1="12" y1="16" x2="12.01" y2="16"></line>
                                </svg>
                            </div>
                            <div>
                                <h3 class="font-bold text-gray-900">Lain-lain Pendapatan</h3>
                                <div class="text-sm text-gray-500">Hibah & Sumbangan</div>
                            </div>
                        </div>
                        <div class="text-2xl font-bold text-purple-600 mb-4">Rp 50.000.000</div>
                        <div class="space-y-3">
                            <div v-for="item in lainItems" :key="item.name" class="flex justify-between text-sm">
                                <span class="text-gray-600">{{ item.name }}</span>
                                <span class="font-medium text-gray-900">{{ item.amount }}</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Belanja Section -->
        <section class="py-12 bg-white">
            <div class="container mx-auto px-4">
                <div class="mb-8">
                    <h2 class="text-2xl font-bold text-gray-900 mb-2">Belanja Desa</h2>
                    <p class="text-gray-500">Penggunaan anggaran berdasarkan 5 bidang utama</p>
                </div>

                <div class="bg-gray-50 rounded-3xl p-8">
                    <div class="space-y-6">
                        <div v-for="(item, index) in belanjaBidang" :key="index">
                            <div class="flex flex-col sm:flex-row sm:justify-between sm:items-center gap-2 mb-2">
                                <div class="flex items-center gap-3">
                                    <div :class="['w-4 h-4 rounded-full', item.color]"></div>
                                    <span class="font-medium text-gray-700">{{ item.name }}</span>
                                </div>
                                <div class="text-right">
                                    <span class="font-bold text-gray-900">{{ item.amount }}</span>
                                    <span class="text-gray-500 text-sm ml-2">({{ item.percentage }}%)</span>
                                </div>
                            </div>
                            <div class="w-full h-4 bg-gray-200 rounded-full overflow-hidden">
                                <div :class="['h-full rounded-full transition-all duration-500', item.bgColor]"
                                    :style="{ width: item.percentage + '%' }"></div>
                            </div>
                            <div class="flex justify-between text-xs text-gray-400 mt-1">
                                <span>Realisasi: {{ item.realisasi }}%</span>
                                <span>Sisa: {{ item.sisa }}</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Pembiayaan Section -->
        <section class="py-12 bg-gray-50">
            <div class="container mx-auto px-4">
                <div class="mb-8">
                    <h2 class="text-2xl font-bold text-gray-900 mb-2">Pembiayaan Desa</h2>
                    <p class="text-gray-500">Penerimaan dan pengeluaran pembiayaan</p>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <!-- Penerimaan Pembiayaan -->
                    <div class="bg-white rounded-2xl p-6 border border-gray-100">
                        <div class="flex items-center gap-3 mb-4">
                            <div
                                class="w-10 h-10 rounded-xl bg-green-100 flex items-center justify-center text-green-600">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <polyline points="23 6 13.5 15.5 8.5 10.5 1 18"></polyline>
                                    <polyline points="17 6 23 6 23 12"></polyline>
                                </svg>
                            </div>
                            <h3 class="font-bold text-gray-900">Penerimaan Pembiayaan</h3>
                        </div>
                        <div class="text-2xl font-bold text-green-600 mb-4">Rp 75.000.000</div>
                        <div class="space-y-3">
                            <div class="flex justify-between text-sm">
                                <span class="text-gray-600">SiLPA Tahun Sebelumnya</span>
                                <span class="font-medium text-gray-900">Rp 50.000.000</span>
                            </div>
                            <div class="flex justify-between text-sm">
                                <span class="text-gray-600">Pencairan Dana Cadangan</span>
                                <span class="font-medium text-gray-900">Rp 25.000.000</span>
                            </div>
                        </div>
                    </div>

                    <!-- Pengeluaran Pembiayaan -->
                    <div class="bg-white rounded-2xl p-6 border border-gray-100">
                        <div class="flex items-center gap-3 mb-4">
                            <div class="w-10 h-10 rounded-xl bg-red-100 flex items-center justify-center text-red-600">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <polyline points="23 18 13.5 8.5 8.5 13.5 1 6"></polyline>
                                    <polyline points="17 18 23 18 23 12"></polyline>
                                </svg>
                            </div>
                            <h3 class="font-bold text-gray-900">Pengeluaran Pembiayaan</h3>
                        </div>
                        <div class="text-2xl font-bold text-red-600 mb-4">Rp 50.000.000</div>
                        <div class="space-y-3">
                            <div class="flex justify-between text-sm">
                                <span class="text-gray-600">Penyertaan Modal BUMDes</span>
                                <span class="font-medium text-gray-900">Rp 30.000.000</span>
                            </div>
                            <div class="flex justify-between text-sm">
                                <span class="text-gray-600">Pembentukan Dana Cadangan</span>
                                <span class="font-medium text-gray-900">Rp 20.000.000</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Download & Transparency -->
        <section class="py-16 bg-emerald-50">
            <div class="container mx-auto px-4">
                <div class="max-w-3xl mx-auto text-center">
                    <div class="w-16 h-16 mx-auto mb-6 rounded-2xl bg-emerald-100 flex items-center justify-center">
                        <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
                            class="text-emerald-600">
                            <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path>
                            <polyline points="9 12 12 15 22 5"></polyline>
                        </svg>
                    </div>
                    <h2 class="text-3xl font-bold text-gray-900 mb-4">Komitmen Transparansi</h2>
                    <p class="text-gray-600 text-lg leading-relaxed mb-8">
                        Sesuai dengan Undang-Undang No. 6 Tahun 2014 tentang Desa dan Permendagri No. 20 Tahun 2018,
                        kami berkomitmen untuk menyajikan informasi keuangan desa secara terbuka, akurat, dan dapat
                        dipertanggungjawabkan.
                    </p>
                    <div class="flex flex-wrap justify-center gap-4">
                        <a href="#"
                            class="inline-flex items-center gap-2 px-6 py-3 bg-emerald-600 text-white rounded-full font-medium hover:bg-emerald-700 transition-colors shadow-lg shadow-emerald-500/20">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round">
                                <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
                                <polyline points="7 10 12 15 17 10"></polyline>
                                <line x1="12" y1="15" x2="12" y2="3"></line>
                            </svg>
                            Unduh Laporan APBDes {{ selectedYear }}
                        </a>
                        <a href="#"
                            class="inline-flex items-center gap-2 px-6 py-3 bg-white text-gray-700 rounded-full font-medium hover:bg-gray-50 transition-colors border border-gray-200">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                                <polyline points="14 2 14 8 20 8"></polyline>
                                <line x1="16" y1="13" x2="8" y2="13"></line>
                                <line x1="16" y1="17" x2="8" y2="17"></line>
                            </svg>
                            Dokumen Pendukung
                        </a>
                    </div>
                </div>
            </div>
        </section>
    </div>
</template>

<script setup lang="ts">
useSeoMeta({
    title: 'APBDes - Anggaran Pendapatan dan Belanja Desa',
    description: 'Informasi transparansi pengelolaan APBDes. Lihat rincian pendapatan, belanja, pembiayaan, dan realisasi anggaran desa sesuai Permendagri No. 20/2018.'
})

const years = [2026, 2025, 2024, 2023]
const selectedYear = ref(2026)

const padesItems = [
    { name: 'Hasil Usaha (BUMDes)', amount: 'Rp 80.000.000' },
    { name: 'Hasil Aset Desa', amount: 'Rp 45.000.000' },
    { name: 'Swadaya & Gotong Royong', amount: 'Rp 15.000.000' },
    { name: 'Lain-lain PADes', amount: 'Rp 10.000.000' },
]

const transferItems = [
    { name: 'Dana Desa (DD)', amount: 'Rp 1.200.000.000' },
    { name: 'Alokasi Dana Desa (ADD)', amount: 'Rp 250.000.000' },
    { name: 'Bagi Hasil Pajak & Retribusi', amount: 'Rp 100.000.000' },
    { name: 'Bantuan Keuangan Provinsi', amount: 'Rp 50.000.000' },
    { name: 'Bantuan Keuangan Kab/Kota', amount: 'Rp 50.000.000' },
]

const lainItems = [
    { name: 'Hibah Pihak Ketiga', amount: 'Rp 30.000.000' },
    { name: 'Sumbangan Tidak Mengikat', amount: 'Rp 15.000.000' },
    { name: 'Lain-lain Pendapatan Sah', amount: 'Rp 5.000.000' },
]

const belanjaBidang = [
    {
        name: 'Penyelenggaraan Pemerintahan Desa',
        amount: 'Rp 255.000.000',
        percentage: 15,
        color: 'bg-purple-500',
        bgColor: 'bg-purple-500',
        realisasi: 92,
        sisa: 'Rp 20.400.000'
    },
    {
        name: 'Pelaksanaan Pembangunan Desa',
        amount: 'Rp 680.000.000',
        percentage: 40,
        color: 'bg-emerald-500',
        bgColor: 'bg-emerald-500',
        realisasi: 95,
        sisa: 'Rp 34.000.000'
    },
    {
        name: 'Pembinaan Kemasyarakatan',
        amount: 'Rp 255.000.000',
        percentage: 15,
        color: 'bg-blue-500',
        bgColor: 'bg-blue-500',
        realisasi: 88,
        sisa: 'Rp 30.600.000'
    },
    {
        name: 'Pemberdayaan Masyarakat',
        amount: 'Rp 340.000.000',
        percentage: 20,
        color: 'bg-orange-500',
        bgColor: 'bg-orange-500',
        realisasi: 90,
        sisa: 'Rp 34.000.000'
    },
    {
        name: 'Penanggulangan Bencana/Darurat',
        amount: 'Rp 170.000.000',
        percentage: 10,
        color: 'bg-red-500',
        bgColor: 'bg-red-500',
        realisasi: 75,
        sisa: 'Rp 42.500.000'
    },
]
</script>
