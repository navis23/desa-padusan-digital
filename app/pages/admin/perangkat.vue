<template>
    <div>
        <!-- Header -->
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-8">
            <div>
                <h1 class="text-2xl lg:text-3xl font-bold text-slate-800">Aparatur Desa</h1>
                <p class="text-slate-500 mt-1">Kelola data perangkat dan pejabat desa</p>
            </div>
            <button @click="openModal()"
                class="inline-flex items-center justify-center gap-2 bg-linear-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 text-white px-5 py-3 rounded-xl font-semibold shadow-lg shadow-emerald-500/25 transition-all hover:-translate-y-0.5">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                    stroke="currentColor" stroke-width="2.5">
                    <line x1="12" y1="5" x2="12" y2="19"></line>
                    <line x1="5" y1="12" x2="19" y2="12"></line>
                </svg>
                Tambah Aparatur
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
                    <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                    <circle cx="9" cy="7" r="4"></circle>
                </svg>
            </div>
            <p class="font-semibold text-slate-700 mb-1">Belum ada data aparatur</p>
            <p class="text-slate-500">Mulai dengan menambahkan perangkat desa</p>
        </div>
        <div v-else class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
            <div v-for="item in items" :key="item.id"
                class="bg-white rounded-2xl border border-slate-100 shadow-sm p-5 group hover:shadow-lg transition-all hover:-translate-y-1">
                <div class="flex items-start gap-4">
                    <div
                        class="w-16 h-16 bg-linear-to-br from-emerald-400 to-teal-500 rounded-xl flex items-center justify-center text-white text-xl font-bold shadow-lg shadow-emerald-500/25 flex-shrink-0">
                        {{ item.nama?.charAt(0) || 'A' }}
                    </div>
                    <div class="flex-1 min-w-0">
                        <h3 class="font-bold text-slate-800">{{ item.nama }}</h3>
                        <p class="text-sm text-emerald-600 font-medium">{{ item.jabatan }}</p>
                        <p v-if="item.nip" class="text-xs text-slate-500 mt-1">NIP: {{ item.nip }}</p>
                    </div>
                </div>
                <div v-if="item.telepon" class="flex items-center gap-2 mt-4 text-sm text-slate-600">
                    <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none"
                        stroke="currentColor" stroke-width="2" class="text-slate-400">
                        <path
                            d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72">
                        </path>
                    </svg>
                    {{ item.telepon }}
                </div>
                <div class="flex items-center gap-2 pt-4 mt-4 border-t border-slate-100">
                    <button @click="openModal(item)"
                        class="flex-1 flex items-center justify-center gap-2 py-2.5 text-sm font-medium text-emerald-600 hover:bg-emerald-50 rounded-xl transition">
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2">
                            <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                            <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                        </svg>
                        Edit
                    </button>
                    <button @click="deleteItem(item.id)"
                        class="p-2.5 text-slate-400 hover:text-red-600 hover:bg-red-50 rounded-xl transition">
                        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2">
                            <polyline points="3 6 5 6 21 6"></polyline>
                            <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2">
                            </path>
                        </svg>
                    </button>
                </div>
            </div>
        </div>

        <!-- Modal -->
        <Teleport to="body">
            <div v-if="showModal" class="fixed inset-0 z-50 flex items-center justify-center p-4">
                <div class="absolute inset-0 bg-slate-900/50 backdrop-blur-sm" @click="showModal = false"></div>
                <div class="relative bg-white rounded-2xl w-full max-w-md shadow-2xl">
                    <div class="flex items-center justify-between p-5 border-b border-slate-100">
                        <h2 class="text-xl font-bold text-slate-800">{{ editingId ? 'Edit' : 'Tambah' }} Aparatur</h2>
                        <button @click="showModal = false" class="p-2 hover:bg-slate-100 rounded-xl transition">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" class="text-slate-500">
                                <line x1="18" y1="6" x2="6" y2="18"></line>
                                <line x1="6" y1="6" x2="18" y2="18"></line>
                            </svg>
                        </button>
                    </div>
                    <form @submit.prevent="saveItem" class="p-5 space-y-4">
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Nama Lengkap <span
                                    class="text-red-500">*</span></label>
                            <input v-model="form.nama" type="text" required
                                placeholder="Contoh: H. Ahmad Sudrajat, S.Pd"
                                class="w-full px-4 py-3 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Jabatan <span
                                    class="text-red-500">*</span></label>
                            <input v-model="form.jabatan" type="text" required placeholder="Contoh: Kepala Desa"
                                class="w-full px-4 py-3 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                        </div>
                        <div class="grid grid-cols-2 gap-4">
                            <div>
                                <label class="block text-sm font-semibold text-slate-700 mb-2">NIP</label>
                                <input v-model="form.nip" type="text" placeholder="Opsional"
                                    class="w-full px-4 py-3 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                            </div>
                            <div>
                                <label class="block text-sm font-semibold text-slate-700 mb-2">Telepon</label>
                                <input v-model="form.telepon" type="text" placeholder="Opsional"
                                    class="w-full px-4 py-3 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                            </div>
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Urutan Tampil</label>
                            <input v-model.number="form.sort_order" type="number" min="1"
                                class="w-full px-4 py-3 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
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
        <Modal v-model:show="showDeleteModal" type="danger" title="Hapus Aparatur"
            message="Apakah Anda yakin ingin menghapus data aparatur ini? Tindakan ini tidak dapat dibatalkan."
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
    nama: '',
    jabatan: '',
    nip: '',
    telepon: '',
    sort_order: 1
})

const fetchData = async () => {
    loading.value = true
    const { data } = await supabase
        .from('desaweb_perangkat_desa')
        .select('*')
        .order('sort_order')
    items.value = data || []
    loading.value = false
}

const openModal = (item?: any) => {
    if (item) {
        editingId.value = item.id
        form.value = {
            nama: item.nama,
            jabatan: item.jabatan,
            nip: item.nip || '',
            telepon: item.telepon || '',
            sort_order: item.sort_order || 1
        }
    } else {
        editingId.value = null
        form.value = { nama: '', jabatan: '', nip: '', telepon: '', sort_order: items.value.length + 1 }
    }
    showModal.value = true
}

const saveItem = async () => {
    saving.value = true

    if (editingId.value) {
        // @ts-expect-error Supabase types not generated
        await supabase.from('desaweb_perangkat_desa').update(form.value as any).eq('id', editingId.value)
    } else {
        await supabase.from('desaweb_perangkat_desa').insert([form.value] as any)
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
    await supabase.from('desaweb_perangkat_desa').delete().eq('id', deleteTargetId.value)
    deleteTargetId.value = null
    await fetchData()
}

onMounted(fetchData)
</script>
