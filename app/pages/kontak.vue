<template>
    <div>
        <!-- Hero Section -->
        <section class="relative py-20 bg-linear-to-br from-teal-50 via-white to-emerald-50 overflow-hidden">
            <div
                class="absolute top-0 right-0 w-96 h-96 bg-teal-100/50 rounded-full blur-3xl -translate-y-1/2 translate-x-1/2">
            </div>
            <div class="container mx-auto px-4 relative z-10">
                <div class="max-w-3xl">
                    <div
                        class="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-teal-100 text-teal-700 text-sm font-semibold mb-6">
                        <span class="w-2 h-2 rounded-full bg-teal-500"></span>
                        Hubungi Kami
                    </div>
                    <h1 class="text-4xl md:text-5xl font-bold text-gray-900 mb-6 leading-tight">
                        Kontak
                    </h1>
                    <p class="text-lg text-gray-600 leading-relaxed">
                        Kami siap melayani Anda. Hubungi kami untuk informasi, saran, atau pengaduan.
                    </p>
                </div>
            </div>
        </section>

        <!-- Contact Info & Form -->
        <section class="py-16 bg-white">
            <div class="container mx-auto px-4">
                <div class="grid grid-cols-1 lg:grid-cols-2 gap-12">
                    <!-- Contact Info -->
                    <div>
                        <h2 class="text-2xl font-bold text-gray-900 mb-8">Informasi Kontak</h2>
                        <div class="space-y-6">
                            <div
                                class="flex items-start gap-4 p-4 rounded-2xl bg-gray-50 hover:bg-emerald-50 transition-colors">
                                <div
                                    class="w-12 h-12 rounded-xl bg-emerald-100 flex items-center justify-center text-emerald-600 shrink-0">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                        stroke-linejoin="round">
                                        <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path>
                                        <circle cx="12" cy="10" r="3"></circle>
                                    </svg>
                                </div>
                                <div>
                                    <h3 class="font-bold text-gray-900 mb-1">Alamat</h3>
                                    <p class="text-gray-600">{{ contactAlamat }}</p>
                                </div>
                            </div>
                            <div
                                class="flex items-start gap-4 p-4 rounded-2xl bg-gray-50 hover:bg-emerald-50 transition-colors">
                                <div
                                    class="w-12 h-12 rounded-xl bg-emerald-100 flex items-center justify-center text-emerald-600 shrink-0">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                        stroke-linejoin="round">
                                        <path
                                            d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z">
                                        </path>
                                    </svg>
                                </div>
                                <div>
                                    <h3 class="font-bold text-gray-900 mb-1">Telepon</h3>
                                    <p class="text-gray-600">{{ contactTelepon }}</p>
                                </div>
                            </div>
                            <div
                                class="flex items-start gap-4 p-4 rounded-2xl bg-gray-50 hover:bg-emerald-50 transition-colors">
                                <div
                                    class="w-12 h-12 rounded-xl bg-emerald-100 flex items-center justify-center text-emerald-600 shrink-0">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                        stroke-linejoin="round">
                                        <path
                                            d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z">
                                        </path>
                                        <polyline points="22,6 12,13 2,6"></polyline>
                                    </svg>
                                </div>
                                <div>
                                    <h3 class="font-bold text-gray-900 mb-1">Email</h3>
                                    <p class="text-gray-600">{{ contactEmail }}</p>
                                </div>
                            </div>
                            <div
                                class="flex items-start gap-4 p-4 rounded-2xl bg-gray-50 hover:bg-emerald-50 transition-colors">
                                <div
                                    class="w-12 h-12 rounded-xl bg-emerald-100 flex items-center justify-center text-emerald-600 shrink-0">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                        stroke-linejoin="round">
                                        <circle cx="12" cy="12" r="10"></circle>
                                        <polyline points="12 6 12 12 16 14"></polyline>
                                    </svg>
                                </div>
                                <div>
                                    <h3 class="font-bold text-gray-900 mb-1">Jam Operasional</h3>
                                    <p class="text-gray-600">Senin - Jumat: 08:00 - 16:00 WIB</p>
                                    <p class="text-gray-600">Sabtu: 08:00 - 12:00 WIB</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Contact Form -->
                    <div>
                        <h2 class="text-2xl font-bold text-gray-900 mb-8">Kirim Pesan</h2>
                        <form class="space-y-6" @submit.prevent="submitForm">
                            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Nama Lengkap</label>
                                    <input type="text" v-model="form.name" required
                                        class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition-all"
                                        placeholder="Masukkan nama Anda">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">No. Telepon</label>
                                    <input type="tel" v-model="form.phone"
                                        class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition-all"
                                        placeholder="08xx-xxxx-xxxx">
                                </div>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-2">Email</label>
                                <input type="email" v-model="form.email" required
                                    class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition-all"
                                    placeholder="email@contoh.com">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-2">Kategori</label>
                                <select v-model="form.category"
                                    class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition-all bg-white">
                                    <option value="">Pilih Kategori</option>
                                    <option value="informasi">Permintaan Informasi</option>
                                    <option value="saran">Saran & Masukan</option>
                                    <option value="pengaduan">Pengaduan</option>
                                    <option value="lainnya">Lainnya</option>
                                </select>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-2">Pesan</label>
                                <textarea v-model="form.message" required rows="5"
                                    class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition-all resize-none"
                                    placeholder="Tuliskan pesan Anda..."></textarea>
                            </div>
                            <button type="submit" :disabled="loading"
                                class="w-full py-4 bg-emerald-600 text-white rounded-xl font-bold hover:bg-emerald-700 transition-colors shadow-lg shadow-emerald-500/20 disabled:bg-emerald-400">
                                {{ loading ? 'Mengirim...' : 'Kirim Pesan' }}
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </section>

        <!-- Success Modal -->
        <Modal v-model:show="showSuccessModal" type="success" title="Pesan Terkirim"
            message="Terima kasih! Pesan Anda telah terkirim dan akan segera kami proses." confirm-text="OK"
            :show-cancel="false" />

        <!-- Error Modal -->
        <Modal v-model:show="showErrorModal" type="danger" title="Gagal Mengirim"
            message="Terjadi kesalahan saat mengirim pesan. Silakan coba lagi." confirm-text="OK"
            :show-cancel="false" />

        <!-- Map Section -->
        <section class="py-16 bg-gray-50">
            <div class="container mx-auto px-4">
                <div class="text-center mb-12">
                    <h2 class="text-3xl font-bold text-gray-900 mb-4">Lokasi Kantor Desa</h2>
                    <p class="text-gray-600">Temukan kami di peta</p>
                </div>
                <div class="aspect-video bg-gray-200 rounded-3xl overflow-hidden">
                    <div class="w-full h-full flex items-center justify-center text-gray-400">
                        <div class="text-center">
                            <svg xmlns="http://www.w3.org/2000/svg" width="64" height="64" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="1" stroke-linecap="round"
                                stroke-linejoin="round" class="mx-auto mb-4">
                                <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path>
                                <circle cx="12" cy="10" r="3"></circle>
                            </svg>
                            <p>Google Maps akan ditampilkan di sini</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </div>
