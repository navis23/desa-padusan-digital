<template>
    <div>
        <!-- Header -->
        <div class="mb-8">
            <h1 class="text-2xl lg:text-3xl font-bold text-slate-800">Profil Desa</h1>
            <p class="text-slate-500 mt-1">Kelola informasi dan identitas desa</p>
        </div>

        <div v-if="loading" class="flex items-center justify-center py-20">
            <div class="text-center">
                <div
                    class="w-10 h-10 border-4 border-slate-200 border-t-emerald-500 rounded-full animate-spin mx-auto mb-4">
                </div>
                <p class="text-slate-500">Memuat data...</p>
            </div>
        </div>

        <form v-else @submit.prevent="saveData" class="space-y-6">
            <!-- Identity Section -->
            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm">
                <div class="p-5 border-b border-slate-100 flex items-center gap-3">
                    <div class="w-10 h-10 bg-emerald-100 rounded-xl flex items-center justify-center">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" class="text-emerald-600">
                            <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
                            <polyline points="9 22 9 12 15 12 15 22"></polyline>
                        </svg>
                    </div>
                    <div>
                        <h2 class="font-bold text-slate-800">Identitas Desa</h2>
                        <p class="text-sm text-slate-500">Nama dan lokasi desa</p>
                    </div>
                </div>
                <div class="p-5 lg:p-6 grid grid-cols-1 md:grid-cols-2 gap-5">
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Nama Desa</label>
                        <input v-model="form.nama_desa" type="text" placeholder="Contoh: Desa Sukamaju"
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                    </div>
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Kecamatan</label>
                        <input v-model="form.kecamatan" type="text"
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                    </div>
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Kabupaten</label>
                        <input v-model="form.kabupaten" type="text"
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                    </div>
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Provinsi</label>
                        <input v-model="form.provinsi" type="text"
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                    </div>
                </div>
            </div>

            <!-- Contact Section -->
            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm">
                <div class="p-5 border-b border-slate-100 flex items-center gap-3">
                    <div class="w-10 h-10 bg-blue-100 rounded-xl flex items-center justify-center">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" class="text-blue-600">
                            <path
                                d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72">
                            </path>
                        </svg>
                    </div>
                    <div>
                        <h2 class="font-bold text-slate-800">Informasi Kontak</h2>
                        <p class="text-sm text-slate-500">Alamat dan nomor yang bisa dihubungi</p>
                    </div>
                </div>
                <div class="p-5 lg:p-6 space-y-5">
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Alamat Lengkap</label>
                        <input v-model="form.alamat" type="text" placeholder="Jalan, nomor, RT/RW"
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                    </div>
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-5">
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Telepon</label>
                            <input v-model="form.telepon" type="text" placeholder="(022) 1234567"
                                class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Email</label>
                            <input v-model="form.email" type="email" placeholder="desa@example.com"
                                class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Kode Pos</label>
                            <input v-model="form.kode_pos" type="text" placeholder="43253"
                                class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                        </div>
                    </div>
                </div>
            </div>

            <!-- Leadership Section -->
            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm">
                <div class="p-5 border-b border-slate-100 flex items-center gap-3">
                    <div class="w-10 h-10 bg-purple-100 rounded-xl flex items-center justify-center">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" class="text-purple-600">
                            <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                            <circle cx="9" cy="7" r="4"></circle>
                        </svg>
                    </div>
                    <div>
                        <h2 class="font-bold text-slate-800">Pimpinan Desa</h2>
                        <p class="text-sm text-slate-500">Nama kepala dan sekretaris desa</p>
                    </div>
                </div>
                <div class="p-5 lg:p-6 space-y-5">
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Kepala Desa</label>
                            <input v-model="form.kepala_desa" type="text" placeholder="Nama lengkap kepala desa"
                                class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Sekretaris Desa</label>
                            <input v-model="form.sekretaris_desa" type="text" placeholder="Nama lengkap sekretaris desa"
                                class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                        </div>
                    </div>
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Sambutan Kepala Desa</label>
                        <textarea v-model="form.sambutan" rows="6"
                            placeholder="Tulis sambutan kepala desa untuk ditampilkan di halaman Tentang Desa..."
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition resize-none"></textarea>
                        <p class="text-xs text-slate-400 mt-1">Sambutan ini akan ditampilkan pada halaman Tentang Desa
                            di website utama</p>
                    </div>
                </div>
            </div>

            <!-- Statistics Section -->
            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm">
                <div class="p-5 border-b border-slate-100 flex items-center gap-3">
                    <div class="w-10 h-10 bg-amber-100 rounded-xl flex items-center justify-center">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" class="text-amber-600">
                            <rect x="3" y="3" width="7" height="7"></rect>
                            <rect x="14" y="3" width="7" height="7"></rect>
                            <rect x="14" y="14" width="7" height="7"></rect>
                            <rect x="3" y="14" width="7" height="7"></rect>
                        </svg>
                    </div>
                    <div>
                        <h2 class="font-bold text-slate-800">Data Wilayah</h2>
                        <p class="text-sm text-slate-500">Statistik luas dan pembagian wilayah</p>
                    </div>
                </div>
                <div class="p-5 lg:p-6 grid grid-cols-2 md:grid-cols-4 gap-5">
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Luas Wilayah</label>
                        <input v-model="form.luas_wilayah" type="text" placeholder="450 Ha"
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                    </div>
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Jumlah Dusun</label>
                        <input v-model="form.jumlah_dusun" type="text" placeholder="4"
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                    </div>
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Jumlah RW</label>
                        <input v-model="form.jumlah_rw" type="text" placeholder="8"
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                    </div>
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Jumlah RT</label>
                        <input v-model="form.jumlah_rt" type="text" placeholder="24"
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                    </div>
                </div>
            </div>

            <!-- Vision Mission Section -->
            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm">
                <div class="p-5 border-b border-slate-100 flex items-center gap-3">
                    <div class="w-10 h-10 bg-rose-100 rounded-xl flex items-center justify-center">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" class="text-rose-600">
                            <circle cx="12" cy="12" r="10"></circle>
                            <line x1="12" y1="8" x2="12" y2="12"></line>
                            <line x1="12" y1="16" x2="12.01" y2="16"></line>
                        </svg>
                    </div>
                    <div>
                        <h2 class="font-bold text-slate-800">Visi & Misi</h2>
                        <p class="text-sm text-slate-500">Tujuan dan arah pembangunan desa</p>
                    </div>
                </div>
                <div class="p-5 lg:p-6 space-y-5">
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Visi</label>
                        <textarea v-model="form.visi" rows="2" placeholder="Visi pembangunan desa..."
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition resize-none"></textarea>
                    </div>
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Misi</label>
                        <textarea v-model="form.misi" rows="4"
                            placeholder="Misi pembangunan desa (satu misi per baris)..."
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition resize-none"></textarea>
                    </div>
                </div>
            </div>

            <!-- Save Button -->
            <div class="flex items-center gap-4 pt-2">
                <button type="submit" :disabled="saving"
                    class="inline-flex items-center justify-center gap-2 bg-linear-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 disabled:from-emerald-400 disabled:to-teal-400 text-white px-8 py-3.5 rounded-xl font-semibold shadow-lg shadow-emerald-500/25 transition-all hover:-translate-y-0.5 disabled:hover:translate-y-0">
                    <svg v-if="saving" class="animate-spin w-5 h-5" xmlns="http://www.w3.org/2000/svg" fill="none"
                        viewBox="0 0 24 24">
                        <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4">
                        </circle>
                        <path class="opacity-75" fill="currentColor"
                            d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z">
                        </path>
                    </svg>
                    {{ saving ? 'Menyimpan...' : 'Simpan Profil Desa' }}
                </button>
                <span v-if="saved" class="text-emerald-600 font-medium flex items-center gap-2">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                        stroke="currentColor" stroke-width="2.5">
                        <polyline points="20 6 9 17 4 12"></polyline>
                    </svg>
                    Tersimpan!
                </span>
            </div>
        </form>

        <!-- Statistik Kependudukan Section (separate from main form) -->
        <div class="mt-8 bg-white rounded-2xl border border-slate-100 shadow-sm">
            <div class="p-5 border-b border-slate-100 flex items-center justify-between">
                <div class="flex items-center gap-3">
                    <div class="w-10 h-10 bg-indigo-100 rounded-xl flex items-center justify-center">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" class="text-indigo-600">
                            <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                            <circle cx="9" cy="7" r="4"></circle>
                            <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                            <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                        </svg>
                    </div>
                    <div>
                        <h2 class="font-bold text-slate-800">Statistik Kependudukan</h2>
                        <p class="text-sm text-slate-500">Data demografi penduduk desa per tahun</p>
                    </div>
                </div>
                <div class="flex items-center gap-2">
                    <select v-model="statsYear"
                        class="px-3 py-2 rounded-xl border border-slate-200 text-sm font-medium focus:border-indigo-500 focus:ring-4 focus:ring-indigo-500/10 outline-none"
                        @change="loadStats">
                        <option v-for="y in statsYearOptions" :key="y" :value="y">{{ y }}</option>
                    </select>
                </div>
            </div>
            <div class="p-5 lg:p-6">
                <div v-if="loadingStats" class="flex items-center justify-center py-8">
                    <div class="w-8 h-8 border-4 border-slate-200 border-t-indigo-500 rounded-full animate-spin"></div>
                </div>
                <div v-else class="space-y-6">
                    <div class="grid grid-cols-2 md:grid-cols-4 gap-5">
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Total Penduduk</label>
                            <input v-model.number="statsForm.total_penduduk" type="number" placeholder="0"
                                class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-indigo-500 focus:ring-4 focus:ring-indigo-500/10 outline-none transition">
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Laki-laki</label>
                            <input v-model.number="statsForm.laki_laki" type="number" placeholder="0"
                                class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-indigo-500 focus:ring-4 focus:ring-indigo-500/10 outline-none transition">
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Perempuan</label>
                            <input v-model.number="statsForm.perempuan" type="number" placeholder="0"
                                class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-indigo-500 focus:ring-4 focus:ring-indigo-500/10 outline-none transition">
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Kepala Keluarga</label>
                            <input v-model.number="statsForm.kepala_keluarga" type="number" placeholder="0"
                                class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-indigo-500 focus:ring-4 focus:ring-indigo-500/10 outline-none transition">
                        </div>
                    </div>

                    <!-- Gender Ratio Preview -->
                    <div v-if="statsForm.laki_laki && statsForm.perempuan" class="bg-slate-50 rounded-xl p-4">
                        <div class="text-sm font-semibold text-slate-600 mb-3">Rasio Gender</div>
                        <div class="flex items-center gap-3">
                            <div class="flex-1">
                                <div class="flex h-6 rounded-full overflow-hidden bg-slate-200">
                                    <div class="bg-blue-500 transition-all duration-500 flex items-center justify-center text-white text-xs font-bold"
                                        :style="{ width: genderRatioMale + '%' }">
                                        {{ genderRatioMale }}%
                                    </div>
                                    <div class="bg-pink-500 transition-all duration-500 flex items-center justify-center text-white text-xs font-bold"
                                        :style="{ width: genderRatioFemale + '%' }">
                                        {{ genderRatioFemale }}%
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="flex justify-between mt-2 text-xs text-slate-500">
                            <span>👨 Laki-laki: {{ statsForm.laki_laki?.toLocaleString('id-ID') }}</span>
                            <span>👩 Perempuan: {{ statsForm.perempuan?.toLocaleString('id-ID') }}</span>
                        </div>
                    </div>

                    <!-- Auto-validation -->
                    <div v-if="statsValidationWarning"
                        class="bg-amber-50 border border-amber-200 rounded-xl p-3 text-sm text-amber-700 flex items-center gap-2">
                        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" class="shrink-0">
                            <path
                                d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z">
                            </path>
                            <line x1="12" y1="9" x2="12" y2="13"></line>
                            <line x1="12" y1="17" x2="12.01" y2="17"></line>
                        </svg>
                        {{ statsValidationWarning }}
                    </div>

                    <!-- Save Stats Button -->
                    <div class="flex items-center gap-4">
                        <button @click="saveStats" :disabled="savingStats" type="button"
                            class="inline-flex items-center justify-center gap-2 bg-linear-to-r from-indigo-500 to-purple-500 hover:from-indigo-600 hover:to-purple-600 disabled:from-indigo-400 disabled:to-purple-400 text-white px-6 py-3 rounded-xl font-semibold shadow-lg shadow-indigo-500/25 transition-all hover:-translate-y-0.5">
                            <svg v-if="savingStats" class="animate-spin w-5 h-5" xmlns="http://www.w3.org/2000/svg"
                                fill="none" viewBox="0 0 24 24">
                                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor"
                                    stroke-width="4"></circle>
                                <path class="opacity-75" fill="currentColor"
                                    d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z">
                                </path>
                            </svg>
                            {{ savingStats ? 'Menyimpan...' : 'Simpan Statistik ' + statsYear }}
                        </button>
                        <span v-if="savedStats" class="text-indigo-600 font-medium flex items-center gap-2">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2.5">
                                <polyline points="20 6 9 17 4 12"></polyline>
                            </svg>
                            Tersimpan!
                        </span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script setup lang="ts">
