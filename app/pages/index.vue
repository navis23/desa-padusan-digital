<template>
    <div>
        <!-- Hero Section -->
        <section class="relative min-h-[90vh] flex items-center justify-center overflow-hidden bg-white">
            <!-- Background Elements -->
            <div
                class="absolute inset-0 bg-[radial-gradient(circle_at_top_right,_var(--tw-gradient-stops))] from-emerald-50 via-white to-white">
            </div>
            <div
                class="absolute top-0 right-0 w-[800px] h-[800px] bg-emerald-100/40 rounded-full blur-3xl translate-x-1/2 -translate-y-1/2 mix-blend-multiply">
            </div>
            <div
                class="absolute bottom-0 left-0 w-[600px] h-[600px] bg-teal-100/40 rounded-full blur-3xl -translate-x-1/2 translate-y-1/2 mix-blend-multiply">
            </div>

            <div class="relative z-10 container mx-auto px-4 grid grid-cols-1 lg:grid-cols-2 gap-12 items-center py-12">
                <div class="text-left">
                    <div
                        class="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-emerald-50 border border-emerald-100 text-emerald-700 text-sm font-semibold mb-6">
                        <span class="w-2 h-2 rounded-full bg-emerald-500 animate-pulse"></span>
                        Desa Padusan Digital
                    </div>
                    <h1
                        class="text-4xl sm:text-5xl md:text-6xl lg:text-7xl font-bold text-gray-900 leading-[1.1] mb-6 tracking-tight">
                        Membangun Desa <br />
                        <span class="text-transparent bg-clip-text bg-linear-to-r from-emerald-600 to-teal-500">Lebih
                            Sejahtera</span>
                    </h1>
                    <p class="text-base sm:text-lg text-gray-500 mb-8 max-w-lg leading-relaxed">
                        Platform digital resmi pemerintahan desa Padusan yang menghadirkan informasi publik yang transparan,
                        akuntabel, dan dapat diakses oleh seluruh warga.
                    </p>
                    <div class="flex flex-col sm:flex-row gap-4">
                        <NuxtLink to="/tentang"
                            class="inline-flex items-center justify-center gap-2 bg-emerald-600 text-white px-6 py-4 rounded-full font-bold hover:bg-emerald-700 transition shadow-xl shadow-emerald-900/20">
                            Tentang Desa
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round">
                                <line x1="5" y1="12" x2="19" y2="12"></line>
                                <polyline points="12 5 19 12 12 19"></polyline>
                            </svg>
                        </NuxtLink>
                        <NuxtLink to="/apbdes"
                            class="inline-flex items-center justify-center bg-white text-gray-700 border border-gray-200 px-6 py-4 rounded-full font-semibold hover:bg-gray-50 transition">
                            Transparansi APBDes
                        </NuxtLink>
                    </div>
                </div>

                <!-- Hero Right - Functional Widgets -->
                <div class="space-y-4">
                    <!-- Population Stats Card -->
                    <div
                        class="bg-white/70 backdrop-blur-xl border border-white/50 rounded-2xl p-5 shadow-xl shadow-gray-200/30">
                        <div class="flex items-center justify-between mb-4">
                            <h3 class="font-bold text-gray-900">Statistik Penduduk</h3>
                            <span class="text-xs text-gray-400">Data {{ currentYear }}</span>
                        </div>
                        <div class="grid grid-cols-3 gap-4">
                            <div class="text-center">
                                <div class="text-2xl font-bold text-emerald-600">{{ totalPenduduk }}</div>
                                <div class="text-xs text-gray-500">Total</div>
                            </div>
                            <div class="text-center">
                                <div class="text-2xl font-bold text-blue-600">{{ lakilaki }}</div>
                                <div class="text-xs text-gray-500">Laki-laki</div>
                            </div>
                            <div class="text-center">
                                <div class="text-2xl font-bold text-pink-600">{{ perempuan }}</div>
                                <div class="text-xs text-gray-500">Perempuan</div>
                            </div>
                        </div>
                        <div class="mt-4 h-2 rounded-full bg-gray-100 overflow-hidden flex">
                            <div class="h-full bg-blue-500" :style="{ width: lakiPersen + '%' }"></div>
                            <div class="h-full bg-pink-500" :style="{ width: perempuanPersen + '%' }"></div>
                        </div>
                        <div class="flex justify-between text-xs text-gray-400 mt-1">
                            <span>Laki-laki {{ lakiPersen }}%</span>
                            <span>Perempuan {{ perempuanPersen }}%</span>
                        </div>
                    </div>

                    <!-- APBDes Quick Summary -->
                    <div
                        class="bg-linear-to-br from-emerald-500 to-teal-600 rounded-2xl p-5 text-white shadow-xl shadow-emerald-500/20">
                        <div class="flex items-center justify-between mb-3">
                            <h3 class="font-bold">APBDes {{ apbdesYear }}</h3>
                            <NuxtLink to="/apbdes"
                                class="text-xs bg-white/20 px-2 py-1 rounded-full hover:bg-white/30 transition">
                                Lihat Detail →
                            </NuxtLink>
                        </div>
                        <div class="text-3xl font-bold mb-1">{{ formatBudget(apbdesTotalAnggaran) }}</div>
                        <div class="text-white/70 text-sm mb-4">Total Anggaran Desa</div>
                        <div class="grid grid-cols-2 gap-3 text-sm">
                            <div class="bg-white/10 rounded-xl p-3">
                                <div class="text-white/70 text-xs">Realisasi</div>
                                <div class="font-bold">{{ apbdesRealisasi }}%</div>
                            </div>
                            <div class="bg-white/10 rounded-xl p-3">
                                <div class="text-white/70 text-xs">Dana Desa</div>
                                <div class="font-bold">{{ formatBudget(danaDesa) }}</div>
                            </div>
                        </div>
                    </div>

                    <!-- Latest News Ticker -->
                    <div
                        class="bg-white/70 backdrop-blur-xl border border-white/50 rounded-2xl p-5 shadow-xl shadow-gray-200/30">
                        <div class="flex items-center gap-2 mb-3">
                            <span class="w-2 h-2 rounded-full bg-red-500 animate-pulse"></span>
                            <h3 class="font-bold text-gray-900 text-sm">Berita Terbaru</h3>
                        </div>
                        <div class="space-y-3">
                            <NuxtLink to="/berita" v-for="(news, i) in latestNewsPreview" :key="i" class="block group">
                                <div class="text-sm text-gray-700 group-hover:text-emerald-600 transition line-clamp-1">
                                    {{ news.title }}</div>
                                <div class="text-xs text-gray-400">{{ news.date }}</div>
                            </NuxtLink>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Featured Sections Grid -->
        <section class="py-20 bg-gray-50">
            <div class="container mx-auto px-4">
                <div class="max-w-3xl mx-auto text-center mb-16">
                    <h2 class="text-3xl md:text-4xl font-bold text-gray-900 mb-4">Jelajahi Desa Digital</h2>
                    <p class="text-gray-500 text-lg">Akses berbagai informasi dan layanan desa kapan saja dan dimana
                        saja.</p>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
                    <!-- Card 1 - Tentang Desa -->
                    <NuxtLink to="/tentang"
                        class="group p-6 md:p-8 rounded-3xl bg-white border border-gray-100 hover:border-emerald-100 shadow-sm hover:shadow-xl hover:shadow-emerald-900/5 transition-all duration-300">
                        <div
                            class="w-14 h-14 bg-emerald-50 rounded-2xl flex items-center justify-center text-emerald-600 mb-6 group-hover:bg-emerald-600 group-hover:text-white transition-colors duration-300">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round">
                                <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                                <circle cx="9" cy="7" r="4"></circle>
                                <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                                <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                            </svg>
                        </div>
                        <h3
                            class="text-2xl font-bold mb-3 text-gray-800 group-hover:text-emerald-600 transition-colors">
                            Tentang Desa</h3>
                        <p class="text-gray-500 leading-relaxed mb-6">Profil desa, visi misi, struktur organisasi, dan
                            statistik kependudukan.</p>
                        <span
                            class="inline-flex items-center text-emerald-600 font-semibold group-hover:gap-2 transition-all">
                            Selengkapnya
                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="ml-1">
                                <line x1="5" y1="12" x2="19" y2="12"></line>
                                <polyline points="12 5 19 12 12 19"></polyline>
                            </svg>
                        </span>
                    </NuxtLink>

                    <!-- Card 2 - Berita -->
                    <NuxtLink to="/berita"
                        class="group p-6 md:p-8 rounded-3xl bg-white border border-gray-100 hover:border-rose-100 shadow-sm hover:shadow-xl hover:shadow-rose-900/5 transition-all duration-300">
                        <div
                            class="w-14 h-14 bg-rose-50 rounded-2xl flex items-center justify-center text-rose-600 mb-6 group-hover:bg-rose-600 group-hover:text-white transition-colors duration-300">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round">
                                <path
                                    d="M4 22h16a2 2 0 0 0 2-2V4a2 2 0 0 0-2-2H8a2 2 0 0 0-2 2v16a2 2 0 0 1-2 2Zm0 0a2 2 0 0 1-2-2v-9c0-1.1.9-2 2-2h2" />
                                <path d="M18 14h-8" />
                                <path d="M15 18h-5" />
                                <path d="M10 6h8v4h-8V6Z" />
                            </svg>
                        </div>
                        <h3 class="text-2xl font-bold mb-3 text-gray-800 group-hover:text-rose-600 transition-colors">
                            Berita Desa</h3>
                        <p class="text-gray-500 leading-relaxed mb-6">Kabar terbaru, kegiatan, dan informasi penting
                            seputar desa.</p>
                        <span
                            class="inline-flex items-center text-rose-600 font-semibold group-hover:gap-2 transition-all">
                            Baca Berita
                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="ml-1">
                                <line x1="5" y1="12" x2="19" y2="12"></line>
                                <polyline points="12 5 19 12 12 19"></polyline>
                            </svg>
                        </span>
                    </NuxtLink>

                    <!-- Card 3 - Potensi Desa -->
                    <NuxtLink to="/potensi"
                        class="group p-6 md:p-8 rounded-3xl bg-white border border-gray-100 hover:border-orange-100 shadow-sm hover:shadow-xl hover:shadow-orange-900/5 transition-all duration-300">
                        <div
                            class="w-14 h-14 bg-orange-50 rounded-2xl flex items-center justify-center text-orange-600 mb-6 group-hover:bg-orange-600 group-hover:text-white transition-colors duration-300">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round">
                                <path
                                    d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z">
                                </path>
                                <polyline points="3.27 6.96 12 12.01 20.73 6.96"></polyline>
                                <line x1="12" y1="22.08" x2="12" y2="12"></line>
                            </svg>
                        </div>
                        <h3 class="text-2xl font-bold mb-3 text-gray-800 group-hover:text-orange-600 transition-colors">
                            Potensi Desa</h3>
                        <p class="text-gray-500 leading-relaxed mb-6">Pertanian, pariwisata, UMKM, dan kekayaan sumber
                            daya alam desa.</p>
                        <span
                            class="inline-flex items-center text-orange-600 font-semibold group-hover:gap-2 transition-all">
                            Jelajahi
                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="ml-1">
                                <line x1="5" y1="12" x2="19" y2="12"></line>
                                <polyline points="12 5 19 12 12 19"></polyline>
                            </svg>
                        </span>
                    </NuxtLink>
                </div>
            </div>
        </section>

        <!-- Mini Gallery Section -->
        <section class="py-20 bg-white">
            <div class="container mx-auto px-4">
                <div class="flex flex-col sm:flex-row justify-between items-start sm:items-end gap-4 mb-12">
                    <div>
                        <h2 class="text-3xl md:text-4xl font-bold text-gray-900">Galeri Desa</h2>
                        <p class="text-gray-500 mt-2">Keindahan dan aktivitas desa kami</p>
                    </div>
                    <a href="#" class="text-emerald-600 font-semibold hover:text-emerald-700 whitespace-nowrap">
                        Lihat Semua &rarr;
                    </a>
                </div>

                <!-- Asymmetric Gallery Grid -->
                <div class="grid grid-cols-4 md:grid-cols-6 gap-4 auto-rows-[140px] md:auto-rows-[180px]">
                    <!-- Featured Image (Large) -->
                    <div
                        class="col-span-4 md:col-span-3 row-span-2 relative rounded-3xl overflow-hidden group cursor-pointer">
                        <div v-if="galleryItems.length > 0 && galleryItems[0]?.image_url" class="absolute inset-0">
                            <img :src="galleryItems[0]?.image_url" :alt="galleryItems[0]?.title || 'Galeri Desa'"
                                class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500"
                                @error="onImgError" />
                        </div>
                        <div v-else
                            class="absolute inset-0 bg-linear-to-br from-emerald-400 to-teal-600 flex items-center justify-center">
                            <svg xmlns="http://www.w3.org/2000/svg" width="64" height="64" viewBox="0 0 24 24"
                                fill="none" stroke="white" stroke-width="1" stroke-linecap="round"
                                stroke-linejoin="round" class="opacity-30">
                                <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                                <circle cx="8.5" cy="8.5" r="1.5"></circle>
                                <polyline points="21 15 16 10 5 21"></polyline>
                            </svg>
                        </div>
                        <div class="absolute inset-0 bg-linear-to-t from-black/60 via-transparent to-transparent">
                        </div>
                        <div class="absolute bottom-0 left-0 right-0 p-6 text-white">
                            <div class="text-sm opacity-80 mb-1">{{ galleryItems[0]?.category || 'Panorama' }}</div>
                            <div class="text-xl font-bold">{{ galleryItems[0]?.title || 'Galeri Desa' }}</div>
                        </div>
                        <div
                            class="absolute inset-0 flex items-center justify-center opacity-0 group-hover:opacity-100 transition-opacity bg-black/20">
                            <div
                                class="w-14 h-14 rounded-full bg-white/20 backdrop-blur flex items-center justify-center">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="white" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <circle cx="11" cy="11" r="8"></circle>
                                    <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                                    <line x1="11" y1="8" x2="11" y2="14"></line>
                                    <line x1="8" y1="11" x2="14" y2="11"></line>
                                </svg>
                            </div>
                        </div>
                    </div>

                    <!-- Smaller Images -->
                    <div v-for="(img, idx) in gallerySmall" :key="idx"
                        :class="[gallerySpans[idx % gallerySpans.length], 'relative rounded-2xl overflow-hidden group cursor-pointer']">
                        <div v-if="img.image_url" class="absolute inset-0">
                            <img :src="img.image_url" :alt="img.title || 'Galeri'"
                                class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500"
                                @error="onImgError" />
                        </div>
                        <div v-else
                            :class="['absolute inset-0 flex items-center justify-center', galleryGradients[idx % galleryGradients.length]]">
                            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24"
                                fill="none" stroke="white" stroke-width="1" stroke-linecap="round"
                                stroke-linejoin="round" class="opacity-30">
                                <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                                <circle cx="8.5" cy="8.5" r="1.5"></circle>
                                <polyline points="21 15 16 10 5 21"></polyline>
                            </svg>
                        </div>
                        <div
                            class="absolute inset-0 flex items-center justify-center opacity-0 group-hover:opacity-100 transition-opacity bg-black/30">
                            <div
                                class="w-10 h-10 rounded-full bg-white/20 backdrop-blur flex items-center justify-center">
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                    fill="none" stroke="white" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <circle cx="11" cy="11" r="8"></circle>
                                    <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                                    <line x1="11" y1="8" x2="11" y2="14"></line>
                                    <line x1="8" y1="11" x2="14" y2="11"></line>
                                </svg>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- News Section -->
        <section class="py-20 bg-gray-50">
            <div class="container mx-auto px-4">
                <div class="flex flex-col sm:flex-row justify-between items-start sm:items-end gap-4 mb-12">
                    <div>
                        <h2 class="text-3xl md:text-4xl font-bold text-gray-900 mb-2">Kabar Desa</h2>
                        <p class="text-gray-500">Berita terbaru dan kegiatan seputar desa.</p>
                    </div>
                    <NuxtLink to="/berita"
                        class="text-emerald-600 font-semibold hover:text-emerald-700 whitespace-nowrap">
                        Lihat Semua Berita &rarr;
                    </NuxtLink>
                </div>
                <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
                    <NuxtLink v-for="(news, index) in latestNews" :key="index" :to="`/berita/${news.slug}`"
                        class="group cursor-pointer">
                        <div class="h-48 md:h-64 rounded-2xl mb-4 overflow-hidden relative bg-gray-100">
                            <!-- Real image with @error fallback -->
                            <img v-if="news.image_url" :src="news.image_url" :alt="news.title"
                                class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500"
                                @error="onImgError" />
                            <!-- Placeholder when no image_url -->
                            <div v-else
                                class="absolute inset-0 bg-linear-to-br from-gray-200 to-gray-300 flex items-center justify-center">
                                <svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="1" stroke-linecap="round"
                                    stroke-linejoin="round" class="text-gray-400">
                                    <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                                    <circle cx="8.5" cy="8.5" r="1.5"></circle>
                                    <polyline points="21 15 16 10 5 21"></polyline>
                                </svg>
                            </div>
                            <div
                                class="absolute top-4 left-4 bg-white/90 backdrop-blur px-3 py-1 rounded-full text-xs font-bold text-gray-800">
                                {{ news.date }}
                            </div>
                        </div>
                        <h3
                            class="text-lg md:text-xl font-bold text-gray-900 mb-2 group-hover:text-emerald-600 transition line-clamp-2">
                            {{ news.title }}
                        </h3>
                        <p class="text-gray-500 line-clamp-2 text-sm md:text-base">{{ news.excerpt }}</p>
                    </NuxtLink>
                </div>
            </div>
        </section>

        <!-- APBDes Transparency Highlights -->
        <section class="py-20 bg-white">
            <div class="container mx-auto px-4">
                <div class="flex flex-col sm:flex-row justify-between items-start sm:items-end gap-4 mb-12">
                    <div>
                        <div
                            class="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-emerald-100 text-emerald-700 text-sm font-semibold mb-4">
                            <span class="w-2 h-2 rounded-full bg-emerald-500"></span>
                            Transparansi Keuangan
                        </div>
                        <h2 class="text-3xl md:text-4xl font-bold text-gray-900">APBDes {{ apbdesYear }}</h2>
                        <p class="text-gray-500 mt-2">Anggaran Pendapatan dan Belanja Desa</p>
                    </div>
                    <NuxtLink to="/apbdes"
                        class="text-emerald-600 font-semibold hover:text-emerald-700 whitespace-nowrap">
                        Lihat Lengkap &rarr;
                    </NuxtLink>
                </div>

                <!-- APBDes Summary Strip -->
                <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
                    <!-- Total Anggaran -->
                    <div
                        class="bg-linear-to-br from-emerald-500 to-teal-600 rounded-3xl p-8 text-white shadow-xl shadow-emerald-500/15">
                        <div class="flex items-center gap-3 mb-4">
                            <div class="w-12 h-12 rounded-xl bg-white/20 flex items-center justify-center">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <line x1="12" y1="1" x2="12" y2="23"></line>
                                    <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path>
                                </svg>
                            </div>
                            <div class="text-white/70 text-sm">Total Anggaran</div>
                        </div>
                        <div class="text-3xl md:text-4xl font-bold mb-1">{{ formatBudget(apbdesTotalAnggaran) }}</div>
                        <div class="text-white/60 text-sm">Tahun Anggaran {{ apbdesYear }}</div>
                    </div>

                    <!-- Pendapatan & Belanja -->
                    <div class="bg-white rounded-3xl p-8 border border-gray-100 shadow-sm">
                        <div class="space-y-5">
                            <div>
                                <div class="flex items-center gap-2 mb-1">
                                    <div class="w-3 h-3 rounded-full bg-green-500"></div>
                                    <span class="text-gray-500 text-sm">Pendapatan</span>
                                </div>
                                <div class="text-2xl font-bold text-gray-900">{{ formatBudget(apbdesTotalPendapatan) }}
                                </div>
                            </div>
                            <div class="border-t border-gray-100"></div>
                            <div>
                                <div class="flex items-center gap-2 mb-1">
                                    <div class="w-3 h-3 rounded-full bg-blue-500"></div>
                                    <span class="text-gray-500 text-sm">Belanja</span>
                                </div>
                                <div class="text-2xl font-bold text-gray-900">{{ formatBudget(apbdesTotalBelanja) }}
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Realisasi -->
                    <div
                        class="bg-linear-to-br from-amber-500 to-orange-500 rounded-3xl p-8 text-white shadow-xl shadow-amber-500/15">
                        <div class="flex items-center justify-between mb-4">
                            <div class="text-white/80 text-sm">Realisasi Anggaran</div>
                            <span class="text-xs bg-white/20 px-2 py-1 rounded-full">{{ apbdesYear }}</span>
                        </div>
                        <div class="text-5xl font-bold mb-3">{{ apbdesRealisasi }}%</div>
                        <div class="h-3 bg-white/20 rounded-full overflow-hidden">
                            <div class="h-full bg-white rounded-full transition-all duration-1000"
                                :style="{ width: apbdesRealisasi + '%' }">
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Belanja Bidang Cards -->
                <!-- <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
                    <div v-for="(bidang, idx) in bidangBelanja" :key="idx"
                        class="bg-gray-50 rounded-2xl p-5 border border-gray-100 hover:border-emerald-100 hover:shadow-lg transition-all">
                        <div :class="['w-8 h-8 rounded-lg flex items-center justify-center mb-3', bidang.bgColor]">
                            <div :class="['w-2 h-2 rounded-full', bidang.dotColor]"></div>
                        </div>
                        <div class="text-xs text-gray-500 mb-1">{{ bidang }}</div>
                        <div class="text-lg font-bold text-gray-900">{{ formatBudget(bidang.amount) }}</div>
                        <div class="text-xs text-gray-400">{{ bidang.percentage }}% dari total</div>
                    </div>
                </div> -->
            </div>
        </section>

        <!-- CTA Section -->
        <section class="py-20 bg-linear-to-br from-emerald-600 to-teal-700 relative overflow-hidden">
            <div class="absolute inset-0 bg-[url('data:image/svg+xml,...')] opacity-10"></div>
            <div class="container mx-auto px-4 relative z-10">
                <div class="max-w-3xl mx-auto text-center text-white">
                    <h2 class="text-3xl md:text-4xl font-bold mb-6">Ada Pertanyaan atau Masukan?</h2>
                    <p class="text-white/80 text-lg mb-8">
                        Kami siap melayani Anda. Hubungi kami untuk informasi lebih lanjut atau sampaikan aspirasi Anda.
                    </p>
                    <NuxtLink to="/kontak"
                        class="inline-flex items-center gap-2 bg-white text-emerald-700 px-8 py-4 rounded-full font-bold hover:bg-gray-100 transition shadow-xl">
                        Hubungi Kami
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path
                                d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z">
                            </path>
                        </svg>
                    </NuxtLink>
                </div>
            </div>
        </section>
    </div>

