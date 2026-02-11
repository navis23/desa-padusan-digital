<template>
    <div>
        <!-- Header -->
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-8">
            <div>
                <h1 class="text-2xl lg:text-3xl font-bold text-slate-800">APBDes</h1>
                <p class="text-slate-500 mt-1">Kelola data anggaran pendapatan dan belanja desa</p>
            </div>
            <button @click="showAddYear = true"
                class="inline-flex items-center justify-center gap-2 bg-linear-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 text-white px-5 py-3 rounded-xl font-semibold shadow-lg shadow-emerald-500/25 transition-all hover:-translate-y-0.5">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                    stroke="currentColor" stroke-width="2.5">
                    <line x1="12" y1="5" x2="12" y2="19"></line>
                    <line x1="5" y1="12" x2="19" y2="12"></line>
                </svg>
                Tambah Tahun
            </button>
        </div>

        <!-- Loading -->
        <div v-if="loading" class="flex items-center justify-center py-20">
            <div class="text-center">
                <div
                    class="w-10 h-10 border-4 border-slate-200 border-t-emerald-500 rounded-full animate-spin mx-auto mb-4">
                </div>
                <p class="text-slate-500">Memuat data...</p>
            </div>
        </div>

        <template v-else>
            <!-- Year Tabs -->
            <div class="flex flex-wrap gap-2 mb-6">
                <button v-for="year in availableYears" :key="year" @click="selectYear(year)" :class="[
                    'px-5 py-2.5 rounded-xl text-sm font-semibold transition-all',
                    selectedYear === year
                        ? 'bg-emerald-600 text-white shadow-lg shadow-emerald-500/25'
                        : 'bg-white text-slate-600 border border-slate-200 hover:border-emerald-300 hover:text-emerald-600'
                ]">
                    {{ year }}
                </button>
            </div>

            <!-- Empty State -->
            <div v-if="!availableYears.length" class="bg-white rounded-2xl border border-slate-100 p-12 text-center">
                <div class="w-20 h-20 bg-slate-100 rounded-full flex items-center justify-center mx-auto mb-4">
                    <svg xmlns="http://www.w3.org/2000/svg" width="36" height="36" viewBox="0 0 24 24" fill="none"
                        stroke="currentColor" stroke-width="1.5" class="text-slate-400">
                        <line x1="12" y1="1" x2="12" y2="23"></line>
                        <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path>
                    </svg>
                </div>
                <p class="font-semibold text-slate-700 mb-1">Belum ada data APBDes</p>
                <p class="text-slate-500 mb-4">Mulai dengan menambahkan tahun anggaran pertama</p>
            </div>

            <!-- Year Data -->
            <template v-if="selectedYear && yearData">
                <!-- Summary Cards -->
                <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
                    <div class="bg-white rounded-2xl border border-slate-100 p-5">
                        <div class="text-sm text-slate-500 mb-1">Total Pendapatan</div>
                        <div class="text-xl font-bold text-emerald-600">{{ formatCurrency(computedTotalPendapatan) }}
                        </div>
                        <div class="text-xs text-slate-400 mt-1">Realisasi: {{
                            formatCurrency(computedRealisasiPendapatan) }}</div>
                    </div>
                    <div class="bg-white rounded-2xl border border-slate-100 p-5">
                        <div class="text-sm text-slate-500 mb-1">Total Belanja</div>
                        <div class="text-xl font-bold text-blue-600">{{ formatCurrency(computedTotalBelanja) }}</div>
                        <div class="text-xs text-slate-400 mt-1">Realisasi: {{ formatCurrency(computedRealisasiBelanja)
                            }}</div>
                    </div>
                    <div class="bg-white rounded-2xl border border-slate-100 p-5">
                        <div class="text-sm text-slate-500 mb-1">Surplus / Defisit</div>
                        <div
                            :class="['text-xl font-bold', computedTotalPendapatan - computedTotalBelanja >= 0 ? 'text-green-600' : 'text-red-600']">
                            {{ formatCurrency(computedTotalPendapatan - computedTotalBelanja) }}
                        </div>
                    </div>
                    <div class="bg-white rounded-2xl border border-slate-100 p-5">
                        <div class="text-sm text-slate-500 mb-1">Realisasi Belanja</div>
                        <div class="text-xl font-bold text-orange-600">{{ computedRealisasiPersen }}%</div>
                        <div class="w-full h-2 bg-slate-100 rounded-full mt-2 overflow-hidden">
                            <div class="h-full bg-orange-500 rounded-full transition-all"
                                :style="{ width: computedRealisasiPersen + '%' }"></div>
                        </div>
                    </div>
                </div>

                <!-- Section Tabs -->
                <div class="flex gap-1 bg-slate-100 rounded-xl p-1 mb-6">
                    <button v-for="tab in tabs" :key="tab.key" @click="activeTab = tab.key" :class="[
                        'flex-1 py-2.5 rounded-lg text-sm font-semibold transition-all text-center',
                        activeTab === tab.key
                            ? 'bg-white text-slate-800 shadow-sm'
                            : 'text-slate-500 hover:text-slate-700'
                    ]">
                        {{ tab.label }}
                    </button>
                </div>

                <!-- ========== PENDAPATAN TAB ========== -->
                <div v-if="activeTab === 'pendapatan'" class="space-y-6">
                    <!-- Section renderer for PADes, Transfer, Lain-lain -->
                    <div v-for="section in pendapatanSections" :key="section.kategori"
                        class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden">
                        <!-- Section Header -->
                        <div class="p-5 border-b border-slate-100 flex items-center justify-between">
                            <div class="flex items-center gap-3">
                                <div :class="['w-10 h-10 rounded-xl flex items-center justify-center', section.iconBg]">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" :class="section.iconColor"
                                        v-html="section.iconPath"></svg>
                                </div>
                                <div>
                                    <h3 class="font-bold text-slate-800">{{ section.title }}</h3>
                                    <p class="text-sm text-slate-500">{{ section.items.length }} item · Subtotal: {{
                                        formatCurrency(sectionSubtotal(section.items, 'anggaran')) }}</p>
                                </div>
                            </div>
                            <button @click="addPendapatanItem(section.kategori)"
                                class="text-emerald-600 hover:text-emerald-700 font-medium text-sm flex items-center gap-1">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2.5">
                                    <line x1="12" y1="5" x2="12" y2="19"></line>
                                    <line x1="5" y1="12" x2="19" y2="12"></line>
                                </svg>
                                Tambah
                            </button>
                        </div>
                        <!-- Table Header -->
                        <div
                            class="grid grid-cols-12 gap-2 px-4 py-2.5 bg-slate-50 text-xs font-semibold text-slate-500 uppercase tracking-wider border-b border-slate-100">
                            <div class="col-span-1 text-center">No</div>
                            <div class="col-span-4">Uraian / Jenis Pendapatan</div>
                            <div class="col-span-2 text-right">Anggaran (Rp)</div>
                            <div class="col-span-2 text-right">Realisasi (Rp)</div>
                            <div class="col-span-2 text-right">Capaian (%)</div>
                            <div class="col-span-1 text-center">Aksi</div>
                        </div>
                        <!-- Items -->
                        <div class="divide-y divide-slate-50">
                            <div v-for="(item, idx) in section.items" :key="item.id || idx"
                                class="grid grid-cols-12 gap-2 px-4 py-3 items-center hover:bg-slate-50/50 transition">
                                <div class="col-span-1 text-center text-sm text-slate-400 font-medium">{{ idx + 1 }}
                                </div>
                                <div class="col-span-4">
                                    <input v-model="item.jenis" type="text" placeholder="Uraian pendapatan..."
                                        class="w-full px-3 py-2 rounded-lg border border-slate-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/10 outline-none text-sm">
                                </div>
                                <div class="col-span-2">
                                    <input v-model.number="item.anggaran" type="number" placeholder="0"
                                        class="w-full px-3 py-2 rounded-lg border border-slate-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/10 outline-none text-sm text-right">
                                </div>
                                <div class="col-span-2">
                                    <input v-model.number="item.realisasi" type="number" placeholder="0"
                                        class="w-full px-3 py-2 rounded-lg border border-slate-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/10 outline-none text-sm text-right">
                                </div>
                                <div class="col-span-2 text-right">
                                    <span :class="['text-sm font-semibold px-2 py-1 rounded-lg', pctClass(pct(item))]">
                                        {{ pct(item) }}%
                                    </span>
                                </div>
                                <div class="col-span-1 text-center">
                                    <button @click="removePendapatanItem(section.kategori, idx)"
                                        class="p-1.5 text-red-400 hover:text-red-600 hover:bg-red-50 rounded-lg transition">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14"
                                            viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                            <polyline points="3 6 5 6 21 6"></polyline>
                                            <path
                                                d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2">
                                            </path>
                                        </svg>
                                    </button>
                                </div>
                            </div>
                            <div v-if="!section.items.length" class="p-6 text-center text-slate-400 text-sm">
                                Belum ada item. Klik "Tambah" untuk menambahkan.
                            </div>
                        </div>
                        <!-- Section Subtotal -->
                        <div v-if="section.items.length"
                            class="grid grid-cols-12 gap-2 px-4 py-3 bg-slate-50 border-t border-slate-200 font-semibold text-sm">
                            <div class="col-span-1"></div>
                            <div class="col-span-4 text-slate-700">Subtotal {{ section.title }}</div>
                            <div class="col-span-2 text-right text-slate-700">{{
                                formatNum(sectionSubtotal(section.items, 'anggaran')) }}</div>
                            <div class="col-span-2 text-right text-slate-700">{{
                                formatNum(sectionSubtotal(section.items, 'realisasi')) }}</div>
                            <div class="col-span-2 text-right">
                                <span :class="['px-2 py-1 rounded-lg', pctClass(sectionPct(section.items))]">{{
                                    sectionPct(section.items) }}%</span>
                            </div>
                            <div class="col-span-1"></div>
                        </div>
                    </div>
                    <!-- Grand Total Pendapatan -->
                    <div class="bg-emerald-50 rounded-2xl border border-emerald-200 p-5">
                        <div class="grid grid-cols-12 gap-2 font-bold text-sm">
                            <div class="col-span-5 text-emerald-800">JUMLAH PENDAPATAN</div>
                            <div class="col-span-2 text-right text-emerald-700">{{ formatNum(computedTotalPendapatan) }}
                            </div>
                            <div class="col-span-2 text-right text-emerald-700">{{
                                formatNum(computedRealisasiPendapatan) }}</div>
                            <div class="col-span-2 text-right">
                                <span class="bg-emerald-200 text-emerald-800 px-2 py-1 rounded-lg">{{
                                    computedPendapatanPersen }}%</span>
                            </div>
                            <div class="col-span-1"></div>
                        </div>
                    </div>
                </div>

                <!-- ========== BELANJA TAB ========== -->
                <div v-if="activeTab === 'belanja'" class="space-y-6">
                    <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden">
                        <div class="p-5 border-b border-slate-100 flex items-center justify-between">
                            <div class="flex items-center gap-3">
                                <div class="w-10 h-10 bg-blue-100 rounded-xl flex items-center justify-center">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" class="text-blue-600">
                                        <rect x="1" y="4" width="22" height="16" rx="2" ry="2"></rect>
                                        <line x1="1" y1="10" x2="23" y2="10"></line>
                                    </svg>
                                </div>
                                <div>
                                    <h3 class="font-bold text-slate-800">Belanja Desa</h3>
                                    <p class="text-sm text-slate-500">{{ belanjaItems.length }} bidang · Total: {{
                                        formatCurrency(computedTotalBelanja) }}</p>
                                </div>
                            </div>
                            <button @click="addBelanjaItem"
                                class="text-emerald-600 hover:text-emerald-700 font-medium text-sm flex items-center gap-1">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2.5">
                                    <line x1="12" y1="5" x2="12" y2="19"></line>
                                    <line x1="5" y1="12" x2="19" y2="12"></line>
                                </svg>
                                Tambah Bidang
                            </button>
                        </div>
                        <!-- Table Header -->
                        <div
                            class="grid grid-cols-12 gap-2 px-4 py-2.5 bg-slate-50 text-xs font-semibold text-slate-500 uppercase tracking-wider border-b border-slate-100">
                            <div class="col-span-1 text-center">No</div>
                            <div class="col-span-2">Bidang</div>
                            <div class="col-span-2">Program / Kegiatan</div>
                            <div class="col-span-2 text-right">Anggaran (Rp)</div>
                            <div class="col-span-2 text-right">Realisasi (Rp)</div>
                            <div class="col-span-2 text-right">Capaian (%)</div>
                            <div class="col-span-1 text-center">Aksi</div>
                        </div>
                        <!-- Items -->
                        <div class="divide-y divide-slate-50">
                            <div v-for="(item, idx) in belanjaItems" :key="item.id || idx"
                                class="grid grid-cols-12 gap-2 px-4 py-3 items-center hover:bg-slate-50/50 transition">
                                <div class="col-span-1 text-center text-sm text-slate-400 font-medium">{{ idx + 1 }}
                                </div>
                                <div class="col-span-2">
                                    <select v-model="item.bidang"
                                        class="w-full px-3 py-2 rounded-lg border border-slate-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/10 outline-none text-sm">
                                        <option value="">Pilih Bidang</option>
                                        <option value="pemerintahan">Pemerintahan</option>
                                        <option value="pembangunan">Pembangunan</option>
                                        <option value="pembinaan">Pembinaan</option>
                                        <option value="pemberdayaan">Pemberdayaan</option>
                                        <option value="bencana">Bencana/Darurat</option>
                                    </select>
                                </div>
                                <div class="col-span-2">
                                    <input v-model="item.program" type="text" placeholder="Nama program..."
                                        class="w-full px-3 py-2 rounded-lg border border-slate-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/10 outline-none text-sm">
                                </div>
                                <div class="col-span-2">
                                    <input v-model.number="item.anggaran" type="number" placeholder="0"
                                        class="w-full px-3 py-2 rounded-lg border border-slate-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/10 outline-none text-sm text-right">
                                </div>
                                <div class="col-span-2">
                                    <input v-model.number="item.realisasi" type="number" placeholder="0"
                                        class="w-full px-3 py-2 rounded-lg border border-slate-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/10 outline-none text-sm text-right">
                                </div>
                                <div class="col-span-2 text-right">
                                    <span
                                        :class="['text-sm font-semibold px-2 py-1 rounded-lg', pctClass(pct(item))]">{{
                                        pct(item) }}%</span>
                                </div>
                                <div class="col-span-1 text-center">
                                    <button @click="removeBelanjaItem(idx)"
                                        class="p-1.5 text-red-400 hover:text-red-600 hover:bg-red-50 rounded-lg transition">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14"
                                            viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                            <polyline points="3 6 5 6 21 6"></polyline>
                                            <path
                                                d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2">
                                            </path>
                                        </svg>
                                    </button>
                                </div>
                            </div>
                            <div v-if="!belanjaItems.length" class="p-6 text-center text-slate-400 text-sm">
                                Belum ada belanja. Klik "Tambah Bidang" untuk menambahkan.
                            </div>
                        </div>
                        <!-- Total -->
                        <div v-if="belanjaItems.length"
                            class="grid grid-cols-12 gap-2 px-4 py-3 bg-blue-50 border-t border-blue-200 font-bold text-sm">
                            <div class="col-span-5 text-blue-800">JUMLAH BELANJA</div>
                            <div class="col-span-2 text-right text-blue-700">{{ formatNum(computedTotalBelanja) }}</div>
                            <div class="col-span-2 text-right text-blue-700">{{ formatNum(computedRealisasiBelanja) }}
                            </div>
                            <div class="col-span-2 text-right">
                                <span class="bg-blue-200 text-blue-800 px-2 py-1 rounded-lg">{{ computedRealisasiPersen
                                    }}%</span>
                            </div>
                            <div class="col-span-1"></div>
                        </div>
                    </div>
                </div>

                <!-- ========== PEMBIAYAAN TAB ========== -->
                <div v-if="activeTab === 'pembiayaan'" class="space-y-6">
                    <div v-for="section in pembiayaanSections" :key="section.jenis"
                        class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden">
                        <div class="p-5 border-b border-slate-100 flex items-center justify-between">
                            <div class="flex items-center gap-3">
                                <div :class="['w-10 h-10 rounded-xl flex items-center justify-center', section.iconBg]">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" :class="section.iconColor">
                                        <polyline v-if="section.jenis === 'penerimaan'"
                                            points="23 6 13.5 15.5 8.5 10.5 1 18"></polyline>
                                        <polyline v-else points="23 18 13.5 8.5 8.5 13.5 1 6"></polyline>
                                    </svg>
                                </div>
                                <div>
                                    <h3 class="font-bold text-slate-800">{{ section.title }}</h3>
                                    <p class="text-sm text-slate-500">{{ section.items.length }} item · Subtotal: {{
                                        formatCurrency(sectionSubtotal(section.items, 'anggaran')) }}</p>
                                </div>
                            </div>
                            <button @click="addPembiayaanItem(section.jenis)"
                                class="text-emerald-600 hover:text-emerald-700 font-medium text-sm flex items-center gap-1">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2.5">
                                    <line x1="12" y1="5" x2="12" y2="19"></line>
                                    <line x1="5" y1="12" x2="19" y2="12"></line>
                                </svg>
                                Tambah
                            </button>
                        </div>
                        <!-- Table Header -->
                        <div
                            class="grid grid-cols-12 gap-2 px-4 py-2.5 bg-slate-50 text-xs font-semibold text-slate-500 uppercase tracking-wider border-b border-slate-100">
                            <div class="col-span-1 text-center">No</div>
                            <div class="col-span-4">Uraian Pembiayaan</div>
                            <div class="col-span-2 text-right">Anggaran (Rp)</div>
                            <div class="col-span-2 text-right">Realisasi (Rp)</div>
                            <div class="col-span-2 text-right">Capaian (%)</div>
                            <div class="col-span-1 text-center">Aksi</div>
                        </div>
                        <div class="divide-y divide-slate-50">
                            <div v-for="(item, idx) in section.items" :key="item.id || idx"
                                class="grid grid-cols-12 gap-2 px-4 py-3 items-center hover:bg-slate-50/50 transition">
                                <div class="col-span-1 text-center text-sm text-slate-400 font-medium">{{ idx + 1 }}
                                </div>
                                <div class="col-span-4">
                                    <input v-model="item.uraian" type="text" placeholder="Uraian pembiayaan..."
                                        class="w-full px-3 py-2 rounded-lg border border-slate-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/10 outline-none text-sm">
                                </div>
                                <div class="col-span-2">
                                    <input v-model.number="item.anggaran" type="number" placeholder="0"
                                        class="w-full px-3 py-2 rounded-lg border border-slate-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/10 outline-none text-sm text-right">
                                </div>
                                <div class="col-span-2">
                                    <input v-model.number="item.realisasi" type="number" placeholder="0"
                                        class="w-full px-3 py-2 rounded-lg border border-slate-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/10 outline-none text-sm text-right">
                                </div>
                                <div class="col-span-2 text-right">
                                    <span
                                        :class="['text-sm font-semibold px-2 py-1 rounded-lg', pctClass(pct(item))]">{{
                                        pct(item) }}%</span>
                                </div>
                                <div class="col-span-1 text-center">
                                    <button @click="removePembiayaanItem(section.jenis, idx)"
                                        class="p-1.5 text-red-400 hover:text-red-600 hover:bg-red-50 rounded-lg transition">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14"
                                            viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                            <polyline points="3 6 5 6 21 6"></polyline>
                                            <path
                                                d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2">
                                            </path>
                                        </svg>
                                    </button>
                                </div>
                            </div>
                            <div v-if="!section.items.length" class="p-6 text-center text-slate-400 text-sm">
                                Belum ada item. Klik "Tambah" untuk menambahkan.
                            </div>
                        </div>
                        <div v-if="section.items.length"
                            class="grid grid-cols-12 gap-2 px-4 py-3 bg-slate-50 border-t border-slate-200 font-semibold text-sm">
                            <div class="col-span-1"></div>
                            <div class="col-span-4 text-slate-700">Subtotal {{ section.title }}</div>
                            <div class="col-span-2 text-right text-slate-700">{{
                                formatNum(sectionSubtotal(section.items, 'anggaran')) }}</div>
                            <div class="col-span-2 text-right text-slate-700">{{
                                formatNum(sectionSubtotal(section.items, 'realisasi')) }}</div>
                            <div class="col-span-2 text-right">
                                <span :class="['px-2 py-1 rounded-lg', pctClass(sectionPct(section.items))]">{{
                                    sectionPct(section.items) }}%</span>
                            </div>
                            <div class="col-span-1"></div>
                        </div>
                    </div>
                </div>

                <!-- ========== PENGATURAN TAB ========== -->
                <div v-if="activeTab === 'pengaturan'" class="space-y-4">
                    <div class="bg-white rounded-2xl border border-slate-100 shadow-sm">
                        <div class="p-5 border-b border-slate-100 flex items-center gap-3">
                            <div class="w-10 h-10 bg-amber-100 rounded-xl flex items-center justify-center">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" class="text-amber-600">
                                    <circle cx="12" cy="12" r="3"></circle>
                                    <path
                                        d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06A1.65 1.65 0 0 0 4.68 15a1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06A1.65 1.65 0 0 0 9 4.68a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z">
                                    </path>
                                </svg>
                            </div>
                            <div>
                                <h3 class="font-bold text-slate-800">Pengaturan Tahun {{ selectedYear }}</h3>
                                <p class="text-sm text-slate-500">Konfigurasi umum tahun anggaran</p>
                            </div>
                        </div>
                        <div class="p-5 lg:p-6 space-y-5">
                            <!-- Auto-calculated info -->
                            <div class="bg-emerald-50 rounded-xl p-4 border border-emerald-200">
                                <p class="text-sm font-semibold text-emerald-800 mb-2">📊 Ringkasan Otomatis</p>
                                <div class="grid grid-cols-2 gap-3 text-sm">
                                    <div><span class="text-emerald-600">Realisasi Belanja:</span> <strong>{{
                                            computedRealisasiPersen }}%</strong></div>
                                    <div><span class="text-emerald-600">Realisasi Pendapatan:</span> <strong>{{
                                            computedPendapatanPersen }}%</strong></div>
                                    <div><span class="text-emerald-600">Total Pendapatan:</span> <strong>{{
                                            formatCurrency(computedTotalPendapatan) }}</strong></div>
                                    <div><span class="text-emerald-600">Total Belanja:</span> <strong>{{
                                            formatCurrency(computedTotalBelanja) }}</strong></div>
                                </div>
                                <p class="text-xs text-emerald-600 mt-2">* Persentase dihitung otomatis dari data
                                    realisasi vs anggaran</p>
                            </div>
                            <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                                <div>
                                    <label class="block text-sm font-semibold text-slate-700 mb-2">Status</label>
                                    <select v-model="yearData.status"
                                        class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                                        <option value="draft">Draft</option>
                                        <option value="approved">Approved</option>
                                        <option value="published">Published</option>
                                    </select>
                                </div>
                                <div>
                                    <label class="block text-sm font-semibold text-slate-700 mb-2">Nomor Perdes</label>
                                    <input v-model="yearData.perdes_nomor" type="text" placeholder="Perdes No. 5/2025"
                                        class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                                </div>
                            </div>
                        </div>
                        <div class="p-5 border-t border-slate-100">
                            <button @click="selectedYear && deleteYear(selectedYear)"
                                class="text-red-500 hover:text-red-700 font-medium text-sm flex items-center gap-2">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2">
                                    <polyline points="3 6 5 6 21 6"></polyline>
                                    <path
                                        d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2">
                                    </path>
                                </svg>
                                Hapus Tahun {{ selectedYear }}
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Save Button -->
                <div class="flex items-center gap-4 mt-8">
                    <button @click="saveAllData" :disabled="saving"
                        class="inline-flex items-center justify-center gap-2 bg-linear-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 disabled:from-emerald-400 disabled:to-teal-400 text-white px-8 py-3.5 rounded-xl font-semibold shadow-lg shadow-emerald-500/25 transition-all hover:-translate-y-0.5 disabled:hover:translate-y-0">
                        <svg v-if="saving" class="animate-spin w-5 h-5" xmlns="http://www.w3.org/2000/svg" fill="none"
                            viewBox="0 0 24 24">
                            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4">
                            </circle>
                            <path class="opacity-75" fill="currentColor"
                                d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z">
                            </path>
                        </svg>
                        {{ saving ? 'Menyimpan...' : 'Simpan Semua Data' }}
                    </button>
                    <span v-if="saved" class="text-emerald-600 font-medium flex items-center gap-2">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2.5">
                            <polyline points="20 6 9 17 4 12"></polyline>
                        </svg>
                        Tersimpan!
                    </span>
                </div>
            </template>
        </template>

        <!-- Add Year Modal -->
        <Teleport to="body">
            <div v-if="showAddYear" class="fixed inset-0 z-50 flex items-center justify-center p-4">
                <div class="absolute inset-0 bg-slate-900/50 backdrop-blur-sm" @click="showAddYear = false"></div>
                <div class="relative bg-white rounded-2xl shadow-xl p-6 w-full max-w-sm">
                    <h3 class="text-lg font-bold text-slate-800 mb-4">Tambah Tahun Anggaran</h3>
                    <input v-model.number="newYear" type="number" placeholder="Contoh: 2025"
                        class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition mb-4">
                    <div class="flex gap-3">
                        <button @click="showAddYear = false"
                            class="flex-1 px-4 py-3 rounded-xl border border-slate-200 font-medium text-slate-600 hover:bg-slate-50 transition">
                            Batal
                        </button>
                        <button @click="createYear"
                            class="flex-1 px-4 py-3 rounded-xl bg-emerald-600 text-white font-medium hover:bg-emerald-700 transition">
                            Tambah
                        </button>
                    </div>
                </div>
            </div>
        </Teleport>
    </div>