definePageMeta({
    layout: 'admin',
    middleware: 'auth'
})

const supabase = useSupabaseClient()
const loading = ref(true)
const saving = ref(false)
const saved = ref(false)

const form = ref<Record<string, string>>({
    nama_desa: '',
    kecamatan: '',
    kabupaten: '',
    provinsi: '',
    alamat: '',
    telepon: '',
    email: '',
    kode_pos: '',
    kepala_desa: '',
    sekretaris_desa: '',
    luas_wilayah: '',
    jumlah_dusun: '',
    jumlah_rw: '',
    jumlah_rt: '',
    visi: '',
    misi: '',
    sambutan: ''
})

// --- Statistik Kependudukan ---
const currentYear = new Date().getFullYear()
const statsYearOptions = Array.from({ length: 5 }, (_, i) => currentYear - i)
const statsYear = ref(currentYear)
const loadingStats = ref(true)
const savingStats = ref(false)
const savedStats = ref(false)
const statsId = ref<string | null>(null)
const statsForm = ref({
    total_penduduk: 0,
    laki_laki: 0,
    perempuan: 0,
    kepala_keluarga: 0
})

const genderRatioMale = computed(() => {
    const total = (statsForm.value.laki_laki || 0) + (statsForm.value.perempuan || 0)
    if (!total) return 50
    return Math.round((statsForm.value.laki_laki / total) * 100)
})
const genderRatioFemale = computed(() => 100 - genderRatioMale.value)