</template>

<script setup lang="ts">
useSeoMeta({
    title: 'Desa Digital - Website Resmi Pemerintahan Desa',
    description: 'Website resmi pemerintahan desa Indonesia. Akses informasi APBDes, berita, potensi desa, dan layanan administrasi secara digital.'
})

// Use cached composables for database data
const { data: cachedInfo, fetch: fetchInfo } = useCachedVillageInfo()
const { data: cachedNews, fetch: fetchNews } = useCachedNews(3)
const { data: cachedGaleri, fetch: fetchGaleri } = useCachedGaleri(5)
const { getCompleteApbdes } = useApbdes()

// Fetch data on mount (will use cache if available)
const villageInfo = ref<Record<string, string>>({})
const latestNews = ref<Array<{ slug: string; title: string; excerpt: string; published_at: string; category: string; date?: string; image_url?: string }>>([])
const galleryItems = ref<Array<{ id?: string; title?: string; image_url?: string; category?: string }>>([])
const apbdesData = ref<any>(null)
const loading = ref(true)

const currentYear = new Date().getFullYear()

onMounted(async () => {
    const [info, news, galeri, apbdes] = await Promise.all([
        fetchInfo(),
        fetchNews(),
        fetchGaleri(),
        getCompleteApbdes(currentYear)
    ])

    villageInfo.value = info || {}
    latestNews.value = (news || []).map((n: any) => ({
        slug: n.slug,
        title: n.title,
        excerpt: n.excerpt || '',
        published_at: n.published_at,
        date: formatDate(n.published_at),
        category: n.category || 'Berita',
        image_url: n.image_url || null
    }))
    galleryItems.value = (galeri || []) as any[]
    apbdesData.value = apbdes
    loading.value = false
})