</template>

<script setup lang="ts">
definePageMeta({ layout: 'admin', middleware: 'auth' })

const supabase = useSupabaseClient()
const loading = ref(true)
const saving = ref(false)
const saved = ref(false)
const showAddYear = ref(false)
const newYear = ref(new Date().getFullYear())

const availableYears = ref<number[]>([])
const selectedYear = ref<number | null>(null)
const yearData = ref<any>(null)
const activeTab = ref('pendapatan')

const pendapatanPades = ref<any[]>([])
const pendapatanTransfer = ref<any[]>([])
const pendapatanLain = ref<any[]>([])
const belanjaItems = ref<any[]>([])
const pembiayaanPenerimaan = ref<any[]>([])
const pembiayaanPengeluaran = ref<any[]>([])

const tabs = [
    { key: 'pendapatan', label: 'Pendapatan' },
    { key: 'belanja', label: 'Belanja' },
    { key: 'pembiayaan', label: 'Pembiayaan' },
    { key: 'pengaturan', label: 'Pengaturan' },
]

// Section configs for pendapatan
const pendapatanSections = computed(() => [
    {
        kategori: 'pades', title: 'Pendapatan Asli Desa (PADes)', items: pendapatanPades.value,
        iconBg: 'bg-emerald-100', iconColor: 'text-emerald-600', iconPath: '<path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path><polyline points="9 22 9 12 15 12 15 22"></polyline>'
    },
    {
        kategori: 'transfer', title: 'Dana Transfer', items: pendapatanTransfer.value,
        iconBg: 'bg-blue-100', iconColor: 'text-blue-600', iconPath: '<polyline points="17 1 21 5 17 9"></polyline><path d="M3 11V9a4 4 0 0 1 4-4h14"></path><polyline points="7 23 3 19 7 15"></polyline><path d="M21 13v2a4 4 0 0 1-4 4H3"></path>'
    },
    {
        kategori: 'lain_lain', title: 'Pendapatan Lain-lain', items: pendapatanLain.value,
        iconBg: 'bg-purple-100', iconColor: 'text-purple-600', iconPath: '<circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line>'
    },
])

