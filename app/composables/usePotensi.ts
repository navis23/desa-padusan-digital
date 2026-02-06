import { useSupabaseClient } from '#imports'

export const usePotensi = () => {
    const supabase = useSupabaseClient()

    const getPotensiList = async (category?: string) => {
        let query = supabase
            .from('desaweb_potensi')
            .select('*')
            .order('sort_order')

        if (category) {
            query = query.eq('category', category)
        }

        const { data, error } = await query

        if (error) {
            console.error('Error fetching potensi list:', error)
            return []
        }
        return data || []
    }

    const getPotensiBySlug = async (slug: string) => {
        const { data, error } = await supabase
            .from('desaweb_potensi')
            .select('*')
            .eq('slug', slug)
            .single()

        if (error) {
            console.error('Error fetching potensi by slug:', error)
            return null
        }
        return data
    }

    const getFeaturedPotensi = async (limit: number = 6) => {
        const { data, error } = await supabase
            .from('desaweb_potensi')
            .select('id, slug, title, category, description, gradient_class')
            .eq('is_featured', true)
            .order('sort_order')
            .limit(limit)

        if (error) {
            console.error('Error fetching featured potensi:', error)
            return []
        }
        return data || []
    }

    const getRelatedPotensi = async (category: string, excludeSlug: string, limit: number = 3) => {
        const { data, error } = await supabase
            .from('desaweb_potensi')
            .select('id, slug, title, category, gradient_class')
            .eq('category', category)
            .neq('slug', excludeSlug)
            .order('sort_order')
            .limit(limit)

        if (error) {
            console.error('Error fetching related potensi:', error)
            return []
        }
        return data || []
    }

    const getCategories = async () => {
        const { data, error } = await supabase
            .from('desaweb_potensi')
            .select('category')

        if (error) {
            console.error('Error fetching categories:', error)
            return []
        }

        const categories = [...new Set(data?.map((d: any) => d.category) || [])]
        return categories
    }

    return {
        getPotensiList,
        getPotensiBySlug,
        getFeaturedPotensi,
        getRelatedPotensi,
        getCategories
    }
}