// Format date helper
const formatDate = (dateStr: string) => {
    if (!dateStr) return ''
    const date = new Date(dateStr)
    return date.toLocaleDateString('id-ID', { day: 'numeric', month: 'short', year: 'numeric' })
}

// Format budget helper
const formatBudget = (amount: number) => {
    if (!amount && amount !== 0) return 'Rp 0'
    if (Math.abs(amount) >= 1_000_000_000) {
        return `Rp ${(amount / 1_000_000_000).toFixed(2)} M`
    }
    if (Math.abs(amount) >= 1_000_000) {
        return `Rp ${(amount / 1_000_000).toFixed(0)} Jt`
    }
    return `Rp ${amount.toLocaleString('id-ID')}`
}

// Image error handler — replaces broken img with placeholder
const onImgError = (e: Event) => {
    const target = e.target as HTMLImageElement
    target.style.display = 'none'
    // Show the sibling/parent placeholder
    const parent = target.parentElement
    if (parent) {
        parent.classList.add('bg-linear-to-br', 'from-gray-200', 'to-gray-300')
        // Insert placeholder SVG if not already present
        if (!parent.querySelector('.img-placeholder')) {
            const placeholder = document.createElement('div')
            placeholder.className = 'img-placeholder absolute inset-0 flex items-center justify-center'
            placeholder.innerHTML = `<svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1" class="text-gray-400"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect><circle cx="8.5" cy="8.5" r="1.5"></circle><polyline points="21 15 16 10 5 21"></polyline></svg>`
            parent.appendChild(placeholder)
        }
    }
}

