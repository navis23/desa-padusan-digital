<template>
    <div>
        <!-- Header -->
        <div class="mb-8">
            <h1 class="text-2xl lg:text-3xl font-bold text-slate-800">Kotak Masuk</h1>
            <p class="text-slate-500 mt-1">Pesan dan pertanyaan dari warga desa</p>
        </div>

        <!-- Inbox -->
        <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden">
            <div v-if="loading" class="p-12 text-center">
                <div
                    class="w-10 h-10 border-4 border-slate-200 border-t-emerald-500 rounded-full animate-spin mx-auto mb-4">
                </div>
                <p class="text-slate-500">Memuat pesan...</p>
            </div>
            <div v-else-if="!items.length" class="p-12 text-center">
                <div class="w-20 h-20 bg-slate-100 rounded-full flex items-center justify-center mx-auto mb-4">
                    <svg xmlns="http://www.w3.org/2000/svg" width="36" height="36" viewBox="0 0 24 24" fill="none"
                        stroke="currentColor" stroke-width="1.5" class="text-slate-400">
                        <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path>
                        <polyline points="22,6 12,13 2,6"></polyline>
                    </svg>
                </div>
                <p class="font-semibold text-slate-700 mb-1">Kotak masuk kosong</p>
                <p class="text-slate-500">Belum ada pesan dari warga</p>
            </div>
            <div v-else class="divide-y divide-slate-100">
                <div v-for="item in items" :key="item.id" :class="[
                    'p-5 cursor-pointer transition-colors',
                    item.is_read ? 'hover:bg-slate-50' : 'bg-emerald-50/50 hover:bg-emerald-50'
                ]" @click="openMessage(item)">
                    <div class="flex items-start gap-4">
                        <div :class="[
                            'w-12 h-12 rounded-full flex items-center justify-center text-white font-bold flex-shrink-0 shadow-lg',
                            item.is_read ? 'bg-slate-400' : 'bg-linear-to-br from-emerald-400 to-teal-500'
                        ]">
                            {{ item.nama?.charAt(0)?.toUpperCase() || 'W' }}
                        </div>
                        <div class="flex-1 min-w-0">
                            <div class="flex items-center gap-2 mb-1">
                                <span class="font-semibold text-slate-800">{{ item.nama }}</span>
                                <span v-if="!item.is_read"
                                    class="w-2.5 h-2.5 bg-emerald-500 rounded-full animate-pulse"></span>
                            </div>
                            <div class="text-sm font-medium text-slate-700 mb-1">{{ item.subjek || 'Tanpa Subjek' }}
                            </div>
                            <div class="text-sm text-slate-500 truncate">{{ item.pesan }}</div>
                        </div>
                        <div class="text-xs text-slate-400 font-medium flex-shrink-0">{{ formatDate(item.created_at) }}
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Message Modal -->
        <Teleport to="body">
            <div v-if="selectedMessage" class="fixed inset-0 z-50 flex items-center justify-center p-4">
                <div class="absolute inset-0 bg-slate-900/50 backdrop-blur-sm" @click="selectedMessage = null"></div>
                <div
                    class="relative bg-white rounded-2xl w-full max-w-lg max-h-[85vh] overflow-hidden shadow-2xl flex flex-col">
                    <div class="flex items-center justify-between p-5 border-b border-slate-100 flex-shrink-0">
                        <h2 class="text-lg font-bold text-slate-800">Detail Pesan</h2>
                        <button @click="selectedMessage = null" class="p-2 hover:bg-slate-100 rounded-xl transition">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" class="text-slate-500">
                                <line x1="18" y1="6" x2="6" y2="18"></line>
                                <line x1="6" y1="6" x2="18" y2="18"></line>
                            </svg>
                        </button>
                    </div>
                    <div class="p-6 space-y-5 overflow-y-auto flex-1">
                        <!-- Sender Info -->
                        <div class="flex items-center gap-4">
                            <div
                                class="w-14 h-14 bg-linear-to-br from-emerald-400 to-teal-500 rounded-full flex items-center justify-center text-white text-xl font-bold shadow-lg">
                                {{ selectedMessage.nama?.charAt(0)?.toUpperCase() || 'W' }}
                            </div>
                            <div>
                                <div class="font-bold text-slate-800 text-lg">{{ selectedMessage.nama }}</div>
                                <div class="text-sm text-slate-500">{{ formatFullDate(selectedMessage.created_at) }}
                                </div>
                            </div>
                        </div>

                        <!-- Contact Info -->
                        <div class="grid grid-cols-2 gap-4 p-4 bg-slate-50 rounded-xl">
                            <div>
                                <div class="text-xs font-medium text-slate-500 uppercase tracking-wider mb-1">Email
                                </div>
                                <a :href="`mailto:${selectedMessage.email}`"
                                    class="text-emerald-600 hover:text-emerald-700 font-medium text-sm break-all">{{
                                        selectedMessage.email }}</a>
                            </div>
                            <div>
                                <div class="text-xs font-medium text-slate-500 uppercase tracking-wider mb-1">Telepon
                                </div>
                                <div class="text-slate-800 font-medium text-sm">{{ selectedMessage.telepon || '-' }}
                                </div>
                            </div>
                        </div>

                        <!-- Subject -->
                        <div>
                            <div class="text-xs font-medium text-slate-500 uppercase tracking-wider mb-2">Subjek</div>
                            <div class="font-semibold text-slate-800">{{ selectedMessage.subjek || 'Tanpa Subjek' }}
                            </div>
                        </div>

                        <!-- Message -->
                        <div>
                            <div class="text-xs font-medium text-slate-500 uppercase tracking-wider mb-2">Isi Pesan
                            </div>
                            <div class="text-slate-700 whitespace-pre-wrap bg-slate-50 p-4 rounded-xl leading-relaxed">
                                {{ selectedMessage.pesan }}</div>
                        </div>
                    </div>
                    <div class="border-t border-slate-100 p-5 flex gap-3 flex-shrink-0 bg-slate-50">
                        <a :href="`mailto:${selectedMessage.email}?subject=Re: ${selectedMessage.subjek || 'Pesan Anda'}`"
                            class="flex-1 inline-flex items-center justify-center gap-2 bg-linear-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 text-white py-3.5 rounded-xl font-semibold transition">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z">
                                </path>
                                <polyline points="22,6 12,13 2,6"></polyline>
                            </svg>
                            Balas via Email
                        </a>
                        <button @click="deleteMessage(selectedMessage.id)"
                            class="px-5 py-3.5 text-red-600 hover:bg-red-50 rounded-xl font-semibold transition">
                            Hapus
                        </button>
                    </div>
                </div>
            </div>
        </Teleport>

        <!-- Delete Confirmation Modal -->
        <Modal v-model:show="showDeleteModal" type="danger" title="Hapus Pesan"
            message="Apakah Anda yakin ingin menghapus pesan ini? Tindakan ini tidak dapat dibatalkan."
            confirm-text="Hapus" cancel-text="Batal" @confirm="confirmDeleteMessage" />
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
const selectedMessage = ref<any>(null)
const showDeleteModal = ref(false)
const deleteTargetId = ref<string | null>(null)

