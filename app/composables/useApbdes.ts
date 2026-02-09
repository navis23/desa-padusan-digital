import { useSupabaseClient } from '#imports'

export const useApbdes = () => {
    const supabase = useSupabaseClient()

    const getApbdesTahun = async (tahun: number) => {
        const { data, error } = await supabase
            .from('desaweb_apbdes_tahun')
            .select('*')
            .eq('tahun', tahun)
            .single()

        if (error) {
            console.error('Error fetching APBDes tahun:', error)
            return null
        }
        return data
    }

    const getAvailableYears = async () => {
        const { data, error } = await supabase
            .from('desaweb_apbdes_tahun')
            .select('tahun')
            .order('tahun', { ascending: false })

        if (error) {
            console.error('Error fetching available years:', error)
            return []
        }
        return (data as any[])?.map((d: any) => d.tahun) || []
    }

    const getPendapatan = async (tahunId: string) => {
        const { data, error } = await supabase
            .from('desaweb_apbdes_pendapatan')
            .select('*')
            .eq('tahun_id', tahunId)
            .order('sort_order')

        if (error) {
            console.error('Error fetching pendapatan:', error)
            return []
        }
        return data || []
    }

    const getBelanja = async (tahunId: string) => {
        const { data, error } = await supabase
            .from('desaweb_apbdes_belanja')
            .select('*')
            .eq('tahun_id', tahunId)
            .order('sort_order')

        if (error) {
            console.error('Error fetching belanja:', error)
            return []
        }
        return data || []
    }

    const getPembiayaan = async (tahunId: string) => {
        const { data, error } = await supabase
            .from('desaweb_apbdes_pembiayaan')
            .select('*')
            .eq('tahun_id', tahunId)

        if (error) {
            console.error('Error fetching pembiayaan:', error)
            return []
        }
        return data || []
    }

    const getCompleteApbdes = async (tahun: number) => {
        const tahunData = await getApbdesTahun(tahun)
        if (!tahunData) return null

        const [pendapatan, belanja, pembiayaan] = await Promise.all([
            getPendapatan((tahunData as any).id),
            getBelanja((tahunData as any).id),
            getPembiayaan((tahunData as any).id)
        ])

        return {
            ...(tahunData as any),
            pendapatan: {
                pades: pendapatan.filter((p: any) => p.kategori === 'pades'),
                transfer: pendapatan.filter((p: any) => p.kategori === 'transfer'),
                lain_lain: pendapatan.filter((p: any) => p.kategori === 'lain_lain'),
            },
            belanja,
            pembiayaan: {
                penerimaan: pembiayaan.filter((p: any) => p.jenis === 'penerimaan'),
                pengeluaran: pembiayaan.filter((p: any) => p.jenis === 'pengeluaran'),
            }
        }
    }

    return {
        getApbdesTahun,
        getAvailableYears,
        getPendapatan,
        getBelanja,
        getPembiayaan,
        getCompleteApbdes
    }
}
