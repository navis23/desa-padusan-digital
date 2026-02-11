<template>
    <div class="min-h-screen bg-slate-50">
        <!-- Top Bar -->
        <header class="bg-white border-b border-slate-200 sticky top-0 z-50 shadow-sm">
            <div class="flex items-center justify-between px-4 lg:px-6 h-16">
                <div class="flex items-center gap-4">
                    <button @click="sidebarOpen = !sidebarOpen"
                        class="lg:hidden p-2 rounded-xl hover:bg-slate-100 transition">
                        <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" class="text-slate-600">
                            <line x1="3" y1="12" x2="21" y2="12"></line>
                            <line x1="3" y1="6" x2="21" y2="6"></line>
                            <line x1="3" y1="18" x2="21" y2="18"></line>
                        </svg>
                    </button>
                    <div class="flex items-center gap-3">
                        <div
                            class="w-10 h-10 bg-linear-to-br from-emerald-500 to-teal-600 rounded-xl flex items-center justify-center shadow-lg shadow-emerald-500/25">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2.5" class="text-white">
                                <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
                                <polyline points="9 22 9 12 15 12 15 22"></polyline>
                            </svg>
                        </div>
                        <div>
                            <div class="font-bold text-slate-800 text-sm leading-tight">Admin Panel</div>
                            <div class="text-xs text-slate-500">{{ adminDesaName }}</div>
                        </div>
                    </div>
                </div>
                <NuxtLink to="/"
                    class="flex items-center gap-2 px-4 py-2 text-sm text-emerald-600 hover:text-emerald-700 hover:bg-emerald-50 font-medium rounded-xl transition">
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none"
                        stroke="currentColor" stroke-width="2">
                        <path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"></path>
                        <polyline points="15 3 21 3 21 9"></polyline>
                        <line x1="10" y1="14" x2="21" y2="3"></line>
                    </svg>
                    Lihat Website
                </NuxtLink>

                <!-- User Menu -->
                <div class="flex items-center gap-3 ml-2 pl-4 border-l border-slate-200">
                    <div class="text-right hidden sm:block">
                        <div class="text-sm font-medium text-slate-700">{{ user?.email }}</div>
                        <div class="text-xs text-slate-500">Administrator</div>
                    </div>
                    <button @click="handleLogout"
                        class="flex items-center gap-2 px-3 py-2 text-sm text-red-600 hover:text-red-700 hover:bg-red-50 font-medium rounded-xl transition">
                        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2">
                            <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path>
                            <polyline points="16 17 21 12 16 7"></polyline>
                            <line x1="21" y1="12" x2="9" y2="12"></line>
                        </svg>
                        <span class="hidden sm:inline">Keluar</span>
                    </button>
                </div>
            </div>
        </header>

        <div class="flex">
            <!-- Sidebar -->
            <aside :class="[
                'fixed lg:sticky inset-y-0 left-0 z-40 w-72 bg-white border-r border-slate-200 transform transition-transform duration-300 lg:translate-x-0 lg:top-16 lg:h-[calc(100vh-64px)] overflow-y-auto',
                sidebarOpen ? 'translate-x-0' : '-translate-x-full'
            ]" style="top: 0; padding-top: 64px;">
                <nav class="p-5 space-y-2">
                    <div class="px-3 py-2 text-xs font-bold text-slate-400 uppercase tracking-wider">Menu Utama</div>

                    <!-- Dashboard -->
                    <NuxtLink to="/admin" :class="getLinkClass('/admin')" @click="sidebarOpen = false">
                        <div :class="getIconClass('/admin')">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
                                <rect x="3" y="3" width="7" height="7" rx="1"></rect>
                                <rect x="14" y="3" width="7" height="7" rx="1"></rect>
                                <rect x="14" y="14" width="7" height="7" rx="1"></rect>
                                <rect x="3" y="14" width="7" height="7" rx="1"></rect>
                            </svg>
                        </div>
                        <span>Dashboard</span>
                    </NuxtLink>

                    <!-- Berita -->
                    <NuxtLink to="/admin/berita" :class="getLinkClass('/admin/berita')" @click="sidebarOpen = false">
                        <div :class="getIconClass('/admin/berita')">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                                <polyline points="14 2 14 8 20 8"></polyline>
                                <line x1="16" y1="13" x2="8" y2="13"></line>
                                <line x1="16" y1="17" x2="8" y2="17"></line>
                            </svg>
                        </div>
                        <span>Kelola Berita</span>
                    </NuxtLink>

                    <!-- Potensi -->
                    <NuxtLink to="/admin/potensi" :class="getLinkClass('/admin/potensi')" @click="sidebarOpen = false">
                        <div :class="getIconClass('/admin/potensi')">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
                                <polygon
                                    points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2">
                                </polygon>
                            </svg>
                        </div>
                        <span>Potensi Desa</span>
                    </NuxtLink>

                    <!-- Info Desa -->
                    <NuxtLink to="/admin/info-desa" :class="getLinkClass('/admin/info-desa')"
                        @click="sidebarOpen = false">
                        <div :class="getIconClass('/admin/info-desa')">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
                                <polyline points="9 22 9 12 15 12 15 22"></polyline>
                            </svg>
                        </div>
                        <span>Profil Desa</span>
                    </NuxtLink>

                    <!-- Perangkat -->
                    <NuxtLink to="/admin/perangkat" :class="getLinkClass('/admin/perangkat')"
                        @click="sidebarOpen = false">
                        <div :class="getIconClass('/admin/perangkat')">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                                <circle cx="9" cy="7" r="4"></circle>
                                <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                                <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                            </svg>
                        </div>
                        <span>Aparatur Desa</span>
                    </NuxtLink>

                    <!-- Galeri -->
                    <NuxtLink to="/admin/galeri" :class="getLinkClass('/admin/galeri')" @click="sidebarOpen = false">
                        <div :class="getIconClass('/admin/galeri')">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
                                <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                                <circle cx="8.5" cy="8.5" r="1.5"></circle>
                                <polyline points="21 15 16 10 5 21"></polyline>
                            </svg>
                        </div>
                        <span>Galeri Foto</span>
                    </NuxtLink>

                    <!-- APBDes -->
                    <NuxtLink to="/admin/apbdes" :class="getLinkClass('/admin/apbdes')" @click="sidebarOpen = false">
                        <div :class="getIconClass('/admin/apbdes')">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
                                <line x1="12" y1="1" x2="12" y2="23"></line>
                                <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path>
                            </svg>
                        </div>
                        <span>APBDes</span>
                    </NuxtLink>

                    <!-- Pesan -->
                    <NuxtLink to="/admin/pesan" :class="getLinkClass('/admin/pesan')" @click="sidebarOpen = false">
                        <div :class="getIconClass('/admin/pesan')">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z">
                                </path>
                                <polyline points="22,6 12,13 2,6"></polyline>
                            </svg>
                        </div>
                        <span>Kotak Masuk</span>
                    </NuxtLink>
                </nav>
            </aside>

            <!-- Overlay -->
            <div v-if="sidebarOpen" class="fixed inset-0 bg-slate-900/50 backdrop-blur-sm z-30 lg:hidden"
                @click="sidebarOpen = false"></div>

            <!-- Main Content -->
            <main class="flex-1 p-5 lg:p-8 min-h-[calc(100vh-64px)]">
                <div class="max-w-7xl mx-auto">
                    <slot />
                </div>
            </main>
        </div>
    </div>
