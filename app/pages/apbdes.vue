<template>
    <div>
        <!-- Hero Section -->
        <section class="relative py-20 bg-linear-to-br from-blue-50 via-white to-emerald-50 overflow-hidden">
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
                        Anggaran Pendapatan dan Belanja Desa — Wujud komitmen transparansi dan akuntabilitas pengelolaan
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
                        <button v-for="year in availableYears" :key="year" @click="changeYear(year)" :class="[
                            'px-4 py-2 rounded-full text-sm font-medium transition-all',
                            selectedYear === year
                                ? 'bg-emerald-600 text-white shadow-lg shadow-emerald-500/20'
                                : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
                        ]">
                            {{ year }}
                        </button>
                    </div>
                    <!-- Perdes Badge -->
                    <div v-if="apbdesData?.perdes_nomor"
                        class="ml-auto hidden md:flex items-center gap-2 px-3 py-1.5 bg-amber-50 border border-amber-200 rounded-xl text-sm">
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" class="text-amber-600">
                            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                            <polyline points="14 2 14 8 20 8"></polyline>
                        </svg>
                        <span class="text-amber-800 font-medium">{{ apbdesData.perdes_nomor }}</span>
                    </div>
                </div>
            </div>
        </section>

        <!-- Loading State -->
        <div v-if="loadingData" class="py-20 flex items-center justify-center">
            <div class="text-center">
                <div
                    class="w-12 h-12 border-4 border-emerald-200 border-t-emerald-600 rounded-full animate-spin mx-auto mb-4">
                </div>
                <p class="text-gray-500">Memuat data APBDes...</p>
            </div>
        </div>

        <template v-else>
            <!-- Budget Summary Cards -->
            <section class="py-16 bg-white">
                <div class="container mx-auto px-4">
                    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-12">
                        <!-- Pendapatan Card -->
                        <div class="bg-linear-to-br from-emerald-500 to-teal-600 rounded-3xl p-6 text-white">
                            <div class="flex items-center gap-3 mb-3">
                                <div class="w-10 h-10 rounded-xl bg-white/20 flex items-center justify-center">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2">
                                        <polyline points="23 6 13.5 15.5 8.5 10.5 1 18"></polyline>
                                        <polyline points="17 6 23 6 23 12"></polyline>
                                    </svg>
                                </div>
                                <span class="text-white/80 font-medium text-sm">Total Pendapatan</span>
                            </div>
                            <div class="text-2xl md:text-3xl font-bold">{{ formatCurrency(totalPendapatan) }}</div>
                            <div class="text-white/60 text-xs mt-2">Anggaran {{ selectedYear }}</div>
                        </div>

                        <!-- Belanja Card -->
                        <div class="bg-linear-to-br from-blue-500 to-indigo-600 rounded-3xl p-6 text-white">
                            <div class="flex items-center gap-3 mb-3">
                                <div class="w-10 h-10 rounded-xl bg-white/20 flex items-center justify-center">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2">
                                        <rect x="1" y="4" width="22" height="16" rx="2" ry="2"></rect>
                                        <line x1="1" y1="10" x2="23" y2="10"></line>
                                    </svg>
                                </div>
                                <span class="text-white/80 font-medium text-sm">Total Belanja</span>
                            </div>
                            <div class="text-2xl md:text-3xl font-bold">{{ formatCurrency(totalBelanja) }}</div>
                            <!-- Realisasi mini bar -->
                            <div class="mt-3">
                                <div class="flex justify-between text-xs text-white/70 mb-1">
                                    <span>Realisasi</span>
                                    <span>{{ overallRealisasiPersen }}%</span>
                                </div>
                                <div class="w-full h-2 bg-white/20 rounded-full overflow-hidden">
                                    <div class="h-full bg-white/80 rounded-full transition-all duration-700"
                                        :style="{ width: Math.min(overallRealisasiPersen, 100) + '%' }"></div>
                                </div>
                            </div>
                        </div>

                        <!-- Pembiayaan Netto Card -->
                        <div class="bg-linear-to-br from-violet-500 to-purple-600 rounded-3xl p-6 text-white">
                            <div class="flex items-center gap-3 mb-3">
                                <div class="w-10 h-10 rounded-xl bg-white/20 flex items-center justify-center">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2">
                                        <path d="M21.21 15.89A10 10 0 1 1 8 2.83"></path>
                                        <path d="M22 12A10 10 0 0 0 12 2v10z"></path>
                                    </svg>
                                </div>
                                <span class="text-white/80 font-medium text-sm">Pembiayaan Netto</span>
                            </div>
                            <div class="text-2xl md:text-3xl font-bold">{{ formatCurrency(netPembiayaan) }}</div>
                            <div class="text-white/60 text-xs mt-2">Penerimaan − Pengeluaran</div>
                        </div>

                        <!-- Surplus/Defisit Card -->
                        <div :class="[
                            'rounded-3xl p-6 text-white',
                            surplus >= 0
                                ? 'bg-linear-to-br from-amber-500 to-orange-500'
                                : 'bg-linear-to-br from-red-500 to-rose-600'
                        ]">
                            <div class="flex items-center gap-3 mb-3">
                                <div class="w-10 h-10 rounded-xl bg-white/20 flex items-center justify-center">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2">
                                        <line x1="12" y1="1" x2="12" y2="23"></line>
                                        <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path>
                                    </svg>
                                </div>
                                <span class="text-white/80 font-medium text-sm">{{
                                    surplus >= 0 ? 'Surplus' : 'Defisit' }}</span>
                            </div>
                            <div class="text-2xl md:text-3xl font-bold">{{ formatCurrency(Math.abs(surplus)) }}</div>
                            <div class="text-white/60 text-xs mt-2">Pendapatan − Belanja</div>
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
                        <div class="bg-white rounded-2xl p-6 border border-gray-100 hover:shadow-md transition-shadow">
                            <div class="flex items-center gap-3 mb-4">
                                <div
                                    class="w-10 h-10 rounded-xl bg-emerald-100 flex items-center justify-center text-emerald-600">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2">
                                        <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
                                        <polyline points="9 22 9 12 15 12 15 22"></polyline>
                                    </svg>
                                </div>
                                <div>
                                    <h3 class="font-bold text-gray-900">Pendapatan Asli Desa</h3>
                                    <div class="text-sm text-gray-500">PADes</div>
                                </div>
                            </div>
                            <div class="text-2xl font-bold text-emerald-600 mb-1">{{ formatCurrency(totalPades) }}</div>
                            <div class="text-xs text-gray-400 mb-4">{{ pendapatanPctLabel(totalPades) }} dari total
                                pendapatan</div>
                            <div class="space-y-3">
                                <div v-for="item in padesItems" :key="item.id || item.jenis"
                                    class="flex justify-between text-sm">
                                    <span class="text-gray-600">{{ item.jenis }}</span>
                                    <span class="font-medium text-gray-900">{{ formatCurrency(item.anggaran) }}</span>
                                </div>
                                <div v-if="!padesItems.length" class="text-sm text-gray-400 italic">Belum ada data</div>
                            </div>
                        </div>

                        <!-- Transfer -->
                        <div class="bg-white rounded-2xl p-6 border border-gray-100 hover:shadow-md transition-shadow">
                            <div class="flex items-center gap-3 mb-4">
                                <div
                                    class="w-10 h-10 rounded-xl bg-blue-100 flex items-center justify-center text-blue-600">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2">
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
                            <div class="text-2xl font-bold text-blue-600 mb-1">{{ formatCurrency(totalTransfer) }}</div>
                            <div class="text-xs text-gray-400 mb-4">{{ pendapatanPctLabel(totalTransfer) }} dari total
                                pendapatan</div>
                            <div class="space-y-3">
                                <div v-for="item in transferItems" :key="item.id || item.jenis"
                                    class="flex justify-between text-sm">
                                    <span class="text-gray-600">{{ item.jenis }}</span>
                                    <span class="font-medium text-gray-900">{{ formatCurrency(item.anggaran) }}</span>
                                </div>
                                <div v-if="!transferItems.length" class="text-sm text-gray-400 italic">Belum ada data
                                </div>
                            </div>
                        </div>

                        <!-- Lain-lain -->
                        <div class="bg-white rounded-2xl p-6 border border-gray-100 hover:shadow-md transition-shadow">
                            <div class="flex items-center gap-3 mb-4">
                                <div
                                    class="w-10 h-10 rounded-xl bg-purple-100 flex items-center justify-center text-purple-600">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2">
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
                            <div class="text-2xl font-bold text-purple-600 mb-1">{{ formatCurrency(totalLainLain) }}
                            </div>
                            <div class="text-xs text-gray-400 mb-4">{{ pendapatanPctLabel(totalLainLain) }} dari total
                                pendapatan</div>
                            <div class="space-y-3">
                                <div v-for="item in lainItems" :key="item.id || item.jenis"
                                    class="flex justify-between text-sm">
                                    <span class="text-gray-600">{{ item.jenis }}</span>
                                    <span class="font-medium text-gray-900">{{ formatCurrency(item.anggaran) }}</span>
                                </div>
                                <div v-if="!lainItems.length" class="text-sm text-gray-400 italic">Belum ada data</div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Belanja Section - FIXED: bar = realisasi progress, not budget proportion -->
            <section class="py-12 bg-white">
                <div class="container mx-auto px-4">
                    <div class="flex flex-col sm:flex-row sm:items-end sm:justify-between mb-8 gap-4">
                        <div>
                            <h2 class="text-2xl font-bold text-gray-900 mb-2">Belanja Desa</h2>
                            <p class="text-gray-500">Penggunaan anggaran berdasarkan bidang</p>
                        </div>
                        <div class="text-right">
                            <div class="text-sm text-gray-500">Total Belanja</div>
                            <div class="text-xl font-bold text-gray-900">{{ formatCurrency(totalBelanja) }}</div>
                        </div>
                    </div>

                    <div class="space-y-5">
                        <div v-for="(item, index) in belanjaBidang" :key="index"
                            class="bg-gray-50 rounded-2xl p-5 hover:bg-gray-100/80 transition-colors">
                            <!-- Header: name + amounts -->
                            <div class="flex flex-col sm:flex-row sm:justify-between sm:items-start gap-2 mb-3">
                                <div class="flex items-center gap-3">
                                    <div :class="['w-3 h-3 rounded-full shrink-0', item.color]"></div>
                                    <div>
                                        <span class="font-semibold text-gray-800">{{ item.program }}</span>
                                        <span class="ml-2 text-xs text-gray-400 font-medium">{{ item.budgetPct }}%
                                            anggaran</span>
                                    </div>
                                </div>
                                <div class="text-right sm:text-right">
                                    <div class="font-bold text-gray-900">{{ formatCurrency(item.anggaran) }}</div>
                                </div>
                            </div>

                            <!-- Realisasi progress bar -->
                            <div class="mb-2">
                                <div class="flex justify-between text-xs mb-1.5">
                                    <span class="text-gray-500">Realisasi: {{ formatCurrency(item.realisasi || 0) }}
                                    </span>
                                    <span :class="[
                                        'font-bold',
                                        item.realisasi_persen >= 90 ? 'text-emerald-600' :
                                            item.realisasi_persen >= 50 ? 'text-amber-600' :
                                                item.realisasi_persen > 0 ? 'text-orange-500' : 'text-gray-400'
                                    ]">
                                        {{ item.realisasi_persen }}%
                                    </span>
                                </div>
                                <div class="w-full h-3 bg-gray-200 rounded-full overflow-hidden">
                                    <div :class="[
                                        'h-full rounded-full transition-all duration-700',
                                        item.realisasi_persen >= 90 ? 'bg-emerald-500' :
                                            item.realisasi_persen >= 50 ? 'bg-amber-500' :
                                                item.realisasi_persen > 0 ? 'bg-orange-400' : 'bg-gray-300'
                                    ]" :style="{ width: Math.min(item.realisasi_persen, 100) + '%' }">
                                    </div>
                                </div>
                            </div>

                            <!-- Bottom stats -->
                            <div class="flex justify-between text-xs text-gray-400">
                                <span>Sisa: {{ formatCurrency(Math.max(0, (item.anggaran || 0) - (item.realisasi || 0)))
                                    }}</span>
                                <span v-if="item.bidang" class="text-gray-400">{{ item.bidang }}</span>
                            </div>
                        </div>
                        <div v-if="!belanjaBidang.length" class="text-center text-gray-400 py-8 bg-gray-50 rounded-2xl">
                            Belum ada data belanja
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
                                        fill="none" stroke="currentColor" stroke-width="2">
                                        <polyline points="23 6 13.5 15.5 8.5 10.5 1 18"></polyline>
                                        <polyline points="17 6 23 6 23 12"></polyline>
                                    </svg>
                                </div>
                                <h3 class="font-bold text-gray-900">Penerimaan Pembiayaan</h3>
                            </div>
                            <div class="text-2xl font-bold text-green-600 mb-4">{{
                                formatCurrency(totalPenerimaanPembiayaan) }}</div>
                            <div class="space-y-3">
                                <div v-for="item in penerimaanItems" :key="item.id || item.uraian"
                                    class="flex justify-between text-sm">
                                    <span class="text-gray-600">{{ item.uraian }}</span>
                                    <span class="font-medium text-gray-900">{{ formatCurrency(item.anggaran) }}</span>
                                </div>
                                <div v-if="!penerimaanItems.length" class="text-sm text-gray-400 italic">Belum ada data
                                </div>
                            </div>
                        </div>

                        <!-- Pengeluaran Pembiayaan -->
                        <div class="bg-white rounded-2xl p-6 border border-gray-100">
                            <div class="flex items-center gap-3 mb-4">
                                <div
                                    class="w-10 h-10 rounded-xl bg-red-100 flex items-center justify-center text-red-600">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2">
                                        <polyline points="23 18 13.5 8.5 8.5 13.5 1 6"></polyline>
                                        <polyline points="17 18 23 18 23 12"></polyline>
                                    </svg>
                                </div>
                                <h3 class="font-bold text-gray-900">Pengeluaran Pembiayaan</h3>
                            </div>
                            <div class="text-2xl font-bold text-red-600 mb-4">{{
                                formatCurrency(totalPengeluaranPembiayaan) }}</div>
                            <div class="space-y-3">
                                <div v-for="item in pengeluaranItems" :key="item.id || item.uraian"
                                    class="flex justify-between text-sm">
                                    <span class="text-gray-600">{{ item.uraian }}</span>
                                    <span class="font-medium text-gray-900">{{ formatCurrency(item.anggaran) }}</span>
                                </div>
                                <div v-if="!pengeluaranItems.length" class="text-sm text-gray-400 italic">Belum ada data
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Net Pembiayaan -->
                    <div
                        class="mt-6 bg-white rounded-2xl p-5 border border-gray-100 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
                        <div class="flex items-center gap-3">
                            <div class="w-10 h-10 rounded-xl bg-violet-100 flex items-center justify-center">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" class="text-violet-600">
                                    <polyline points="22 12 18 12 15 21 9 3 6 12 2 12"></polyline>
                                </svg>
                            </div>
                            <div>
                                <div class="font-bold text-gray-900">Pembiayaan Netto</div>
                                <div class="text-xs text-gray-500">Penerimaan − Pengeluaran</div>
                            </div>
                        </div>
                        <div :class="['text-2xl font-bold', netPembiayaan >= 0 ? 'text-green-600' : 'text-red-600']">
                            {{ formatCurrency(netPembiayaan) }}
                        </div>
                    </div>
                </div>
            </section>

            <!-- Realisasi Summary Section -->
            <section class="py-12 bg-white">
                <div class="container mx-auto px-4">
                    <div class="mb-8 text-center">
                        <h2 class="text-2xl font-bold text-gray-900 mb-2">Ringkasan Realisasi Anggaran</h2>
                        <p class="text-gray-500">Capaian realisasi anggaran tahun {{ selectedYear }}</p>
                    </div>

                    <div class="max-w-4xl mx-auto">
                        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                            <!-- Overall Realisasi -->
                            <div class="bg-gray-50 rounded-2xl p-6 text-center">
                                <div class="relative w-24 h-24 mx-auto mb-4">
                                    <svg class="w-24 h-24 -rotate-90" viewBox="0 0 100 100">
                                        <circle cx="50" cy="50" r="42" fill="none" stroke="#e5e7eb" stroke-width="8" />
                                        <circle cx="50" cy="50" r="42" fill="none"
                                            :stroke="overallRealisasiPersen >= 90 ? '#10b981' : overallRealisasiPersen >= 50 ? '#f59e0b' : '#ef4444'"
                                            stroke-width="8" stroke-linecap="round" :stroke-dasharray="2 * Math.PI * 42"
                                            :stroke-dashoffset="2 * Math.PI * 42 * (1 - Math.min(overallRealisasiPersen, 100) / 100)"
                                            class="transition-all duration-1000" />
                                    </svg>
                                    <div class="absolute inset-0 flex items-center justify-center">
                                        <span class="text-lg font-bold text-gray-900">{{ overallRealisasiPersen
                                        }}%</span>
                                    </div>
                                </div>
                                <div class="text-sm font-semibold text-gray-700">Realisasi Belanja</div>
                                <div class="text-xs text-gray-400 mt-1">{{ formatCurrency(totalRealisasiBelanja) }} dari
                                    {{ formatCurrency(totalBelanja) }}</div>
                            </div>

                            <!-- Anggaran vs Realisasi Table -->
                            <div class="md:col-span-2 bg-gray-50 rounded-2xl p-6">
                                <h3 class="font-bold text-gray-800 mb-4">Perbandingan Anggaran & Realisasi</h3>
                                <div class="space-y-3">
                                    <div
                                        class="flex items-center justify-between text-sm py-2 border-b border-gray-200">
                                        <span class="text-gray-500">Komponen</span>
                                        <div class="flex gap-8">
                                            <span class="text-gray-500 w-28 text-right">Anggaran</span>
                                            <span class="text-gray-500 w-28 text-right">Realisasi</span>
                                            <span class="text-gray-500 w-14 text-right">%</span>
                                        </div>
                                    </div>
                                    <div v-for="(item, index) in belanjaBidang" :key="'tbl-' + index"
                                        class="flex items-center justify-between text-sm py-1.5">
                                        <span class="text-gray-700 truncate max-w-[180px]">{{ item.program }}</span>
                                        <div class="flex gap-8">
                                            <span class="text-gray-900 font-medium w-28 text-right">{{
                                                formatCurrency(item.anggaran) }}</span>
                                            <span class="text-gray-600 w-28 text-right">{{
                                                formatCurrency(item.realisasi || 0) }}</span>
                                            <span :class="[
                                                'font-bold w-14 text-right',
                                                item.realisasi_persen >= 90 ? 'text-emerald-600' :
                                                    item.realisasi_persen >= 50 ? 'text-amber-600' : 'text-gray-400'
                                            ]">{{ item.realisasi_persen }}%</span>
                                        </div>
                                    </div>

                                    <!-- Total row -->
                                    <div
                                        class="flex items-center justify-between text-sm py-2 border-t-2 border-gray-300 font-bold">
                                        <span class="text-gray-900">TOTAL</span>
                                        <div class="flex gap-8">
                                            <span class="text-gray-900 w-28 text-right">{{
                                                formatCurrency(totalBelanja) }}</span>
                                            <span class="text-gray-900 w-28 text-right">{{
                                                formatCurrency(totalRealisasiBelanja) }}</span>
                                            <span :class="[
                                                'w-14 text-right',
                                                overallRealisasiPersen >= 90 ? 'text-emerald-600' : 'text-amber-600'
                                            ]">{{ overallRealisasiPersen }}%</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </template>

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

                    <!-- Perdes Info -->
                    <div v-if="apbdesData?.perdes_nomor || apbdesData?.status"
                        class="mb-8 inline-flex items-center gap-3 px-5 py-3 bg-white rounded-2xl border border-gray-200 shadow-sm">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" class="text-amber-600">
                            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                            <polyline points="14 2 14 8 20 8"></polyline>
                        </svg>
                        <div class="text-left">
                            <div v-if="apbdesData?.perdes_nomor" class="text-sm font-semibold text-gray-800">
                                Perdes No. {{ apbdesData.perdes_nomor }}
                            </div>
                            <div v-if="apbdesData?.perdes_tanggal" class="text-xs text-gray-500">
                                Tanggal: {{ new Date(apbdesData.perdes_tanggal).toLocaleDateString('id-ID', {
                                    day: 'numeric', month: 'long', year: 'numeric'
                                }) }}
                            </div>
                        </div>
                        <div v-if="apbdesData?.status" :class="[
                            'px-2.5 py-1 rounded-full text-xs font-semibold',
                            apbdesData.status === 'final' ? 'bg-emerald-100 text-emerald-700' : 'bg-amber-100 text-amber-700'
                        ]">
                            {{ apbdesData.status === 'final' ? 'Disahkan' : 'Draf' }}
                        </div>
                    </div>

                    <div class="flex flex-wrap justify-center gap-4">
                        <a href="#"
                            class="inline-flex items-center gap-2 px-6 py-3 bg-emerald-600 text-white rounded-full font-medium hover:bg-emerald-700 transition-colors shadow-lg shadow-emerald-500/20">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
                                <polyline points="7 10 12 15 17 10"></polyline>
                                <line x1="12" y1="15" x2="12" y2="3"></line>
                            </svg>
                            Unduh Laporan APBDes {{ selectedYear }}
                        </a>
                        <a href="#"
                            class="inline-flex items-center gap-2 px-6 py-3 bg-white text-gray-700 rounded-full font-medium hover:bg-gray-50 transition-colors border border-gray-200">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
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

