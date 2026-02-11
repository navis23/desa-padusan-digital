<template>
    <div>
        <!-- Loading State -->
        <div v-if="pending"
            class="min-h-screen flex items-center justify-center bg-linear-to-br from-rose-50 via-white to-orange-50">
            <div class="text-center">
                <div
                    class="w-16 h-16 border-4 border-emerald-200 border-t-emerald-600 rounded-full animate-spin mx-auto mb-4">
                </div>
                <p class="text-gray-500">Memuat artikel...</p>
            </div>
        </div>

        <!-- Error State -->
        <div v-else-if="!article"
            class="min-h-screen flex items-center justify-center bg-linear-to-br from-rose-50 via-white to-orange-50">
            <div class="text-center max-w-md mx-auto px-4">
                <div class="w-24 h-24 bg-gray-100 rounded-full flex items-center justify-center mx-auto mb-6">
                    <svg xmlns="http://www.w3.org/2000/svg" class="w-12 h-12 text-gray-400" fill="none"
                        viewBox="0 0 24 24" stroke="currentColor">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                            d="M9.172 16.172a4 4 0 015.656 0M9 10h.01M15 10h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                    </svg>
                </div>
                <h1 class="text-2xl font-bold text-gray-900 mb-2">Artikel Tidak Ditemukan</h1>
                <p class="text-gray-500 mb-6">Maaf, artikel yang Anda cari tidak tersedia atau telah dihapus.</p>
                <NuxtLink to="/berita"
                    class="inline-flex items-center gap-2 px-6 py-3 bg-emerald-600 text-white rounded-full font-medium hover:bg-emerald-700 transition">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                        stroke="currentColor" stroke-width="2">
                        <line x1="19" y1="12" x2="5" y2="12"></line>
                        <polyline points="12 19 5 12 12 5"></polyline>
                    </svg>
                    Kembali ke Berita
                </NuxtLink>
            </div>
        </div>

        <!-- Article Content -->
        <template v-else>
            <!-- Article Header -->
            <section class="relative pt-28 pb-16 overflow-hidden">
                <!-- Background -->
                <div class="absolute inset-0 bg-linear-to-br from-slate-900 via-slate-800 to-emerald-900"></div>
                <div class="absolute inset-0 opacity-20"
                    style="background-image: url('data:image/svg+xml,%3Csvg width=&quot;60&quot; height=&quot;60&quot; viewBox=&quot;0 0 60 60&quot; xmlns=&quot;http://www.w3.org/2000/svg&quot;%3E%3Cg fill=&quot;none&quot; fill-rule=&quot;evenodd&quot;%3E%3Cg fill=&quot;%239C92AC&quot; fill-opacity=&quot;0.15&quot;%3E%3Cpath d=&quot;M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z&quot;/%3E%3C/g%3E%3C/g%3E%3C/svg%3E')">
                </div>

                <!-- Decorative Elements -->
                <div
                    class="absolute top-0 left-0 w-96 h-96 bg-emerald-500/20 rounded-full blur-3xl -translate-y-1/2 -translate-x-1/2">
                </div>
                <div
                    class="absolute bottom-0 right-0 w-80 h-80 bg-orange-500/20 rounded-full blur-3xl translate-y-1/2 translate-x-1/2">
                </div>

                <div class="container mx-auto px-4 relative z-10">
                    <NuxtLink to="/berita"
                        class="inline-flex items-center gap-2 text-emerald-300 hover:text-emerald-200 transition mb-8 group">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2"
                            class="group-hover:-translate-x-1 transition-transform">
                            <line x1="19" y1="12" x2="5" y2="12"></line>
                            <polyline points="12 19 5 12 12 5"></polyline>
                        </svg>
                        Kembali ke Berita
                    </NuxtLink>

                    <div class="max-w-4xl">
                        <!-- Category & Date -->
                        <div class="flex flex-wrap items-center gap-3 mb-6">
                            <span
                                class="px-4 py-1.5 rounded-full bg-emerald-500/20 text-emerald-300 text-sm font-semibold border border-emerald-500/30">
                                {{ article.category }}
                            </span>
                            <div class="flex items-center gap-2 text-gray-400 text-sm">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2">
                                    <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
                                    <line x1="16" y1="2" x2="16" y2="6"></line>
                                    <line x1="8" y1="2" x2="8" y2="6"></line>
                                    <line x1="3" y1="10" x2="21" y2="10"></line>
                                </svg>
                                {{ formatDate(article.published_at) }}
                            </div>
                            <div class="flex items-center gap-2 text-gray-400 text-sm">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2">
                                    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
                                    <circle cx="12" cy="12" r="3"></circle>
                                </svg>
                                {{ article.views.toLocaleString() }} views
                            </div>
                        </div>

                        <!-- Title -->
                        <h1 class="text-3xl md:text-4xl lg:text-5xl font-bold text-white mb-8 leading-tight">
                            {{ article.title }}
                        </h1>

                        <!-- Author -->
                        <div
                            class="flex items-center gap-4 p-4 bg-white/5 backdrop-blur-sm rounded-2xl border border-white/10 inline-flex">
                            <div
                                class="w-14 h-14 rounded-full bg-linear-to-br from-emerald-400 to-teal-500 flex items-center justify-center text-white text-xl font-bold shadow-lg">
                                {{ article.author?.charAt(0) || 'A' }}
                            </div>
                            <div>
                                <div class="font-semibold text-white">{{ article.author }}</div>
                                <div class="text-sm text-gray-400">{{ article.author_role }}</div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Featured Image -->
            <section class="relative -mt-8 z-20">
                <div class="container mx-auto px-4">
                    <div class="max-w-5xl mx-auto">
                        <div
                            class="aspect-video bg-linear-to-br from-gray-100 to-gray-200 rounded-3xl overflow-hidden shadow-2xl border-4 border-white">
                            <img v-if="article.image_url" :src="article.image_url" :alt="article.title"
                                class="w-full h-full object-cover" @error="onImgError">
                            <div v-else
                                class="w-full h-full flex items-center justify-center bg-linear-to-br from-emerald-50 to-teal-100">
                                <svg xmlns="http://www.w3.org/2000/svg" width="80" height="80" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="1" class="text-emerald-300">
                                    <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                                    <circle cx="8.5" cy="8.5" r="1.5"></circle>
                                    <polyline points="21 15 16 10 5 21"></polyline>
                                </svg>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Article Content -->
            <section class="py-16 bg-white">
                <div class="container mx-auto px-4">
                    <div class="max-w-3xl mx-auto">
                        <!-- Excerpt -->
                        <p
                            class="text-xl md:text-2xl text-gray-600 leading-relaxed mb-10 font-light border-l-4 border-emerald-500 pl-6 italic">
                            {{ article.excerpt }}
                        </p>

                        <!-- Content -->
                        <article class="prose prose-lg prose-emerald max-w-none">
                            <div v-html="article.content"
                                class="text-gray-700 leading-relaxed [&>p]:mb-6 [&>h3]:text-2xl [&>h3]:font-bold [&>h3]:text-gray-900 [&>h3]:mt-10 [&>h3]:mb-4 [&>ul]:my-6 [&>ul]:list-disc [&>ul]:pl-6 [&>ul>li]:mb-2 [&>ul>li]:text-gray-700">
                            </div>
                        </article>

                        <!-- Tags -->
                        <div v-if="article.tags?.length" class="mt-12 pt-8 border-t border-gray-100">
                            <h4 class="text-sm font-semibold text-gray-500 uppercase tracking-wider mb-4">Tags</h4>
                            <div class="flex flex-wrap gap-2">
                                <span v-for="tag in article.tags" :key="tag"
                                    class="px-4 py-2 rounded-full bg-linear-to-r from-emerald-50 to-teal-50 text-emerald-700 text-sm font-medium border border-emerald-100 hover:from-emerald-100 hover:to-teal-100 transition cursor-pointer">
                                    #{{ tag }}
                                </span>
                            </div>
                        </div>

                        <!-- Share Section -->
                        <div class="mt-10 p-8 bg-linear-to-br from-slate-50 to-gray-100 rounded-3xl">
                            <div class="flex flex-col sm:flex-row items-center justify-between gap-6">
                                <div>
                                    <h4 class="font-bold text-gray-900 mb-1">Bagikan Artikel Ini</h4>
                                    <p class="text-sm text-gray-500">Sebarkan informasi kepada warga lainnya</p>
                                </div>
                                <div class="flex gap-3">
                                    <a :href="`https://www.facebook.com/sharer/sharer.php?u=${encodeURIComponent(currentUrl)}`"
                                        target="_blank"
                                        class="w-12 h-12 rounded-2xl bg-blue-600 hover:bg-blue-700 flex items-center justify-center text-white transition shadow-lg shadow-blue-600/30 hover:scale-105">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20"
                                            viewBox="0 0 24 24" fill="currentColor">
                                            <path
                                                d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.47h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.47h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z" />
                                        </svg>
                                    </a>
                                    <a :href="`https://twitter.com/intent/tweet?url=${encodeURIComponent(currentUrl)}&text=${encodeURIComponent(article.title)}`"
                                        target="_blank"
                                        class="w-12 h-12 rounded-2xl bg-sky-500 hover:bg-sky-600 flex items-center justify-center text-white transition shadow-lg shadow-sky-500/30 hover:scale-105">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20"
                                            viewBox="0 0 24 24" fill="currentColor">
                                            <path
                                                d="M18.244 2.25h3.308l-7.227 8.26 8.502 11.24H16.17l-5.214-6.817L4.99 21.75H1.68l7.73-8.835L1.254 2.25H8.08l4.713 6.231zm-1.161 17.52h1.833L7.084 4.126H5.117z" />
                                        </svg>
                                    </a>
                                    <a :href="`https://wa.me/?text=${encodeURIComponent(article.title + ' ' + currentUrl)}`"
                                        target="_blank"
                                        class="w-12 h-12 rounded-2xl bg-green-500 hover:bg-green-600 flex items-center justify-center text-white transition shadow-lg shadow-green-500/30 hover:scale-105">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20"
                                            viewBox="0 0 24 24" fill="currentColor">
                                            <path
                                                d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z" />
                                        </svg>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Related News -->
            <section v-if="relatedNews.length" class="py-20 bg-linear-to-br from-gray-50 to-slate-100">
                <div class="container mx-auto px-4">
                    <div class="text-center mb-12">
                        <span class="text-emerald-600 font-semibold text-sm uppercase tracking-wider">Baca Juga</span>
                        <h2 class="text-3xl font-bold text-gray-900 mt-2">Berita Terkait</h2>
                    </div>
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-8 max-w-6xl mx-auto">
                        <NuxtLink v-for="news in relatedNews" :key="news.id" :to="`/berita/${news.slug}`" class="group">
                            <div
                                class="bg-white rounded-3xl overflow-hidden border border-gray-100 hover:border-emerald-200 shadow-sm hover:shadow-xl transition-all duration-300 h-full">
                                <div class="h-48 bg-linear-to-br from-emerald-100 to-teal-100 relative overflow-hidden">
                                    <div
                                        class="absolute inset-0 bg-linear-to-br from-emerald-400/20 to-teal-500/20 group-hover:scale-110 transition-transform duration-500">
                                    </div>
                                    <div
                                        class="absolute top-4 left-4 bg-white/90 backdrop-blur px-3 py-1 rounded-full text-xs font-bold text-gray-800">
                                        {{ formatDate(news.published_at) }}
                                    </div>
                                </div>
                                <div class="p-6">
                                    <h3
                                        class="text-lg font-bold text-gray-900 mb-2 group-hover:text-emerald-600 transition line-clamp-2">
                                        {{ news.title }}
                                    </h3>
                                </div>
                            </div>
                        </NuxtLink>
                    </div>
                </div>
            </section>
        </template>
    </div>
