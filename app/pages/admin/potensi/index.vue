<template>
    <div>
        <!-- Header -->
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-8">
            <div>
                <h1 class="text-2xl lg:text-3xl font-bold text-slate-800">Potensi Desa</h1>
                <p class="text-slate-500 mt-1">Kelola informasi potensi dan unggulan desa</p>
            </div>
            <NuxtLink to="/admin/potensi/baru"
                class="inline-flex items-center justify-center gap-2 bg-linear-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 text-white px-5 py-3 rounded-xl font-semibold shadow-lg shadow-emerald-500/25 transition-all hover:-translate-y-0.5">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                    stroke="currentColor" stroke-width="2.5">
                    <line x1="12" y1="5" x2="12" y2="19"></line>
                    <line x1="5" y1="12" x2="19" y2="12"></line>
                </svg>
                Tambah Potensi
            </NuxtLink>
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
                    <polygon
                        points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2">
                    </polygon>
                </svg>
            </div>
            <p class="font-semibold text-slate-700 mb-1">Belum ada potensi desa</p>
            <p class="text-slate-500 mb-4">Mulai dengan menambahkan potensi pertama</p>
            <NuxtLink to="/admin/potensi/baru" class="text-emerald-600 hover:text-emerald-700 font-medium">Tambah
                Potensi →</NuxtLink>
        </div>
        <div v-else class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
            <div v-for="item in items" :key="item.id"
                class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden group hover:shadow-lg transition-all hover:-translate-y-1">
                <div
                    :class="['h-32 bg-linear-to-br flex items-center justify-center', item.gradient_class || 'from-emerald-400 to-green-600']">
                    <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none"
                        stroke="currentColor" stroke-width="1.5" class="text-white/50">
                        <polygon
                            points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2">
                        </polygon>
                    </svg>
                </div>
                <div class="p-5">
                    <div class="flex items-start justify-between gap-3 mb-3">
                        <div>
                            <h3 class="font-bold text-slate-800 line-clamp-1">{{ item.title }}</h3>
                            <span class="text-sm text-slate-500">{{ item.category }}</span>
                        </div>
                        <span v-if="item.is_featured"
                            class="flex-shrink-0 bg-amber-100 text-amber-700 text-xs font-bold px-2 py-1 rounded-lg">★
                            Featured</span>
                    </div>
                    <p v-if="item.description" class="text-sm text-slate-600 line-clamp-2 mb-4">{{ item.description }}
                    </p>
                    <div class="flex items-center gap-2 pt-3 border-t border-slate-100">
                        <NuxtLink :to="`/admin/potensi/${item.id}`"
                            class="flex-1 flex items-center justify-center gap-2 py-2.5 text-sm font-medium text-emerald-600 hover:bg-emerald-50 rounded-xl transition">
                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                            </svg>
                            Edit
                        </NuxtLink>
                        <button @click="deleteItem(item.id, item.title)"
                            class="p-2.5 text-slate-400 hover:text-red-600 hover:bg-red-50 rounded-xl transition">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
                                <polyline points="3 6 5 6 21 6"></polyline>
                                <path
                                    d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2">
                                </path>
                            </svg>
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Delete Confirmation Modal -->
        <Modal v-model:show="showDeleteModal" type="danger" title="Hapus Potensi"
            :message="`Apakah Anda yakin ingin menghapus potensi '${deleteTargetTitle}'? Tindakan ini tidak dapat dibatalkan.`"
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
const items = ref<any[]>([])
const showDeleteModal = ref(false)
const deleteTargetId = ref<string | null>(null)
const deleteTargetTitle = ref('')

const fetchData = async () => {
    loading.value = true
    const { data } = await supabase
        .from('desaweb_potensi')
        .select('id, title, category, description, gradient_class, is_featured, sort_order')
        .order('sort_order')

    items.value = data || []
    loading.value = false
}

const deleteItem = (id: string, title: string) => {
    deleteTargetId.value = id
    deleteTargetTitle.value = title
    showDeleteModal.value = true
}

const confirmDelete = async () => {
    if (!deleteTargetId.value) return
    await supabase.from('desaweb_potensi').delete().eq('id', deleteTargetId.value)
    deleteTargetId.value = null
    deleteTargetTitle.value = ''
    await fetchData()
}

onMounted(fetchData)
</script>