const { getAvailableYears, getCompleteApbdes } = useApbdes()

const availableYears = ref<number[]>([])
const selectedYear = ref(new Date().getFullYear())
const loadingData = ref(true)
const apbdesData = ref<any>(null)

// Color palette for belanja items
const belanjaColors = [
    { color: 'bg-purple-500', bgColor: 'bg-purple-500' },
    { color: 'bg-emerald-500', bgColor: 'bg-emerald-500' },
    { color: 'bg-blue-500', bgColor: 'bg-blue-500' },
    { color: 'bg-orange-500', bgColor: 'bg-orange-500' },
    { color: 'bg-red-500', bgColor: 'bg-red-500' },
    { color: 'bg-pink-500', bgColor: 'bg-pink-500' },
    { color: 'bg-indigo-500', bgColor: 'bg-indigo-500' },
]

const loadData = async (year: number) => {
    loadingData.value = true
    try {
        const years = await getAvailableYears()

        if (years?.length) {
            availableYears.value = years as number[]
            // Use latest available year if current year not in list
            if (!years.includes(year)) {
                year = years[0] as number
                selectedYear.value = year
            }
        }
        apbdesData.value = await getCompleteApbdes(year)
    } catch (err) {
        console.error('Error loading APBDes data:', err)
    }
    loadingData.value = false
}

