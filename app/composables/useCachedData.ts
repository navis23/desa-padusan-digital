/**
 * Cached data composable for main website
 * Uses Nuxt useState for session-level caching across navigation
 * Cache clears on hard refresh
 */

interface VillageInfo {
    [key: string]: string
}

interface Official {
    id: string
    nama: string
    jabatan: string
    foto_url?: string
    is_active: boolean
    sort_order: number
}

interface NewsItem {
    id: string
    slug: string
    title: string
    excerpt: string
    content: string
    category: string
    published_at: string
    tags?: string[]
}

interface PotensiItem {
    id: string
    slug: string
    title: string
    category: string
    description: string
    content: string
    gradient_class: string
    tags?: string[]
    is_featured: boolean
}

interface GaleriItem {
    id: string
    title: string
    image_url: string
    category: string
    description?: string
    is_featured: boolean
    sort_order: number
}

export const useCachedVillageInfo = () => {
    const cache = useState<VillageInfo | null>('cached-village-info', () => null)
    const loading = useState<boolean>('loading-village-info', () => false)
    const { getAllInfo } = useVillage()

    const fetch = async () => {
        if (cache.value) return cache.value
        if (loading.value) return null

        loading.value = true
        try {
            const data = await getAllInfo()
            cache.value = data
            return data
        } finally {
            loading.value = false
        }
    }

    return { data: cache, loading, fetch }
}

export const useCachedOfficials = () => {
    const cache = useState<Official[] | null>('cached-officials', () => null)
    const loading = useState<boolean>('loading-officials', () => false)
    const { getPerangkatDesa } = useVillage()

    const fetch = async () => {
        if (cache.value) return cache.value
        if (loading.value) return []

        loading.value = true
        try {
            const data = await getPerangkatDesa()
            cache.value = data as Official[]
            return data
        } finally {
            loading.value = false
        }
    }

    return { data: cache, loading, fetch }
}

export const useCachedNews = (limit?: number) => {
    const cacheKey = `cached-news-${limit || 'all'}`
    const cache = useState<NewsItem[] | null>(cacheKey, () => null)
    const loading = useState<boolean>(`loading-news-${limit || 'all'}`, () => false)
    const { getBeritaList, getLatestBerita } = useBerita()

    const fetch = async () => {
        if (cache.value) return cache.value
        if (loading.value) return []

        loading.value = true
        try {
            let data: any[]
            if (limit) {
                data = await getLatestBerita(limit)
            } else {
                const result = await getBeritaList({ limit: 50 })
                data = result.data
            }
            cache.value = data as NewsItem[]
            return data
        } finally {
            loading.value = false
        }
    }

    return { data: cache, loading, fetch }
}

export const useCachedPotensi = () => {
    const cache = useState<PotensiItem[] | null>('cached-potensi', () => null)
    const loading = useState<boolean>('loading-potensi', () => false)
    const { getPotensiList } = usePotensi()

    const fetch = async () => {
        if (cache.value) return cache.value
        if (loading.value) return []

        loading.value = true
        try {
            const data = await getPotensiList()
            cache.value = data as PotensiItem[]
            return data
        } finally {
            loading.value = false
        }
    }

    return { data: cache, loading, fetch }
}

export const useCachedGaleri = (limit?: number) => {
    const cacheKey = `cached-galeri-${limit || 'all'}`
    const cache = useState<GaleriItem[] | null>(cacheKey, () => null)
    const loading = useState<boolean>(`loading-galeri-${limit || 'all'}`, () => false)
    const { getGallery } = useVillage()

    const fetch = async () => {
        if (cache.value) return cache.value
        if (loading.value) return []

        loading.value = true
        try {
            const data = await getGallery({ limit })
            cache.value = data as GaleriItem[]
            return data
        } finally {
            loading.value = false
        }
    }

    return { data: cache, loading, fetch }
}

export const useCachedApbdes = (tahun: number) => {
    const cacheKey = `cached-apbdes-${tahun}`
    const cache = useState<any>(cacheKey, () => null)
    const loading = useState<boolean>(`loading-apbdes-${tahun}`, () => false)
    const { getCompleteApbdes } = useApbdes()

    const fetch = async () => {
        if (cache.value) return cache.value
        if (loading.value) return null

        loading.value = true
        try {
            const data = await getCompleteApbdes(tahun)
            cache.value = data
            return data
        } finally {
            loading.value = false
        }
    }

    return { data: cache, loading, fetch }
}
