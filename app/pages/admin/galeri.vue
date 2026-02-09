<template>
    <div>
        <!-- Header -->
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-8">
            <div>
                <h1 class="text-2xl lg:text-3xl font-bold text-slate-800">Galeri Foto</h1>
                <p class="text-slate-500 mt-1">Kelola foto dokumentasi kegiatan desa</p>
            </div>
            <button @click="openModal()"
                class="inline-flex items-center justify-center gap-2 bg-linear-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 text-white px-5 py-3 rounded-xl font-semibold shadow-lg shadow-emerald-500/25 transition-all hover:-translate-y-0.5">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                    stroke="currentColor" stroke-width="2.5">
                    <line x1="12" y1="5" x2="12" y2="19"></line>
                    <line x1="5" y1="12" x2="19" y2="12"></line>
                </svg>
                Tambah Foto
            </button>
        </div>

        <!-- Grid -->
        <div v-if="loading" class="flex items-center justify-center py-20">
            <div class="text-center">
                <div
                    class="w-10 h-10 border-4 border-slate-200 border-t-emerald-500 rounded-full animate-spin mx-auto mb-4">
                </div>
                <p class="text-slate-500">Memuat data...</p>
            </div>
        </div>
        <div v-else-if="!items.length" class="bg-white rounded-2xl border border-slate-100 p-12 text-center">
            <div class="w-20 h-20 bg-slate-100 rounded-full flex items-center justify-center mx-auto mb-4">
                <svg xmlns="http://www.w3.org/2000/svg" width="36" height="36" viewBox="0 0 24 24" fill="none"
                    stroke="currentColor" stroke-width="1.5" class="text-slate-400">
                    <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                    <circle cx="8.5" cy="8.5" r="1.5"></circle>
                    <polyline points="21 15 16 10 5 21"></polyline>
                </svg>
            </div>
            <p class="font-semibold text-slate-700 mb-1">Belum ada foto</p>
            <p class="text-slate-500">Mulai dengan menambahkan foto pertama</p>
        </div>
        <div v-else class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-4">
            <div v-for="item in items" :key="item.id"
                class="group relative aspect-square bg-slate-100 rounded-2xl overflow-hidden shadow-sm hover:shadow-xl transition-all">
                <img v-if="item.image_url" :src="item.image_url" :alt="item.title"
                    class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300">
                <div v-else
                    class="w-full h-full flex items-center justify-center bg-linear-to-br from-emerald-100 to-teal-100">
                    <svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24" fill="none"
                        stroke="currentColor" stroke-width="1" class="text-emerald-300">
                        <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                        <circle cx="8.5" cy="8.5" r="1.5"></circle>
                        <polyline points="21 15 16 10 5 21"></polyline>
                    </svg>
                </div>
                <div
                    class="absolute inset-0 bg-linear-to-t from-slate-900/80 via-slate-900/20 to-transparent opacity-0 group-hover:opacity-100 transition-opacity flex flex-col justify-end p-4">
                    <div class="text-white font-medium truncate mb-1">{{ item.title }}</div>
                    <div class="text-white/70 text-sm">{{ item.category || 'Umum' }}</div>
                    <div class="flex gap-2 mt-3">
                        <button @click="openModal(item)"
                            class="flex-1 flex items-center justify-center gap-1 py-2 bg-white/20 hover:bg-white/30 backdrop-blur-sm rounded-lg text-white text-sm font-medium transition">
                            <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                            </svg>
                            Edit
                        </button>
                        <button @click="deleteItem(item.id)"
                            class="p-2 bg-white/20 hover:bg-red-500 backdrop-blur-sm rounded-lg text-white transition">
                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
                                <polyline points="3 6 5 6 21 6"></polyline>
                                <path
                                    d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2">
                                </path>
                            </svg>
                        </button>
                    </div>
                </div>
                <div v-if="item.is_featured"
                    class="absolute top-3 right-3 bg-amber-500 text-white text-xs font-bold px-2.5 py-1 rounded-lg shadow-lg">
                    ★ Featured
                </div>
            </div>
        </div>

        <!-- Modal -->
        <Teleport to="body">
            <div v-if="showModal" class="fixed inset-0 z-50 flex items-center justify-center p-4">
                <div class="absolute inset-0 bg-slate-900/50 backdrop-blur-sm" @click="showModal = false"></div>
                <div class="relative bg-white rounded-2xl w-full max-w-md shadow-2xl">
                    <div class="flex items-center justify-between p-5 border-b border-slate-100">
                        <h2 class="text-xl font-bold text-slate-800">{{ editingId ? 'Edit' : 'Tambah' }} Foto</h2>
                        <button @click="showModal = false" class="p-2 hover:bg-slate-100 rounded-xl transition">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" class="text-slate-500">
                                <line x1="18" y1="6" x2="6" y2="18"></line>
                                <line x1="6" y1="6" x2="18" y2="18"></line>
                            </svg>
                        </button>
                    </div>
                    <form @submit.prevent="saveItem" class="p-5 space-y-4">
                        <!-- Preview -->
                        <div class="aspect-video bg-slate-100 rounded-xl overflow-hidden">
                            <img v-if="form.image_url" :src="form.image_url" class="w-full h-full object-cover">
                            <div v-else class="w-full h-full flex items-center justify-center text-slate-400">
                                <svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="1">
                                    <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                                    <circle cx="8.5" cy="8.5" r="1.5"></circle>
                                    <polyline points="21 15 16 10 5 21"></polyline>
                                </svg>
                            </div>
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Judul Foto <span
                                    class="text-red-500">*</span></label>
                            <input v-model="form.title" type="text" required
                                placeholder="Contoh: Pembangunan Jalan Desa"
                                class="w-full px-4 py-3 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">URL Gambar <span
                                    class="text-red-500">*</span></label>
                            <input v-model="form.image_url" type="text" required placeholder="https://..."
                                class="w-full px-4 py-3 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                            <p class="text-xs text-slate-500 mt-2">Masukkan URL gambar dari Supabase Storage</p>
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Kategori</label>
                            <select v-model="form.category"
                                class="w-full px-4 py-3 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition bg-white">
                                <option value="">Pilih kategori...</option>
                                <option value="Pertanian">Pertanian</option>
                                <option value="Wisata">Wisata</option>
                                <option value="UMKM">UMKM</option>
                                <option value="Kegiatan">Kegiatan</option>
                                <option value="Pemerintahan">Pemerintahan</option>
                                <option value="Budaya">Budaya</option>
                            </select>
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Deskripsi</label>
                            <textarea v-model="form.description" rows="2" placeholder="Deskripsi singkat foto..."
                                class="w-full px-4 py-3 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition resize-none"></textarea>
                        </div>
                        <div class="flex items-center justify-between p-4 bg-slate-50 rounded-xl">
                            <div>
                                <div class="font-medium text-slate-800">Tampilkan di Homepage</div>
                                <div class="text-sm text-slate-500">Featured di halaman utama</div>
                            </div>
                            <label class="relative inline-flex items-center cursor-pointer">
                                <input v-model="form.is_featured" type="checkbox" class="sr-only peer">
                                <div
                                    class="w-14 h-7 bg-slate-300 rounded-full peer peer-checked:bg-emerald-500 transition-colors after:content-[''] after:absolute after:top-0.5 after:left-0.5 after:bg-white after:rounded-full after:h-6 after:w-6 after:transition-all peer-checked:after:translate-x-7 after:shadow-md">
                                </div>
                            </label>
                        </div>
                        <div class="flex gap-3 pt-4">
                            <button type="submit" :disabled="saving"
                                class="flex-1 inline-flex items-center justify-center gap-2 bg-linear-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 disabled:from-emerald-400 disabled:to-teal-400 text-white py-3.5 rounded-xl font-semibold transition">
                                {{ saving ? 'Menyimpan...' : 'Simpan' }}
                            </button>
                            <button type="button" @click="showModal = false"
                                class="px-6 py-3.5 text-slate-600 hover:bg-slate-100 rounded-xl font-semibold transition">
                                Batal
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </Teleport>
        <!-- Delete Confirmation Modal -->
        <Modal v-model:show="showDeleteModal" type="danger" title="Hapus Foto"
            message="Apakah Anda yakin ingin menghapus foto ini? Tindakan ini tidak dapat dibatalkan."
            confirm-text="Hapus" cancel-text="Batal" @confirm="confirmDelete" />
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
const showModal = ref(false)
const showDeleteModal = ref(false)
const deleteTargetId = ref<string | null>(null)
const editingId = ref<string | null>(null)
const items = ref<any[]>([])

