import { useSupabaseClient } from '#imports'

export const useVillage = () => {
    const supabase = useSupabaseClient()

    const getInfo = async (key: string) => {
        const { data, error } = await supabase
            .from('desaweb_info_desa')
            .select('value')
            .eq('key', key)
            .single()

        if (error) {
            console.error('Error fetching info:', error)
            return null
        }
        return (data as any)?.value
    }

    const getAllInfo = async () => {
        const { data, error } = await supabase
            .from('desaweb_info_desa')
            .select('key, value')

        if (error) {
            console.error('Error fetching all info:', error)
            return {}
        }

        const info: Record<string, string> = {}
        data?.forEach((item: any) => {
            info[item.key] = item.value
        })
        return info
    }

    const getPerangkatDesa = async () => {
        const { data, error } = await supabase
            .from('desaweb_perangkat_desa')
            .select('*')
            .eq('is_active', true)
            .order('sort_order')

        if (error) {
            console.error('Error fetching perangkat desa:', error)
            return []
        }
        return data || []
    }

    const getPopulationStats = async (tahun?: number) => {
        let query = supabase
            .from('desaweb_statistik_penduduk')
            .select('*')
            .order('tahun', { ascending: false })

        if (tahun) {
            query = query.eq('tahun', tahun)
        }

        const { data, error } = await query.limit(1).single()

        if (error) {
            console.error('Error fetching population stats:', error)
            return null
        }
        return data
    }

    const getGallery = async (options?: {
        category?: string
        limit?: number
        featuredOnly?: boolean
    }) => {
        let query = supabase
            .from('desaweb_galeri')
            .select('*')
            .order('sort_order')

        if (options?.category) {
            query = query.eq('category', options.category)
        }

        if (options?.featuredOnly) {
            query = query.eq('is_featured', true)
        }

        if (options?.limit) {
            query = query.limit(options.limit)
        }

        const { data, error } = await query

        if (error) {
            console.error('Error fetching gallery:', error)
            return []
        }
        return data || []
    }

    const submitContactMessage = async (message: {
        nama: string
        email: string
        telepon?: string
        subjek?: string
        pesan: string
    }) => {
        const { data, error } = await supabase
            .from('desaweb_pesan_kontak')
            .insert([message] as any)
            .select()
            .single()

        if (error) {
            console.error('Error submitting contact message:', error)
            return { success: false, error: error.message }
        }
        return { success: true, data }
    }

    return {
        getInfo,
        getAllInfo,
        getPerangkatDesa,
        getPopulationStats,
        getGallery,
        submitContactMessage
    }
}