const fetchData = async () => {
    loading.value = true
    const { data } = await supabase
        .from('desaweb_pesan_kontak')
        .select('*')
        .order('created_at', { ascending: false })
    items.value = data || []
    loading.value = false
}

const openMessage = async (item: any) => {
    selectedMessage.value = item

    if (!item.is_read) {
        // @ts-expect-error Supabase types not generated
        await supabase.from('desaweb_pesan_kontak').update({ is_read: true } as any).eq('id', item.id)
        item.is_read = true
    }
}

const deleteMessage = (id: string) => {
    deleteTargetId.value = id
    showDeleteModal.value = true
}

const confirmDeleteMessage = async () => {
    if (!deleteTargetId.value) return
    await supabase.from('desaweb_pesan_kontak').delete().eq('id', deleteTargetId.value)
    if (selectedMessage.value?.id === deleteTargetId.value) {
        selectedMessage.value = null
    }
    deleteTargetId.value = null
    await fetchData()
}

const formatDate = (dateString: string) => {
    const date = new Date(dateString)
    const now = new Date()
    const diff = now.getTime() - date.getTime()
    const days = Math.floor(diff / (1000 * 60 * 60 * 24))

    if (days === 0) return 'Hari ini'
    if (days === 1) return 'Kemarin'
    if (days < 7) return `${days} hari lalu`
    return date.toLocaleDateString('id-ID', { day: 'numeric', month: 'short' })
}

const formatFullDate = (dateString: string) => {
    return new Date(dateString).toLocaleDateString('id-ID', {
        weekday: 'long',
        day: 'numeric',
        month: 'long',
        year: 'numeric',
        hour: '2-digit',
        minute: '2-digit'
    })
}

onMounted(fetchData)
</script>