// Population stats from database with fallback
const totalPenduduk = computed(() => villageInfo.value.jumlah_penduduk || '1736')
const lakilaki = computed(() => villageInfo.value.jumlah_laki || '841')
const perempuan = computed(() => villageInfo.value.jumlah_perempuan || '895')

// Dynamic population percentages
const lakiPersen = computed(() => {
    const total = parseFloat(String(totalPenduduk.value).replace(/,/g, '')) || 0
    const laki = parseFloat(String(lakilaki.value).replace(/,/g, '')) || 0
    return total > 0 ? ((laki / total) * 100).toFixed(1) : '50.0'
})
const perempuanPersen = computed(() => {
    const total = parseFloat(String(totalPenduduk.value).replace(/,/g, '')) || 0
    const pr = parseFloat(String(perempuan.value).replace(/,/g, '')) || 0
    return total > 0 ? ((pr / total) * 100).toFixed(1) : '50.0'
})

// Dana Desa from transfer data
const danaDesa = computed(() => {
    const transfers = apbdesData.value?.pendapatan?.transfer || []
    return transfers.reduce((sum: number, item: any) => sum + (item.anggaran || 0), 0)
})

// Computed for latest news preview (top 2 for hero widget)
const latestNewsPreview = computed(() => latestNews.value.slice(0, 2).map((n: any) => ({
    title: n.title,
    date: n.date || formatDate(n.published_at)
})))

