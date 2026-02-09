<template>
    <div>
        <!-- Header -->
        <div class="mb-8">
            <h1 class="text-2xl lg:text-3xl font-bold text-slate-800">Dashboard</h1>
            <p class="text-slate-500 mt-1">Selamat datang di panel administrasi desa</p>
        </div>

        <!-- Stats Grid -->
        <div class="grid grid-cols-2 lg:grid-cols-4 gap-4 lg:gap-6 mb-10">
            <div
                class="bg-white rounded-2xl p-5 lg:p-6 border border-slate-100 shadow-sm hover:shadow-md transition-shadow">
                <div class="flex items-start justify-between mb-4">
                    <div
                        class="w-12 h-12 bg-linear-to-br from-emerald-400 to-emerald-600 rounded-xl flex items-center justify-center shadow-lg shadow-emerald-500/25">
                        <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" class="text-white">
                            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                            <polyline points="14 2 14 8 20 8"></polyline>
                        </svg>
                    </div>
                    <span class="text-xs font-medium text-emerald-600 bg-emerald-50 px-2 py-1 rounded-full">Aktif</span>
                </div>
                <div class="text-3xl lg:text-4xl font-bold text-slate-800">{{ stats.berita }}</div>
                <div class="text-sm text-slate-500 mt-1 font-medium">Total Berita</div>
            </div>

            <div
                class="bg-white rounded-2xl p-5 lg:p-6 border border-slate-100 shadow-sm hover:shadow-md transition-shadow">
                <div class="flex items-start justify-between mb-4">
                    <div
                        class="w-12 h-12 bg-linear-to-br from-blue-400 to-blue-600 rounded-xl flex items-center justify-center shadow-lg shadow-blue-500/25">
                        <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" class="text-white">
                            <polygon
                                points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2">
                            </polygon>
                        </svg>
                    </div>
                    <span class="text-xs font-medium text-blue-600 bg-blue-50 px-2 py-1 rounded-full">Unggulan</span>
                </div>
                <div class="text-3xl lg:text-4xl font-bold text-slate-800">{{ stats.potensi }}</div>
                <div class="text-sm text-slate-500 mt-1 font-medium">Potensi Desa</div>
            </div>

            <div
                class="bg-white rounded-2xl p-5 lg:p-6 border border-slate-100 shadow-sm hover:shadow-md transition-shadow">
                <div class="flex items-start justify-between mb-4">
                    <div
                        class="w-12 h-12 bg-linear-to-br from-purple-400 to-purple-600 rounded-xl flex items-center justify-center shadow-lg shadow-purple-500/25">
                        <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" class="text-white">
                            <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                            <circle cx="8.5" cy="8.5" r="1.5"></circle>
                            <polyline points="21 15 16 10 5 21"></polyline>
                        </svg>
                    </div>
                    <span class="text-xs font-medium text-purple-600 bg-purple-50 px-2 py-1 rounded-full">Media</span>
                </div>
                <div class="text-3xl lg:text-4xl font-bold text-slate-800">{{ stats.galeri }}</div>
                <div class="text-sm text-slate-500 mt-1 font-medium">Foto Galeri</div>
            </div>

            <div
                class="bg-white rounded-2xl p-5 lg:p-6 border border-slate-100 shadow-sm hover:shadow-md transition-shadow">
                <div class="flex items-start justify-between mb-4">
                    <div
                        class="w-12 h-12 bg-linear-to-br from-orange-400 to-orange-600 rounded-xl flex items-center justify-center shadow-lg shadow-orange-500/25">
                        <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" class="text-white">
                            <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z">
                            </path>
                            <polyline points="22,6 12,13 2,6"></polyline>
                        </svg>
                    </div>
                    <span v-if="stats.pesan > 0"
                        class="text-xs font-medium text-orange-600 bg-orange-50 px-2 py-1 rounded-full">{{ stats.pesan
                        }} baru</span>
                </div>
                <div class="text-3xl lg:text-4xl font-bold text-slate-800">{{ stats.pesan }}</div>
                <div class="text-sm text-slate-500 mt-1 font-medium">Pesan Masuk</div>
            </div>
        </div>

        <!-- Quick Actions & Recent -->
        <div class="grid grid-cols-1 lg:grid-cols-3 gap-6 lg:gap-8">
            <!-- Quick Actions -->
            <div class="lg:col-span-1">
                <div class="flex items-center justify-between mb-5">
                    <h2 class="text-lg font-bold text-slate-800">Aksi Cepat</h2>
                </div>
                <div class="space-y-3">
                    <NuxtLink to="/admin/berita/baru"
                        class="flex items-center gap-4 p-4 bg-white rounded-xl border border-slate-100 hover:border-emerald-200 hover:shadow-md transition-all group">
                        <div
                            class="w-11 h-11 bg-emerald-100 rounded-xl flex items-center justify-center group-hover:bg-emerald-500 transition">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2"
                                class="text-emerald-600 group-hover:text-white transition">
                                <line x1="12" y1="5" x2="12" y2="19"></line>
                                <line x1="5" y1="12" x2="19" y2="12"></line>
                            </svg>
                        </div>
                        <div class="flex-1">
                            <div class="font-semibold text-slate-800">Tulis Berita</div>
                            <div class="text-sm text-slate-500">Buat artikel baru</div>
                        </div>
                        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2"
                            class="text-slate-400 group-hover:text-emerald-500 group-hover:translate-x-1 transition-all">
                            <polyline points="9 18 15 12 9 6"></polyline>
                        </svg>
                    </NuxtLink>
                    <NuxtLink to="/admin/potensi/baru"
                        class="flex items-center gap-4 p-4 bg-white rounded-xl border border-slate-100 hover:border-blue-200 hover:shadow-md transition-all group">
                        <div
                            class="w-11 h-11 bg-blue-100 rounded-xl flex items-center justify-center group-hover:bg-blue-500 transition">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2"
                                class="text-blue-600 group-hover:text-white transition">
                                <polygon
                                    points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2">
                                </polygon>
                            </svg>
                        </div>
                        <div class="flex-1">
                            <div class="font-semibold text-slate-800">Tambah Potensi</div>
                            <div class="text-sm text-slate-500">Input potensi desa</div>
                        </div>
                        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2"
                            class="text-slate-400 group-hover:text-blue-500 group-hover:translate-x-1 transition-all">
                            <polyline points="9 18 15 12 9 6"></polyline>
                        </svg>
                    </NuxtLink>
                    <NuxtLink to="/admin/galeri"
                        class="flex items-center gap-4 p-4 bg-white rounded-xl border border-slate-100 hover:border-purple-200 hover:shadow-md transition-all group">
                        <div
                            class="w-11 h-11 bg-purple-100 rounded-xl flex items-center justify-center group-hover:bg-purple-500 transition">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2"
                                class="text-purple-600 group-hover:text-white transition">
                                <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                                <circle cx="8.5" cy="8.5" r="1.5"></circle>
                                <polyline points="21 15 16 10 5 21"></polyline>
                            </svg>
                        </div>
                        <div class="flex-1">
                            <div class="font-semibold text-slate-800">Upload Foto</div>
                            <div class="text-sm text-slate-500">Kelola galeri desa</div>
                        </div>
                        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2"
                            class="text-slate-400 group-hover:text-purple-500 group-hover:translate-x-1 transition-all">
                            <polyline points="9 18 15 12 9 6"></polyline>
                        </svg>
                    </NuxtLink>
                </div>
            </div>

            <!-- Recent Activity -->
            <div class="lg:col-span-2">
                <div class="flex items-center justify-between mb-5">
                    <h2 class="text-lg font-bold text-slate-800">Berita Terbaru</h2>
                    <NuxtLink to="/admin/berita" class="text-sm text-emerald-600 hover:text-emerald-700 font-medium">
                        Lihat Semua →</NuxtLink>
                </div>
                <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden">
                    <div v-if="!recentBerita.length" class="p-8 text-center text-slate-500">
                        <div class="w-16 h-16 bg-slate-100 rounded-full flex items-center justify-center mx-auto mb-4">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" class="text-slate-400">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                                <polyline points="14 2 14 8 20 8"></polyline>
                            </svg>
                        </div>
                        <p class="font-medium text-slate-700 mb-1">Belum ada berita</p>
                        <p class="text-sm">Mulai dengan menulis berita pertama Anda</p>
                    </div>
                    <table v-else class="w-full">
                        <thead>
                            <tr class="bg-slate-50 border-b border-slate-100">
                                <th
                                    class="text-left px-5 py-3 text-xs font-bold text-slate-500 uppercase tracking-wider">
                                    Judul</th>
                                <th
                                    class="text-left px-5 py-3 text-xs font-bold text-slate-500 uppercase tracking-wider hidden md:table-cell">
                                    Kategori</th>
                                <th
                                    class="text-left px-5 py-3 text-xs font-bold text-slate-500 uppercase tracking-wider hidden lg:table-cell">
                                    Tanggal</th>
                                <th
                                    class="text-right px-5 py-3 text-xs font-bold text-slate-500 uppercase tracking-wider">
                                    Aksi</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100">
                            <tr v-for="item in recentBerita" :key="item.id" class="hover:bg-slate-50 transition">
                                <td class="px-5 py-4">
                                    <div class="font-medium text-slate-800 line-clamp-1">{{ item.title }}</div>
                                    <div class="text-sm text-slate-500 md:hidden">{{ item.category }}</div>
                                </td>
                                <td class="px-5 py-4 hidden md:table-cell">
                                    <span
                                        class="inline-flex px-3 py-1 rounded-full text-xs font-semibold bg-slate-100 text-slate-700">{{
                                            item.category }}</span>
                                </td>
                                <td class="px-5 py-4 text-sm text-slate-500 hidden lg:table-cell">{{
                                    formatDate(item.created_at) }}</td>
                                <td class="px-5 py-4 text-right">
                                    <NuxtLink :to="`/admin/berita/${item.id}`"
                                        class="inline-flex items-center gap-1 text-sm font-medium text-emerald-600 hover:text-emerald-700">
                                        Edit
                                        <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14"
                                            viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                            <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                            <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                                        </svg>
                                    </NuxtLink>
                                </td>
                            </tr>
                        </tbody>
                    </table>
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

const stats = ref({
    berita: 0,
    potensi: 0,
    galeri: 0,
    pesan: 0
})

const recentBerita = ref<any[]>([])

onMounted(async () => {
    const [berita, potensi, galeri, pesan] = await Promise.all([
        supabase.from('desaweb_berita').select('id', { count: 'exact', head: true }),
        supabase.from('desaweb_potensi').select('id', { count: 'exact', head: true }),
        supabase.from('desaweb_galeri').select('id', { count: 'exact', head: true }),
        supabase.from('desaweb_pesan_kontak').select('id', { count: 'exact', head: true }).eq('is_read', false)
    ])

    stats.value = {
        berita: berita.count || 0,
        potensi: potensi.count || 0,
        galeri: galeri.count || 0,
        pesan: pesan.count || 0
    }

    const { data } = await supabase
        .from('desaweb_berita')
        .select('id, title, category, created_at')
        .order('created_at', { ascending: false })
        .limit(5)

    recentBerita.value = data || []
})

const formatDate = (dateString: string) => {
    return new Date(dateString).toLocaleDateString('id-ID', {
        day: 'numeric',
        month: 'short',
        year: 'numeric'
    })
}
</script>