const pembiayaanSections = computed(() => [
    {
        jenis: 'penerimaan', title: 'Penerimaan Pembiayaan', items: pembiayaanPenerimaan.value,
        iconBg: 'bg-green-100', iconColor: 'text-green-600'
    },
    {
        jenis: 'pengeluaran', title: 'Pengeluaran Pembiayaan', items: pembiayaanPengeluaran.value,
        iconBg: 'bg-red-100', iconColor: 'text-red-600'
    },
])

// Helper functions
const pct = (item: any) => item.anggaran > 0 ? Math.round((item.realisasi / item.anggaran) * 100) : 0
const pctClass = (p: number) => p >= 90 ? 'bg-green-100 text-green-700' : p >= 50 ? 'bg-yellow-100 text-yellow-700' : p > 0 ? 'bg-orange-100 text-orange-700' : 'bg-slate-100 text-slate-500'
const sectionSubtotal = (items: any[], field: string) => items.reduce((s: number, i: any) => s + (i[field] || 0), 0)
const sectionPct = (items: any[]) => {
    const ang = sectionSubtotal(items, 'anggaran')
    return ang > 0 ? Math.round((sectionSubtotal(items, 'realisasi') / ang) * 100) : 0
}

// Computed totals
const computedTotalPendapatan = computed(() => sectionSubtotal([...pendapatanPades.value, ...pendapatanTransfer.value, ...pendapatanLain.value], 'anggaran'))
const computedRealisasiPendapatan = computed(() => sectionSubtotal([...pendapatanPades.value, ...pendapatanTransfer.value, ...pendapatanLain.value], 'realisasi'))
const computedTotalBelanja = computed(() => sectionSubtotal(belanjaItems.value, 'anggaran'))
const computedRealisasiBelanja = computed(() => sectionSubtotal(belanjaItems.value, 'realisasi'))
const computedRealisasiPersen = computed(() => computedTotalBelanja.value > 0 ? Math.round((computedRealisasiBelanja.value / computedTotalBelanja.value) * 100) : 0)
const computedPendapatanPersen = computed(() => computedTotalPendapatan.value > 0 ? Math.round((computedRealisasiPendapatan.value / computedTotalPendapatan.value) * 100) : 0)