// APBDes computed values
const apbdesYear = computed(() => apbdesData.value?.tahun || currentYear)
const apbdesTotalPendapatan = computed(() => apbdesData.value?.total_pendapatan || 0)
const apbdesTotalBelanja = computed(() => apbdesData.value?.total_belanja || 0)
const apbdesTotalAnggaran = computed(() => apbdesTotalPendapatan.value || apbdesTotalBelanja.value || 0)
const apbdesRealisasi = computed(() => apbdesData.value?.realisasi_persen || (apbdesTotalPendapatan.value > 0 ? Math.round((apbdesTotalBelanja.value / apbdesTotalPendapatan.value) * 100) : 0))

// Belanja bidang from DB
const bidangColors = [
    { bgColor: 'bg-purple-100', dotColor: 'bg-purple-500' },
    { bgColor: 'bg-emerald-100', dotColor: 'bg-emerald-500' },
    { bgColor: 'bg-blue-100', dotColor: 'bg-blue-500' },
    { bgColor: 'bg-orange-100', dotColor: 'bg-orange-500' },
]

const bidangBelanja = computed(() => {
    const items = apbdesData.value?.belanja || []
    const total = items.reduce((sum: number, i: any) => sum + (i.anggaran || 0), 0)
    return items.slice(0, 4).map((item: any, idx: number) => ({
        label: item.jenis,
        amount: item.anggaran || 0,
        percentage: total > 0 ? Math.round((item.anggaran / total) * 100) : 0,
        ...bidangColors[idx % bidangColors.length]
    }))
})

// Gallery computed
const gallerySmall = computed(() => galleryItems.value.slice(1, 5))
const gallerySpans = [
    'col-span-2 md:col-span-2 row-span-1',
    'col-span-2 md:col-span-1 row-span-1',
    'col-span-2 md:col-span-1 row-span-1',
    'col-span-2 md:col-span-2 row-span-1',
]
const galleryGradients = [
    'bg-linear-to-br from-blue-400 to-indigo-500',
    'bg-linear-to-br from-orange-400 to-red-500',
    'bg-linear-to-br from-pink-400 to-purple-500',
    'bg-linear-to-br from-amber-400 to-orange-500',
]
</script>
