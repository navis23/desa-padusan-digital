<template>
    <div>
        <!-- Header -->
        <div class="flex items-center gap-4 mb-6">
            <NuxtLink to="/admin/potensi" class="p-2 hover:bg-gray-100 rounded-lg transition">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                    stroke="currentColor" stroke-width="2">
                    <line x1="19" y1="12" x2="5" y2="12"></line>
                    <polyline points="12 19 5 12 12 5"></polyline>
                </svg>
            </NuxtLink>
            <h1 class="text-2xl font-bold text-gray-900">{{ isNew ? 'Tambah Potensi Baru' : 'Edit Potensi' }}</h1>
        </div>

        <!-- Form -->
        <form @submit.prevent="saveData" class="space-y-6">
            <div class="bg-white rounded-2xl border border-gray-100 p-6 space-y-5">
                <!-- Title -->
                <div>
                    <label class="block text-sm font-semibold text-gray-700 mb-2">Nama Potensi *</label>
                    <input v-model="form.title" type="text" required placeholder="Contoh: Pertanian Padi Organik"
                        class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition">
                </div>

                <!-- Slug -->
                <div>
                    <label class="block text-sm font-semibold text-gray-700 mb-2">Slug (URL) *</label>
                    <input v-model="form.slug" type="text" required placeholder="contoh: pertanian-padi-organik"
                        class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition">
                </div>

                <!-- Category -->
                <div>
                    <label class="block text-sm font-semibold text-gray-700 mb-2">Kategori *</label>
                    <select v-model="form.category" required
                        class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition">
                        <option value="">Pilih kategori...</option>
                        <option value="Pertanian">Pertanian</option>
                        <option value="Pariwisata">Pariwisata</option>
                        <option value="UMKM">UMKM</option>
                        <option value="Perkebunan">Perkebunan</option>
                        <option value="Peternakan">Peternakan</option>
                        <option value="Budaya">Budaya</option>
                    </select>
                </div>

                <!-- Gradient -->
                <div>
                    <label class="block text-sm font-semibold text-gray-700 mb-2">Warna Tema</label>
                    <div class="grid grid-cols-3 sm:grid-cols-6 gap-3">
                        <button v-for="gradient in gradients" :key="gradient.class" type="button"
                            @click="form.gradient_class = gradient.class" :class="[
                                'w-full h-16 rounded-xl bg-linear-to-br transition-all',
                                gradient.class,
                                form.gradient_class === gradient.class ? 'ring-4 ring-gray-900 ring-offset-2' : ''
                            ]"></button>
                    </div>
                </div>

                <!-- Description -->
                <div>
                    <label class="block text-sm font-semibold text-gray-700 mb-2">Deskripsi Singkat</label>
                    <textarea v-model="form.description" rows="2" placeholder="Deskripsi singkat potensi desa..."
                        class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition resize-none"></textarea>
                </div>

                <!-- Content -->
                <div>
                    <label class="block text-sm font-semibold text-gray-700 mb-2">Konten Detail</label>
                    <textarea v-model="form.content" rows="8" placeholder="Tulis konten detail di sini..."
                        class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition resize-none font-mono text-sm"></textarea>
                </div>

                <!-- Stats -->
                <div>
                    <label class="block text-sm font-semibold text-gray-700 mb-2">Statistik (isi sesuai
                        kebutuhan)</label>
                    <div class="grid grid-cols-2 gap-3">
                        <input v-model="statsInput.luas" type="text" placeholder="Luas (contoh: 450 Ha)"
                            class="px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition">
                        <input v-model="statsInput.produksi" type="text" placeholder="Produksi (contoh: 1.800 Ton)"
                            class="px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition">
                        <input v-model="statsInput.petani" type="text" placeholder="Jumlah Petani/Pengrajin"
                            class="px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition">
                        <input v-model="statsInput.kelompok_tani" type="text" placeholder="Jumlah Kelompok/Usaha"
                            class="px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition">
                    </div>
                </div>

                <!-- Tags -->
                <div>
                    <label class="block text-sm font-semibold text-gray-700 mb-2">Tags</label>
                    <input v-model="tagsInput" type="text" placeholder="Contoh: Organik, Padi, Ekspor"
                        class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 outline-none transition">
                </div>

                <!-- Featured -->
                <div class="flex items-center gap-3">
                    <input v-model="form.is_featured" type="checkbox" id="featured"
                        class="w-5 h-5 rounded border-gray-300 text-emerald-600 focus:ring-emerald-500">
                    <label for="featured" class="text-sm font-medium text-gray-700">Tampilkan di Halaman Utama</label>
                </div>
            </div>

            <!-- Actions -->
            <div class="flex items-center gap-3">
                <button type="submit" :disabled="saving"
                    class="bg-emerald-600 hover:bg-emerald-700 disabled:bg-emerald-400 text-white px-6 py-3 rounded-xl font-medium transition">
                    {{ saving ? 'Menyimpan...' : 'Simpan' }}
                </button>
                <NuxtLink to="/admin/potensi"
                    class="px-6 py-3 text-gray-600 hover:text-gray-900 font-medium transition">
                    Batal
                </NuxtLink>
            </div>
        </form>

        <!-- Error Modal -->
        <Modal v-model:show="showErrorModal" type="danger" title="Gagal Menyimpan"
            message="Terjadi kesalahan saat menyimpan potensi. Silakan coba lagi." confirm-text="OK"
            :show-cancel="false" />
    </div>