</template>

<script setup lang="ts">
const supabase = useSupabaseClient()
const { data: cachedInfo, fetch: fetchInfo } = useCachedVillageInfo()

useSeoMeta({
    title: 'Kontak - Desa Digital',
    description: 'Hubungi kami untuk informasi, saran, atau pengaduan. Temukan alamat, telepon, dan jam operasional kantor desa.'
})

const loading = ref(false)
const showSuccessModal = ref(false)
const showErrorModal = ref(false)
const villageInfo = ref<Record<string, string>>({})

onMounted(async () => {
    const info = await fetchInfo()
    villageInfo.value = info || {}
})

// Contact info from DB with fallbacks
const contactAlamat = computed(() => {
    const info = villageInfo.value
    if (info.alamat) return info.alamat
    const parts = [info.nama_desa, info.kecamatan, info.kabupaten, info.provinsi, info.kode_pos].filter(Boolean)
    return parts.length > 0 ? parts.join(', ') : 'Jl. Raya Desa No. 1, Kecamatan Contoh'
})
const contactTelepon = computed(() => villageInfo.value.telepon || '(021) 1234-5678')
const contactEmail = computed(() => villageInfo.value.email || 'info@desadigital.desa.id')

const form = reactive({
    name: '',
    phone: '',
    email: '',
    category: '',
    message: ''
})

const submitForm = async () => {
    loading.value = true

    try {
        const { error } = await supabase
            .from('desaweb_pesan_kontak')
            .insert([{
                nama: form.name,
                email: form.email,
                subjek: form.category ? `[${form.category.toUpperCase()}] Pesan dari ${form.name}` : `Pesan dari ${form.name}`,
                pesan: form.message,
                is_read: false
            }] as any)

        if (error) throw error

        // Reset form on success
        form.name = ''
        form.phone = ''
        form.email = ''
        form.category = ''
        form.message = ''

        showSuccessModal.value = true
    } catch (err) {
        console.error('Error submitting form:', err)
        showErrorModal.value = true
    }

    loading.value = false
}
</script>