</template>

<script setup lang="ts">
import type { Berita } from '~/types/database.types'

const route = useRoute()
const slug = route.params.slug as string

const { getBeritaBySlug, getRelatedBerita, incrementViews } = useBerita()

const { data: article, pending } = await useAsyncData<Berita | null>(
    `berita-${slug}`,
    () => getBeritaBySlug(slug)
)

const relatedNews = ref<any[]>([])

onMounted(async () => {
    if (article.value) {
        incrementViews(article.value.id)
        relatedNews.value = await getRelatedBerita(article.value.category, slug, 3)
    }
})

const currentUrl = computed(() => {
    if (typeof window !== 'undefined') {
        return window.location.href
    }
    return ''
})

const formatDate = (dateString: string | null) => {
    if (!dateString) return ''
    const date = new Date(dateString)
    return date.toLocaleDateString('id-ID', {
        day: 'numeric',
        month: 'long',
        year: 'numeric'
    })
}

// Image error handler
const onImgError = (e: Event) => {
    const target = e.target as HTMLImageElement
    target.style.display = 'none'
    const parent = target.parentElement
    if (parent) {
        const placeholder = document.createElement('div')
        placeholder.className = 'w-full h-full flex items-center justify-center bg-gradient-to-br from-emerald-50 to-teal-100'
        placeholder.innerHTML = `<svg xmlns="http://www.w3.org/2000/svg" width="80" height="80" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1" class="text-emerald-300"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect><circle cx="8.5" cy="8.5" r="1.5"></circle><polyline points="21 15 16 10 5 21"></polyline></svg>`
        parent.appendChild(placeholder)
    }
}

useSeoMeta({
    title: () => article.value ? `${article.value.title} - Berita Desa` : 'Artikel Tidak Ditemukan',
    description: () => article.value?.excerpt || ''
})
</script>