</template>

<script setup lang="ts">
definePageMeta({
    layout: 'admin',
    middleware: 'auth'
})

const route = useRoute()
const router = useRouter()
const supabase = useSupabaseClient()

const isNew = computed(() => route.params.id === 'baru')
const saving = ref(false)
const showErrorModal = ref(false)
const tagsInput = ref('')
const statsInput = ref({
    luas: '',
    produksi: '',
    petani: '',
    kelompok_tani: ''
})

const gradients = [
    { class: 'from-emerald-400 to-green-600' },
    { class: 'from-blue-400 to-cyan-600' },
    { class: 'from-amber-400 to-orange-600' },
    { class: 'from-purple-400 to-pink-600' },
    { class: 'from-red-400 to-rose-600' },
    { class: 'from-yellow-600 to-amber-800' },
]

const form = ref({
    title: '',
    slug: '',
    category: '',
    description: '',
    content: '',
    gradient_class: 'from-emerald-400 to-green-600',
    is_featured: false
})

watch(() => form.value.title, (newTitle) => {
    if (isNew.value && newTitle) {
        form.value.slug = newTitle
            .toLowerCase()
            .replace(/[^a-z0-9\s-]/g, '')
            .replace(/\s+/g, '-')
            .substring(0, 100)
    }
})

onMounted(async () => {
    if (!isNew.value) {
        const { data } = await supabase
            .from('desaweb_potensi')
            .select('*')
            .eq('id', route.params.id as string)
            .single()

        if (data) {
            const item = data as any
            form.value = {
                title: item.title,
                slug: item.slug,
                category: item.category,
                description: item.description || '',
                content: item.content || '',
                gradient_class: item.gradient_class,
                is_featured: item.is_featured
            }
            tagsInput.value = item.tags?.join(', ') || ''
            if (item.stats) {
                statsInput.value = {
                    luas: item.stats.luas || '',
                    produksi: item.stats.produksi || '',
                    petani: item.stats.petani || '',
                    kelompok_tani: item.stats.kelompok_tani || ''
                }
            }
        }
    }
})

const saveData = async () => {
    saving.value = true

    const stats: Record<string, string> = {}
    if (statsInput.value.luas) stats.luas = statsInput.value.luas
    if (statsInput.value.produksi) stats.produksi = statsInput.value.produksi
    if (statsInput.value.petani) stats.petani = statsInput.value.petani
    if (statsInput.value.kelompok_tani) stats.kelompok_tani = statsInput.value.kelompok_tani

    const payload = {
        ...form.value,
        tags: tagsInput.value.split(',').map(t => t.trim()).filter(Boolean),
        stats: Object.keys(stats).length ? stats : null
    }

    try {
        if (isNew.value) {
            await supabase.from('desaweb_potensi').insert([payload] as any)
        } else {
            // @ts-expect-error Supabase types not generated
            await supabase.from('desaweb_potensi').update(payload as any).eq('id', route.params.id as string)
        }
        router.push('/admin/potensi')
    } catch (error) {
        showErrorModal.value = true
    }

    saving.value = false
}
</script>
