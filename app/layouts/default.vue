<template>
    <div class="min-h-screen bg-gray-50 font-sans text-gray-900">
        <!-- Header -->
        <header
            class="fixed top-0 left-0 right-0 z-50 bg-white/80 backdrop-blur-md border-b border-gray-100 transition-all duration-300">
            <div class="container mx-auto px-4 h-16 flex items-center justify-between">
                <NuxtLink to="/" class="flex items-center gap-2">
                    <div
                        class="w-9 h-9 rounded-xl bg-linear-to-br from-emerald-500 to-teal-600 flex items-center justify-center text-white font-bold shadow-lg shadow-emerald-500/20">
                        V
                    </div>
                    <div class="font-bold text-xl text-emerald-950 tracking-tight">
                        Desa <span class="text-emerald-600">Padusan</span>
                    </div>
                </NuxtLink>
                <nav class="hidden lg:flex gap-1 text-sm font-medium">
                    <NuxtLink v-for="item in menuItems" :key="item.to" :to="item.to" :class="[
                        'px-4 py-2 rounded-full transition-all duration-200',
                        isActiveRoute(item.to)
                            ? 'bg-emerald-100 text-emerald-700 font-semibold'
                            : 'text-gray-600 hover:text-emerald-600 hover:bg-emerald-50'
                    ]">
                        {{ item.label }}
                    </NuxtLink>
                </nav>
                <div class="flex items-center gap-4">
                    <button @click="mobileMenuOpen = true"
                        class="lg:hidden p-2 text-gray-600 hover:text-emerald-600 transition-colors rounded-lg hover:bg-gray-100">
                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <line x1="3" y1="12" x2="21" y2="12"></line>
                            <line x1="3" y1="6" x2="21" y2="6"></line>
                            <line x1="3" y1="18" x2="21" y2="18"></line>
                        </svg>
                    </button>
                </div>
            </div>
        </header>

        <!-- Mobile Menu Drawer -->
        <Teleport to="body">
            <Transition name="drawer">
                <div v-if="mobileMenuOpen" class="fixed inset-0 z-100">
                    <!-- Backdrop -->
                    <div class="absolute inset-0 bg-black/50 backdrop-blur-sm" @click="mobileMenuOpen = false"></div>
                    <!-- Drawer -->
                    <div
                        class="absolute right-0 top-0 h-full w-80 max-w-[85vw] bg-white shadow-2xl flex flex-col transform transition-transform duration-300">
                        <div class="flex items-center justify-between p-4 border-b border-gray-100">
                            <div class="font-bold text-xl text-emerald-950">Menu</div>
                            <button @click="mobileMenuOpen = false"
                                class="p-2 text-gray-500 hover:text-gray-700 rounded-lg hover:bg-gray-100">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <line x1="18" y1="6" x2="6" y2="18"></line>
                                    <line x1="6" y1="6" x2="18" y2="18"></line>
                                </svg>
                            </button>
                        </div>
                        <nav class="flex-1 p-4 space-y-1">
                            <NuxtLink v-for="item in menuItems" :key="item.to" :to="item.to"
                                @click="mobileMenuOpen = false" :class="[
                                    'block px-4 py-3 rounded-xl font-medium transition-colors',
                                    isActiveRoute(item.to)
                                        ? 'bg-emerald-100 text-emerald-700 font-semibold'
                                        : 'text-gray-700 hover:text-emerald-600 hover:bg-emerald-50'
                                ]">
                                {{ item.label }}
                            </NuxtLink>
                        </nav>
                    </div>
                </div>
            </Transition>
        </Teleport>

        <!-- Main Content -->
        <main class="pt-16">
            <slot />
        </main>

        <!-- Footer -->
        <footer class="bg-gray-900 text-white py-16">
            <div class="container mx-auto px-4">
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-10 mb-12">
                    <div>
                        <div class="flex items-center gap-2 mb-4">
                            <div
                                class="w-9 h-9 rounded-xl bg-linear-to-br from-emerald-500 to-teal-600 flex items-center justify-center text-white font-bold">
                                V
                            </div>
                            <div class="font-bold text-xl text-white">
                                Desa<span class="text-emerald-400">Digital</span>
                            </div>
                        </div>
                        <p class="text-gray-400 text-sm leading-relaxed">
                            Membangun desa dengan teknologi. Transparan, Akuntabel, dan Terpercaya.
                        </p>
                    </div>
                    <div>
                        <h4 class="font-bold mb-4 text-white">Navigasi</h4>
                        <ul class="text-gray-400 text-sm space-y-3">
                            <li>
                                <NuxtLink to="/tentang" class="hover:text-white transition-colors">Tentang Desa
                                </NuxtLink>
                            </li>
                            <li>
                                <NuxtLink to="/potensi" class="hover:text-white transition-colors">Potensi Desa
                                </NuxtLink>
                            </li>
                            <li>
                                <NuxtLink to="/berita" class="hover:text-white transition-colors">Berita</NuxtLink>
                            </li>
                            <li>
                                <NuxtLink to="/apbdes" class="hover:text-white transition-colors">APBDes</NuxtLink>
                            </li>
                        </ul>
                    </div>
                    <div>
                        <h4 class="font-bold mb-4 text-white">Kontak</h4>
                        <ul class="text-gray-400 text-sm space-y-3">
                            <li class="flex items-start gap-2">
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round" class="mt-0.5 text-emerald-500">
                                    <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path>
                                    <circle cx="12" cy="10" r="3"></circle>
                                </svg>
                                {{ footerAlamat }} {{  }}
                            </li>
                            <li class="flex items-center gap-2">
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round" class="text-emerald-500">
                                    <path
                                        d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z">
                                    </path>
                                </svg>
                                {{ footerTelepon }}
                            </li>
                            <li class="flex items-center gap-2">
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round" class="text-emerald-500">
                                    <path
                                        d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z">
                                    </path>
                                    <polyline points="22,6 12,13 2,6"></polyline>
                                </svg>
                                {{ footerEmail }}
                            </li>
                        </ul>
                    </div>
                    <div>
                        <h4 class="font-bold mb-4 text-white">Sosial Media</h4>
                        <div class="flex gap-3">
                            <a href="#"
                                class="w-10 h-10 rounded-full bg-gray-800 hover:bg-emerald-600 flex items-center justify-center transition-colors">
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                    fill="currentColor">
                                    <path
                                        d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.47h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.47h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z" />
                                </svg>
                            </a>
                            <a href="#"
                                class="w-10 h-10 rounded-full bg-gray-800 hover:bg-emerald-600 flex items-center justify-center transition-colors">
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                    fill="currentColor">
                                    <path
                                        d="M12 2.163c3.204 0 3.584.012 4.85.07 3.252.148 4.771 1.691 4.919 4.919.058 1.265.069 1.645.069 4.849 0 3.205-.012 3.584-.069 4.849-.149 3.225-1.664 4.771-4.919 4.919-1.266.058-1.644.07-4.85.07-3.204 0-3.584-.012-4.849-.07-3.26-.149-4.771-1.699-4.919-4.92-.058-1.265-.07-1.644-.07-4.849 0-3.204.013-3.583.07-4.849.149-3.227 1.664-4.771 4.919-4.919 1.266-.057 1.645-.069 4.849-.069zm0-2.163c-3.259 0-3.667.014-4.947.072-4.358.2-6.78 2.618-6.98 6.98-.059 1.281-.073 1.689-.073 4.948 0 3.259.014 3.668.072 4.948.2 4.358 2.618 6.78 6.98 6.98 1.281.058 1.689.072 4.948.072 3.259 0 3.668-.014 4.948-.072 4.354-.2 6.782-2.618 6.979-6.98.059-1.28.073-1.689.073-4.948 0-3.259-.014-3.667-.072-4.947-.196-4.354-2.617-6.78-6.979-6.98-1.281-.059-1.69-.073-4.949-.073zm0 5.838c-3.403 0-6.162 2.759-6.162 6.162s2.759 6.163 6.162 6.163 6.162-2.759 6.162-6.163c0-3.403-2.759-6.162-6.162-6.162zm0 10.162c-2.209 0-4-1.79-4-4 0-2.209 1.791-4 4-4s4 1.791 4 4c0 2.21-1.791 4-4 4zm6.406-11.845c-.796 0-1.441.645-1.441 1.44s.645 1.44 1.441 1.44c.795 0 1.439-.645 1.439-1.44s-.644-1.44-1.439-1.44z" />
                                </svg>
                            </a>
                            <a href="#"
                                class="w-10 h-10 rounded-full bg-gray-800 hover:bg-emerald-600 flex items-center justify-center transition-colors">
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                    fill="currentColor">
                                    <path
                                        d="M19.615 3.184c-3.604-.246-11.631-.245-15.23 0-3.897.266-4.356 2.62-4.385 8.816.029 6.185.484 8.549 4.385 8.816 3.6.245 11.626.246 15.23 0 3.897-.266 4.356-2.62 4.385-8.816-.029-6.185-.484-8.549-4.385-8.816zm-10.615 12.816v-8l8 3.993-8 4.007z" />
                                </svg>
                            </a>
                        </div>
                    </div>
                </div>
                <div class="border-t border-gray-800 pt-8 text-center text-gray-500 text-sm">
                    &copy; 2026 Pemerintah Desa Padusan. Dibangun dengan ❤️ untuk Indonesia.
                </div>
            </div>
        </footer>
    </div>