const formatCurrency = (amount: number) => {
    if (!amount && amount !== 0) return 'Rp 0'
    if (Math.abs(amount) >= 1_000_000_000) return `Rp ${(amount / 1_000_000_000).toFixed(2)} M`
    if (Math.abs(amount) >= 1_000_000) return `Rp ${(amount / 1_000_000).toFixed(0)} Jt`
    return `Rp ${amount.toLocaleString('id-ID')}`
}
const formatNum = (n: number) => n ? n.toLocaleString('id-ID') : '0'

// Data operations
const loadYears = async () => {
    const { data } = await supabase.from('desaweb_apbdes_tahun').select('tahun').order('tahun', { ascending: false })
    availableYears.value = (data as any[])?.map((d: any) => d.tahun) || []
    if (availableYears.value.length && !selectedYear.value) {
        await selectYear(availableYears.value[0] as number)
    }
    loading.value = false
}

const selectYear = async (year: number) => {
    selectedYear.value = year
    activeTab.value = 'pendapatan'
    const { data: tahunData } = await supabase.from('desaweb_apbdes_tahun').select('*').eq('tahun', year).single()
    yearData.value = tahunData || { tahun: year, total_pendapatan: 0, total_belanja: 0, status: 'draft' }

    if (tahunData) {
        const tahunId = (tahunData as any).id
        const { data: pendapatan } = await supabase.from('desaweb_apbdes_pendapatan').select('*').eq('tahun_id', tahunId).order('sort_order')
        pendapatanPades.value = (pendapatan as any[] || []).filter((p: any) => p.kategori === 'pades')
        pendapatanTransfer.value = (pendapatan as any[] || []).filter((p: any) => p.kategori === 'transfer')
        pendapatanLain.value = (pendapatan as any[] || []).filter((p: any) => p.kategori === 'lain_lain')

        const { data: belanja } = await supabase.from('desaweb_apbdes_belanja').select('*').eq('tahun_id', tahunId).order('sort_order')
        belanjaItems.value = belanja as any[] || []

        const { data: pembiayaan } = await supabase.from('desaweb_apbdes_pembiayaan').select('*').eq('tahun_id', tahunId)
        pembiayaanPenerimaan.value = (pembiayaan as any[] || []).filter((p: any) => p.jenis === 'penerimaan')
        pembiayaanPengeluaran.value = (pembiayaan as any[] || []).filter((p: any) => p.jenis === 'pengeluaran')
    } else {
        pendapatanPades.value = []; pendapatanTransfer.value = []; pendapatanLain.value = []
        belanjaItems.value = []; pembiayaanPenerimaan.value = []; pembiayaanPengeluaran.value = []
    }
}

