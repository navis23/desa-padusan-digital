<template>
    <div>
        <!-- Header -->
        <div class="flex items-center gap-4 mb-8">
            <NuxtLink to="/admin/berita"
                class="p-2.5 hover:bg-slate-100 rounded-xl transition text-slate-500 hover:text-slate-700">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                    stroke="currentColor" stroke-width="2">
                    <line x1="19" y1="12" x2="5" y2="12"></line>
                    <polyline points="12 19 5 12 12 5"></polyline>
                </svg>
            </NuxtLink>
            <div>
                <h1 class="text-2xl lg:text-3xl font-bold text-slate-800">{{ pageTitle }}</h1>
                <p class="text-slate-500 mt-1">{{ pageDescription }}</p>
            </div>
        </div>

        <!-- Form -->
        <form @submit.prevent="saveData" class="space-y-6">
            <!-- Main Content Card -->
            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm">
                <div class="p-5 border-b border-slate-100">
                    <h2 class="font-bold text-slate-800">Konten Berita</h2>
                </div>
                <div class="p-5 lg:p-6 space-y-5">
                    <!-- Title -->
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Judul Berita <span
                                class="text-red-500">*</span></label>
                        <input v-model="form.title" type="text" required
                            placeholder="Contoh: Musyawarah Perencanaan Pembangunan Desa"
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition text-slate-800 placeholder:text-slate-400">
                    </div>

                    <!-- Slug & Category -->
                    <div class="grid grid-cols-1 lg:grid-cols-2 gap-5">
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Slug (URL) <span
                                    class="text-red-500">*</span></label>
                            <div class="flex">
                                <span
                                    class="inline-flex items-center px-4 bg-slate-100 text-slate-500 text-sm font-medium rounded-l-xl border border-r-0 border-slate-200">/berita/</span>
                                <input v-model="form.slug" type="text" required placeholder="musrenbangdes-2027"
                                    class="flex-1 px-4 py-3.5 rounded-r-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                            </div>
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-slate-700 mb-2">Kategori <span
                                    class="text-red-500">*</span></label>
                            <select v-model="form.category" required
                                class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition bg-white">
                                <option value="">Pilih kategori...</option>
                                <option value="Pembangunan">Pembangunan</option>
                                <option value="Sosial">Sosial</option>
                                <option value="Kesehatan">Kesehatan</option>
                                <option value="Kegiatan">Kegiatan</option>
                                <option value="Pengumuman">Pengumuman</option>
                            </select>
                        </div>
                    </div>

                    <!-- Excerpt -->
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Ringkasan</label>
                        <textarea v-model="form.excerpt" rows="2"
                            placeholder="Ringkasan singkat yang muncul di halaman daftar berita..."
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition resize-none"></textarea>
                    </div>

                    <!-- Content -->
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Isi Berita <span
                                class="text-red-500">*</span></label>
                        <textarea v-model="form.content" rows="12" required placeholder="Tulis isi berita di sini..."
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition resize-none font-mono text-sm leading-relaxed"></textarea>
                    </div>
                </div>
            </div>

            <!-- Settings Card -->
            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm">
                <div class="p-5 border-b border-slate-100">
                    <h2 class="font-bold text-slate-800">Pengaturan</h2>
                </div>
                <div class="p-5 lg:p-6 space-y-5">
                    <!-- Tags -->
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Tags</label>
                        <input v-model="tagsInput" type="text" placeholder="Contoh: Musrenbang, Pembangunan, Desa"
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition">
                        <p class="text-xs text-slate-500 mt-2">Pisahkan dengan koma untuk beberapa tag</p>
                    </div>

                    <!-- Published Toggle -->
                    <div class="flex items-center justify-between p-4 bg-slate-50 rounded-xl">
                        <div>
                            <div class="font-semibold text-slate-800">Status Publikasi</div>
                            <div class="text-sm text-slate-500">Berita akan ditampilkan di website jika dipublikasikan
                            </div>
                        </div>
                        <label class="relative inline-flex items-center cursor-pointer">
                            <input v-model="form.is_published" type="checkbox" class="sr-only peer">
                            <div
                                class="w-14 h-7 bg-slate-300 rounded-full peer peer-checked:bg-emerald-500 transition-colors after:absolute after:top-0.5 after:left-0.5 after:bg-white after:rounded-full after:h-6 after:w-6 after:transition-all peer-checked:after:translate-x-7 after:shadow-md">
                            </div>
                        </label>
                    </div>
                </div>
            </div>

            <!-- Actions -->
            <div class="flex flex-col sm:flex-row items-center gap-3 pt-2">
                <button type="submit" :disabled="saving"
                    class="w-full sm:w-auto inline-flex items-center justify-center gap-2 bg-linear-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 disabled:from-emerald-400 disabled:to-teal-400 text-white px-8 py-3.5 rounded-xl font-semibold shadow-lg shadow-emerald-500/25 transition-all hover:-translate-y-0.5 disabled:hover:translate-y-0">
                    <svg v-if="saving" class="animate-spin w-5 h-5" xmlns="http://www.w3.org/2000/svg" fill="none"
                        viewBox="0 0 24 24">
                        <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4">
                        </circle>
                        <path class="opacity-75" fill="currentColor"
                            d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z">
                        </path>
                    </svg>
                    {{ submitButtonText }}
                </button>
                <NuxtLink to="/admin/berita"
                    class="w-full sm:w-auto px-8 py-3.5 text-slate-600 hover:text-slate-800 hover:bg-slate-100 font-semibold rounded-xl transition text-center">
                    Batal
                </NuxtLink>
            </div>
        </form>

        <!-- Error Modal -->
        <Modal v-model:show="showErrorModal" type="danger" title="Gagal Menyimpan"
            message="Terjadi kesalahan saat menyimpan berita. Silakan coba lagi." confirm-text="OK"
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
const showErrorModal = ref(false)
const saving = ref(false)
const tagsInput = ref('')

const pageTitle = computed(() => isNew.value ? 'Tulis Berita Baru' : 'Edit Berita')
const pageDescription = computed(() => isNew.value ? 'Buat artikel berita untuk website desa' : 'Perbarui konten artikel berita')
const submitButtonText = computed(() => {
    if (saving.value) return 'Menyimpan...'
    return isNew.value ? 'Publikasikan Berita' : 'Simpan Perubahan'
})

const form = ref({
    title: '',
    slug: '',
    category: '',
    excerpt: '',
    content: '',
    is_published: false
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
            .from('desaweb_berita')
            .select('*')
            .eq('id', route.params.id as string)
            .single()

        if (data) {
            const item = data as any
            form.value = {
                title: item.title,
                slug: item.slug,
                category: item.category,
                excerpt: item.excerpt || '',
                content: item.content,
                is_published: item.is_published
            }
            tagsInput.value = item.tags?.join(', ') || ''
        }
    }
})

const saveData = async () => {
    saving.value = true

    const payload = {
        ...form.value,
        tags: tagsInput.value.split(',').map(t => t.trim()).filter(Boolean),
        published_at: form.value.is_published ? new Date().toISOString() : null,
        author: 'Admin Desa',
        author_role: 'Pengelola Website'
    }

    try {
        if (isNew.value) {
            await supabase.from('desaweb_berita').insert([payload] as any)
        } else {
            // @ts-expect-error Supabase types not generated
            await supabase.from('desaweb_berita').update(payload as any).eq('id', route.params.id as string)
        }
        router.push('/admin/berita')
    } catch (error) {
        showErrorModal.value = true
    }

    saving.value = false
}
</script>