</template>

<script setup lang="ts">
const route = useRoute()
const mobileMenuOpen = ref(false)
const { data: cachedInfo, fetch: fetchInfo } = useCachedVillageInfo()

const footerInfo = ref<Record<string, string>>({})

onBeforeMount(async () => {
    const info = await fetchInfo()
    footerInfo.value = info || {}

    console.log('Footer Info:', info)
})

const footerTelepon = computed(() => footerInfo.value.telepon || '(021) 1234-5678')
const footerEmail = computed(() => footerInfo.value.email || 'info@desadigital.desa.id')
const footerAlamat = computed(() => footerInfo.value.alamat || 'Jl. Raya Desa No. 1')

const menuItems = [
    { to: '/', label: 'Beranda' },
    { to: '/tentang', label: 'Tentang Desa' },
    { to: '/potensi', label: 'Potensi' },
    { to: '/berita', label: 'Berita' },
    { to: '/apbdes', label: 'APBDes' },
    { to: '/kontak', label: 'Kontak' },
]

const isActiveRoute = (to: string) => {
    if (to === '/') {
        return route.path === '/'
    }
    return route.path.startsWith(to)
}

// Close mobile menu on route change
watch(() => route.path, () => {
    mobileMenuOpen.value = false
})
</script>

<style>
.drawer-enter-active,
.drawer-leave-active {
    transition: opacity 0.3s ease;
}

.drawer-enter-active>div:last-child,
.drawer-leave-active>div:last-child {
    transition: transform 0.3s ease;
}

.drawer-enter-from,
.drawer-leave-to {
    opacity: 0;
}

.drawer-enter-from>div:last-child,
.drawer-leave-to>div:last-child {
    transform: translateX(100%);
}
</style>