const changeYear = async (year: number) => {
    selectedYear.value = year
    loadingData.value = true
    try {
        apbdesData.value = await getCompleteApbdes(year)
    } catch (err) {
        console.error('Error loading APBDes data:', err)
    }
    loadingData.value = false
}

onMounted(() => loadData(selectedYear.value))

// Computed values from database
const padesItems = computed(() => apbdesData.value?.pendapatan?.pades || [])
const transferItems = computed(() => apbdesData.value?.pendapatan?.transfer || [])
const lainItems = computed(() => apbdesData.value?.pendapatan?.lain_lain || [])
const penerimaanItems = computed(() => apbdesData.value?.pembiayaan?.penerimaan || [])
const pengeluaranItems = computed(() => apbdesData.value?.pembiayaan?.pengeluaran || [])

const totalPades = computed(() => padesItems.value.reduce((sum: number, i: any) => sum + (i.anggaran || 0), 0))
const totalTransfer = computed(() => transferItems.value.reduce((sum: number, i: any) => sum + (i.anggaran || 0), 0))
const totalLainLain = computed(() => lainItems.value.reduce((sum: number, i: any) => sum + (i.anggaran || 0), 0))
const totalPendapatan = computed(() => apbdesData.value?.total_pendapatan || (totalPades.value + totalTransfer.value + totalLainLain.value))
const totalBelanja = computed(() => apbdesData.value?.total_belanja || belanjaBidang.value.reduce((sum: number, i: any) => sum + (i.anggaran || 0), 0))
const surplus = computed(() => totalPendapatan.value - totalBelanja.value)