</template>

<script setup lang="ts">
const route = useRoute()
const router = useRouter()
const supabase = useSupabaseClient()
const user = useSupabaseUser()
const sidebarOpen = ref(false)

// Dynamic village name
const { fetch: fetchVillageInfo } = useCachedVillageInfo()
const villageInfo = ref<Record<string, string>>({})
onMounted(async () => {
    const info = await fetchVillageInfo()
    villageInfo.value = info || {}
})
const adminDesaName = computed(() => villageInfo.value.nama_desa || 'Desa Digital')

const handleLogout = async () => {
    await supabase.auth.signOut()
    router.push('/admin/login')
}

const isActive = (path: string) => {
    if (path === '/admin') return route.path === '/admin'
    return route.path.startsWith(path)
}

const getLinkClass = (path: string) => {
    const base = 'flex items-center gap-3 px-4 py-3.5 rounded-xl text-sm font-medium transition-all duration-200'
    if (isActive(path)) {
        return base + ' bg-gradient-to-r from-emerald-500 to-teal-500 text-white shadow-lg shadow-emerald-500/25'
    }
    return base + ' text-slate-600 hover:bg-slate-100 hover:text-slate-900'
}

const getIconClass = (path: string) => {
    const base = 'w-9 h-9 rounded-lg flex items-center justify-center transition-colors'
    if (isActive(path)) {
        return base + ' bg-white/20'
    }
    return base + ' bg-slate-100'
}
</script>