const form = ref({
    title: '',
    image_url: '',
    category: '',
    description: '',
    is_featured: false
})

const fetchData = async () => {
    loading.value = true
    const { data } = await supabase.from('desaweb_galeri').select('*').order('sort_order')
    items.value = data || []
    loading.value = false
}

const openModal = (item?: any) => {
    if (item) {
        editingId.value = item.id
        form.value = {
            title: item.title,
            image_url: item.image_url,
            category: item.category || '',
            description: item.description || '',
            is_featured: item.is_featured
        }
    } else {
        editingId.value = null
        form.value = { title: '', image_url: '', category: '', description: '', is_featured: false }
    }
    showModal.value = true
}

const saveItem = async () => {
    saving.value = true

    if (editingId.value) {
        // @ts-expect-error Supabase types not generated
        await supabase.from('desaweb_galeri').update(form.value as any).eq('id', editingId.value)
    } else {
        await supabase.from('desaweb_galeri').insert([{ ...form.value, sort_order: items.value.length + 1 }] as any)
    }

    showModal.value = false
    saving.value = false
    await fetchData()
}

const deleteItem = (id: string) => {
    deleteTargetId.value = id
    showDeleteModal.value = true
}

const confirmDelete = async () => {
    if (!deleteTargetId.value) return
    await supabase.from('desaweb_galeri').delete().eq('id', deleteTargetId.value)
    deleteTargetId.value = null
    await fetchData()
}

onMounted(fetchData)
</script>