const totalPenerimaanPembiayaan = computed(() => penerimaanItems.value.reduce((sum: number, i: any) => sum + (i.anggaran || 0), 0))
const totalPengeluaranPembiayaan = computed(() => pengeluaranItems.value.reduce((sum: number, i: any) => sum + (i.anggaran || 0), 0))
const netPembiayaan = computed(() => totalPenerimaanPembiayaan.value - totalPengeluaranPembiayaan.value)

const belanjaBidang = computed(() => {
    const items = apbdesData.value?.belanja || []
    const totalAnggaran = items.reduce((sum: number, i: any) => sum + (i.anggaran || 0), 0)

    return items.map((item: any, index: number) => ({
        ...item,
        budgetPct: totalAnggaran > 0 ? Math.round((item.anggaran / totalAnggaran) * 100) : 0,
        realisasi_persen: item.realisasi && item.anggaran ? Math.round((item.realisasi / item.anggaran) * 100) : 0,
        color: belanjaColors[index % belanjaColors.length]?.color || 'bg-gray-500',
        bgColor: belanjaColors[index % belanjaColors.length]?.bgColor || 'bg-gray-500',
    }))
})

// Realisasi totals
const totalRealisasiBelanja = computed(() => {
    const items = apbdesData.value?.belanja || []
    return items.reduce((sum: number, i: any) => sum + (i.realisasi || 0), 0)
})

const overallRealisasiPersen = computed(() => {
    if (!totalBelanja.value) return 0
    return Math.round((totalRealisasiBelanja.value / totalBelanja.value) * 100)
})

// Helper: percentage label for pendapatan items
const pendapatanPctLabel = (amount: number) => {
    if (!totalPendapatan.value) return '0%'
    return Math.round((amount / totalPendapatan.value) * 100) + '%'
}

// Format currency
const formatCurrency = (amount: number) => {
    if (!amount && amount !== 0) return 'Rp 0'
    if (Math.abs(amount) >= 1_000_000_000) {
        return `Rp ${(amount / 1_000_000_000).toFixed(2)} M`
    }
    if (Math.abs(amount) >= 1_000_000) {
        return `Rp ${(amount / 1_000_000).toFixed(0)} Jt`
    }
    return `Rp ${amount.toLocaleString('id-ID')}`
}
</script>