const createYear = async () => {
    if (!newYear.value || availableYears.value.includes(newYear.value)) return
    const { error } = await supabase.from('desaweb_apbdes_tahun')
        .insert({ tahun: newYear.value, total_pendapatan: 0, total_belanja: 0, status: 'draft' } as any)
    if (!error) { showAddYear.value = false; await loadYears(); await selectYear(newYear.value) }
}

const deleteYear = async (year: number) => {
    if (!confirm(`Hapus semua data APBDes tahun ${year}?`)) return
    const { data: tahunData } = await supabase.from('desaweb_apbdes_tahun').select('id').eq('tahun', year).single()
    if (tahunData) {
        const tahunId = (tahunData as any).id
        await Promise.all([
            supabase.from('desaweb_apbdes_pendapatan').delete().eq('tahun_id', tahunId),
            supabase.from('desaweb_apbdes_belanja').delete().eq('tahun_id', tahunId),
            supabase.from('desaweb_apbdes_pembiayaan').delete().eq('tahun_id', tahunId),
        ])
        await supabase.from('desaweb_apbdes_tahun').delete().eq('id', tahunId)
    }
    selectedYear.value = null; yearData.value = null; await loadYears()
}

// Add/Remove items
const addPendapatanItem = (kategori: string) => {
    const item = { jenis: '', anggaran: 0, realisasi: 0, kategori, sort_order: 0 }
    if (kategori === 'pades') pendapatanPades.value.push(item)
    else if (kategori === 'transfer') pendapatanTransfer.value.push(item)
    else if (kategori === 'lain_lain') pendapatanLain.value.push(item)
}
const removePendapatanItem = (kategori: string, idx: number) => {
    if (kategori === 'pades') pendapatanPades.value.splice(idx, 1)
    else if (kategori === 'transfer') pendapatanTransfer.value.splice(idx, 1)
    else if (kategori === 'lain_lain') pendapatanLain.value.splice(idx, 1)
}
const addBelanjaItem = () => { belanjaItems.value.push({ bidang: '', program: '', anggaran: 0, realisasi: 0, sort_order: belanjaItems.value.length }) }
const removeBelanjaItem = (idx: number) => belanjaItems.value.splice(idx, 1)
const addPembiayaanItem = (jenis: string) => {
    const item = { uraian: '', anggaran: 0, realisasi: 0, jenis }
    if (jenis === 'penerimaan') pembiayaanPenerimaan.value.push(item)
    else pembiayaanPengeluaran.value.push(item)
}
const removePembiayaanItem = (jenis: string, idx: number) => {
    if (jenis === 'penerimaan') pembiayaanPenerimaan.value.splice(idx, 1)
    else pembiayaanPengeluaran.value.splice(idx, 1)
}

