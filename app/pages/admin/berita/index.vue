<template>
    <div>
        <!-- Header -->
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-8">
            <div>
                <h1 class="text-2xl lg:text-3xl font-bold text-slate-800">Kelola Berita</h1>
                <p class="text-slate-500 mt-1">Buat dan kelola artikel berita desa</p>
            </div>
            <NuxtLink to="/admin/berita/baru"
                class="inline-flex items-center justify-center gap-2 bg-linear-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 text-white px-5 py-3 rounded-xl font-semibold shadow-lg shadow-emerald-500/25 transition-all hover:-translate-y-0.5">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                    stroke="currentColor" stroke-width="2.5">
                    <line x1="12" y1="5" x2="12" y2="19"></line>
                    <line x1="5" y1="12" x2="19" y2="12"></line>
                </svg>
                Tulis Berita
            </NuxtLink>
        </div>

        <!-- Table -->
        <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden">
            <div v-if="loading" class="p-12 text-center">
                <div
                    class="w-10 h-10 border-4 border-slate-200 border-t-emerald-500 rounded-full animate-spin mx-auto mb-4">
                </div>
                <p class="text-slate-500">Memuat data...</p>
            </div>
            <div v-else-if="!items.length" class="p-12 text-center">
                <div class="w-20 h-20 bg-slate-100 rounded-full flex items-center justify-center mx-auto mb-4">
                    <svg xmlns="http://www.w3.org/2000/svg" width="36" height="36" viewBox="0 0 24 24" fill="none"
                        stroke="currentColor" stroke-width="1.5" class="text-slate-400">
                        <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                        <polyline points="14 2 14 8 20 8"></polyline>
                    </svg>
                </div>
                <p class="font-semibold text-slate-700 mb-1">Belum ada berita</p>
                <p class="text-slate-500 mb-4">Mulai dengan menulis berita pertama Anda</p>
                <NuxtLink to="/admin/berita/baru" class="text-emerald-600 hover:text-emerald-700 font-medium">Tulis
                    Berita →</NuxtLink>
            </div>
            <table v-else class="w-full">
                <thead>
                    <tr class="bg-slate-50 border-b border-slate-100">
                        <th class="text-left px-5 py-4 text-xs font-bold text-slate-500 uppercase tracking-wider">Judul
                            Berita</th>
                        <th
                            class="text-left px-5 py-4 text-xs font-bold text-slate-500 uppercase tracking-wider hidden md:table-cell">
                            Kategori</th>
                        <th
                            class="text-center px-5 py-4 text-xs font-bold text-slate-500 uppercase tracking-wider hidden lg:table-cell">
                            Status</th>
                        <th
                            class="text-center px-5 py-4 text-xs font-bold text-slate-500 uppercase tracking-wider hidden md:table-cell">
                            Views</th>
                        <th class="text-right px-5 py-4 text-xs font-bold text-slate-500 uppercase tracking-wider">Aksi
                        </th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100">
                    <tr v-for="item in items" :key="item.id" class="hover:bg-slate-50 transition">
                        <td class="px-5 py-4">
                            <div class="font-medium text-slate-800 line-clamp-1 max-w-xs">{{ item.title }}</div>
                            <div class="text-sm text-slate-500 md:hidden mt-0.5">{{ item.category }}</div>
                        </td>
                        <td class="px-5 py-4 hidden md:table-cell">
                            <span
                                class="inline-flex px-3 py-1.5 rounded-lg text-xs font-semibold bg-slate-100 text-slate-700">{{
                                    item.category }}</span>
                        </td>
                        <td class="px-5 py-4 hidden lg:table-cell text-center">
                            <span :class="[
                                'inline-flex px-3 py-1.5 rounded-lg text-xs font-semibold',
                                item.is_published ? 'bg-emerald-100 text-emerald-700' : 'bg-amber-100 text-amber-700'
                            ]">
                                {{ item.is_published ? '● Tayang' : '○ Draft' }}
                            </span>
                        </td>
                        <td class="px-5 py-4 hidden md:table-cell text-center">
                            <span class="text-slate-600 font-medium">{{ item.views?.toLocaleString() || 0 }}</span>
                        </td>
                        <td class="px-5 py-4 text-right">
                            <div class="flex items-center justify-end gap-1">
                                <NuxtLink :to="`/admin/berita/${item.id}`"
                                    class="p-2.5 text-slate-500 hover:text-emerald-600 hover:bg-emerald-50 rounded-xl transition"
                                    title="Edit">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2">
                                        <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                        <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                                    </svg>
                                </NuxtLink>
                                <button @click="deleteItem(item.id, item.title)"
                                    class="p-2.5 text-slate-500 hover:text-red-600 hover:bg-red-50 rounded-xl transition"
                                    title="Hapus">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2">
                                        <polyline points="3 6 5 6 21 6"></polyline>
                                        <path
                                            d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2">
                                        </path>
                                    </svg>
                                </button>
                            </div>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>

        <!-- Delete Confirmation Modal -->
        <Modal v-model:show="showDeleteModal" type="danger" title="Hapus Berita"
            :message="`Apakah Anda yakin ingin menghapus berita '${deleteTargetTitle}'? Tindakan ini tidak dapat dibatalkan.`"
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
        .from('desaweb_berita')
        .select('id, title, category, is_published, views, created_at')
        .order('created_at', { ascending: false })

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
    await supabase.from('desaweb_berita').delete().eq('id', deleteTargetId.value)
    deleteTargetId.value = null
    deleteTargetTitle.value = ''
    await fetchData()
}

onMounted(fetchData)
</script>