const statsValidationWarning = computed(() => {
    const { total_penduduk, laki_laki, perempuan } = statsForm.value
    if (total_penduduk && laki_laki && perempuan) {
        const sum = laki_laki + perempuan
        if (Math.abs(sum - total_penduduk) > 0) {
            return `Jumlah laki-laki (${laki_laki.toLocaleString('id-ID')}) + perempuan (${perempuan.toLocaleString('id-ID')}) = ${sum.toLocaleString('id-ID')}, tidak sama dengan total penduduk (${total_penduduk.toLocaleString('id-ID')})`
        }
    }
    return null
})

const loadStats = async () => {
    loadingStats.value = true
    const { data } = await supabase
        .from('desaweb_statistik_penduduk')
        .select('*')
        .eq('tahun', statsYear.value)
        .maybeSingle()

    if (data) {
        statsId.value = (data as any).id
        statsForm.value = {
            total_penduduk: (data as any).total_penduduk || 0,
            laki_laki: (data as any).laki_laki || 0,
            perempuan: (data as any).perempuan || 0,
            kepala_keluarga: (data as any).kepala_keluarga || 0
        }
    } else {
        statsId.value = null
        statsForm.value = { total_penduduk: 0, laki_laki: 0, perempuan: 0, kepala_keluarga: 0 }
    }
    loadingStats.value = false
}