// Save
const saveAllData = async () => {
    if (!yearData.value || !selectedYear.value) return
    saving.value = true; saved.value = false
    try {
        const tahunId = yearData.value.id
        // Update year totals
        await supabase.from('desaweb_apbdes_tahun').update({
            total_pendapatan: computedTotalPendapatan.value,
            total_belanja: computedTotalBelanja.value,
            total_pembiayaan_penerimaan: sectionSubtotal(pembiayaanPenerimaan.value, 'anggaran'),
            total_pembiayaan_pengeluaran: sectionSubtotal(pembiayaanPengeluaran.value, 'anggaran'),
            status: yearData.value.status || 'draft',
            perdes_nomor: yearData.value.perdes_nomor || null,
        } as any).eq('id', tahunId)

        // Save pendapatan
        await supabase.from('desaweb_apbdes_pendapatan').delete().eq('tahun_id', tahunId)
        const allP = [
            ...pendapatanPades.value.map((i: any, idx: number) => ({ ...i, tahun_id: tahunId, kategori: 'pades', sort_order: idx })),
            ...pendapatanTransfer.value.map((i: any, idx: number) => ({ ...i, tahun_id: tahunId, kategori: 'transfer', sort_order: idx + 100 })),
            ...pendapatanLain.value.map((i: any, idx: number) => ({ ...i, tahun_id: tahunId, kategori: 'lain_lain', sort_order: idx + 200 })),
        ].filter(i => i.jenis).map(({ id, created_at, ...rest }) => rest)
        if (allP.length) await supabase.from('desaweb_apbdes_pendapatan').insert(allP as any)

        // Save belanja
        await supabase.from('desaweb_apbdes_belanja').delete().eq('tahun_id', tahunId)
        const allB = belanjaItems.value.filter(i => i.program).map(({ id, created_at, ...rest }, idx) => ({ ...rest, tahun_id: tahunId, sort_order: idx }))
        if (allB.length) await supabase.from('desaweb_apbdes_belanja').insert(allB as any)

        // Save pembiayaan
        await supabase.from('desaweb_apbdes_pembiayaan').delete().eq('tahun_id', tahunId)
        const allPm = [
            ...pembiayaanPenerimaan.value.map(({ id, created_at, ...rest }) => ({ ...rest, tahun_id: tahunId, jenis: 'penerimaan' })),
            ...pembiayaanPengeluaran.value.map(({ id, created_at, ...rest }) => ({ ...rest, tahun_id: tahunId, jenis: 'pengeluaran' })),
        ].filter(i => i.uraian)
        if (allPm.length) await supabase.from('desaweb_apbdes_pembiayaan').insert(allPm as any)

        await selectYear(selectedYear.value)
        saved.value = true
        setTimeout(() => saved.value = false, 3000)
    } catch (err) { console.error('Error saving:', err) }
    saving.value = false
}

onMounted(() => loadYears())
</script>
