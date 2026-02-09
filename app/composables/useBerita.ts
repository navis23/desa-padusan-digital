import { useSupabaseClient } from '#imports'

export const useBerita = () => {
    const supabase = useSupabaseClient()

    const getBeritaList = async (options?: {
        page?: number
        limit?: number
        category?: string
    }) => {
        const page = options?.page || 1
        const limit = options?.limit || 10
        const offset = (page - 1) * limit

        let query = supabase
            .from('desaweb_berita')
            .select('*', { count: 'exact' })
            .eq('is_published', true)
            .order('published_at', { ascending: false })
            .range(offset, offset + limit - 1)

        if (options?.category) {
            query = query.eq('category', options.category)
        }

        const { data, error, count } = await query

        if (error) {
            console.error('Error fetching berita list:', error)
            return { data: [], count: 0 }
        }

        return {
            data: data || [],
            count: count || 0,
            totalPages: Math.ceil((count || 0) / limit)
        }
    }

    const getBeritaBySlug = async (slug: string) => {
        const { data, error } = await supabase
            .from('desaweb_berita')
            .select('*')
            .eq('slug', slug)
            .eq('is_published', true)
            .single()

        if (error) {
            console.error('Error fetching berita by slug:', error)
            return null
        }
        return data
    }

    const getLatestBerita = async (limit: number = 3) => {
        const { data, error } = await supabase
            .from('desaweb_berita')
            .select('id, slug, title, excerpt, published_at, category')
            .eq('is_published', true)
            .order('published_at', { ascending: false })
            .limit(limit)

        if (error) {
            console.error('Error fetching latest berita:', error)
            return []
        }
        return data || []
    }

    const getRelatedBerita = async (category: string, excludeSlug: string, limit: number = 3) => {
        const { data, error } = await supabase
            .from('desaweb_berita')
            .select('id, slug, title, published_at')
            .eq('is_published', true)
            .eq('category', category)
            .neq('slug', excludeSlug)
            .order('published_at', { ascending: false })
            .limit(limit)

        if (error) {
            console.error('Error fetching related berita:', error)
            return []
        }
        return data || []
    }

    const getCategories = async () => {
        const { data, error } = await supabase
            .from('desaweb_berita')
            .select('category')
            .eq('is_published', true)

        if (error) {
            console.error('Error fetching categories:', error)
            return []
        }

        const categories = [...new Set(data?.map((d: any) => d.category) || [])]
        return categories
    }

    const incrementViews = async (id: string) => {
        const { error } = await supabase.rpc('desaweb_increment_berita_views', { berita_id: id } as any)
        if (error) console.warn('Failed to increment views:', error)
    }

    return {
        getBeritaList,
        getBeritaBySlug,
        getLatestBerita,
        getRelatedBerita,
        getCategories,
        incrementViews
    }
}