const saveStats = async () => {
    savingStats.value = true
    savedStats.value = false

    const payload = {
        tahun: statsYear.value,
        ...statsForm.value
    }

    if (statsId.value) {
        await supabase
            .from('desaweb_statistik_penduduk')
            .update(payload as any)
            .eq('id', statsId.value)
    } else {
        const { data } = await supabase
            .from('desaweb_statistik_penduduk')
            .upsert(payload as any, { onConflict: 'tahun' })
            .select('id')
            .single()
        if (data) statsId.value = (data as any).id
    }

    savingStats.value = false
    savedStats.value = true
    setTimeout(() => savedStats.value = false, 3000)
}

// --- Load all data ---
onMounted(async () => {
    const { data } = await supabase.from('desaweb_info_desa').select('key, value')

    if (data) {
        (data as any[]).forEach((item: any) => {
            if (item.key in form.value) {
                form.value[item.key] = item.value || ''
            }
        })
    }
    loading.value = false

    // Load stats for current year
    await loadStats()
})

const saveData = async () => {
    saving.value = true
    saved.value = false

    for (const [key, value] of Object.entries(form.value)) {
        await supabase
            .from('desaweb_info_desa')
            .upsert({ key, value } as any, { onConflict: 'key' })
    }

    saving.value = false
    saved.value = true
    setTimeout(() => saved.value = false, 3000)
}
</script>
