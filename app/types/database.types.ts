export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export interface Database {
  public: {
    Tables: {
      desaweb_info_desa: {
        Row: {
          id: string
          key: string
          value: string | null
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          key: string
          value?: string | null
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          key?: string
          value?: string | null
          created_at?: string
          updated_at?: string
        }
      }
      desaweb_perangkat_desa: {
        Row: {
          id: string
          nama: string
          jabatan: string
          foto_url: string | null
          nip: string | null
          telepon: string | null
          sort_order: number
          is_active: boolean
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          nama: string
          jabatan: string
          foto_url?: string | null
          nip?: string | null
          telepon?: string | null
          sort_order?: number
          is_active?: boolean
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          nama?: string
          jabatan?: string
          foto_url?: string | null
          nip?: string | null
          telepon?: string | null
          sort_order?: number
          is_active?: boolean
          created_at?: string
          updated_at?: string
        }
      }
      desaweb_statistik_penduduk: {
        Row: {
          id: string
          tahun: number
          total_penduduk: number
          laki_laki: number
          perempuan: number
          kepala_keluarga: number | null
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          tahun: number
          total_penduduk: number
          laki_laki: number
          perempuan: number
          kepala_keluarga?: number | null
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          tahun?: number
          total_penduduk?: number
          laki_laki?: number
          perempuan?: number
          kepala_keluarga?: number | null
          created_at?: string
          updated_at?: string
        }
      }
      desaweb_apbdes_tahun: {
        Row: {
          id: string
          tahun: number
          total_pendapatan: number
          total_belanja: number
          total_pembiayaan_penerimaan: number | null
          total_pembiayaan_pengeluaran: number | null
          status: string | null
          perdes_nomor: string | null
          perdes_tanggal: string | null
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          tahun: number
          total_pendapatan?: number
          total_belanja?: number
          total_pembiayaan_penerimaan?: number | null
          total_pembiayaan_pengeluaran?: number | null
          status?: string | null
          perdes_nomor?: string | null
          perdes_tanggal?: string | null
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          tahun?: number
          total_pendapatan?: number
          total_belanja?: number
          total_pembiayaan_penerimaan?: number | null
          total_pembiayaan_pengeluaran?: number | null
          status?: string | null
          perdes_nomor?: string | null
          perdes_tanggal?: string | null
          created_at?: string
          updated_at?: string
        }
      }
      desaweb_apbdes_pendapatan: {
        Row: {
          id: string
          tahun_id: string
          kategori: string
          jenis: string
          anggaran: number
          realisasi: number | null
          keterangan: string | null
          sort_order: number
          created_at: string
        }
        Insert: {
          id?: string
          tahun_id: string
          kategori: string
          jenis: string
          anggaran?: number
          realisasi?: number | null
          keterangan?: string | null
          sort_order?: number
          created_at?: string
        }
        Update: {
          id?: string
          tahun_id?: string
          kategori?: string
          jenis?: string
          anggaran?: number
          realisasi?: number | null
          keterangan?: string | null
          sort_order?: number
          created_at?: string
        }
      }
      desaweb_apbdes_belanja: {
        Row: {
          id: string
          tahun_id: string
          bidang: string
          program: string
          kegiatan: string | null
          anggaran: number
          realisasi: number | null
          keterangan: string | null
          sort_order: number
          created_at: string
        }
        Insert: {
          id?: string
          tahun_id: string
          bidang: string
          program: string
          kegiatan?: string | null
          anggaran?: number
          realisasi?: number | null
          keterangan?: string | null
          sort_order?: number
          created_at?: string
        }
        Update: {
          id?: string
          tahun_id?: string
          bidang?: string
          program?: string
          kegiatan?: string | null
          anggaran?: number
          realisasi?: number | null
          keterangan?: string | null
          sort_order?: number
          created_at?: string
        }
      }
      desaweb_apbdes_pembiayaan: {
        Row: {
          id: string
          tahun_id: string
          jenis: string
          uraian: string
          anggaran: number
          realisasi: number | null
          keterangan: string | null
          created_at: string
        }
        Insert: {
          id?: string
          tahun_id: string
          jenis: string
          uraian: string
          anggaran?: number
          realisasi?: number | null
          keterangan?: string | null
          created_at?: string
        }
        Update: {
          id?: string
          tahun_id?: string
          jenis?: string
          uraian?: string
          anggaran?: number
          realisasi?: number | null
          keterangan?: string | null
          created_at?: string
        }
      }
      desaweb_berita: {
        Row: {
          id: string
          slug: string
          title: string
          excerpt: string | null
          content: string
          image_url: string | null
          category: string
          author: string
          author_role: string
          tags: string[] | null
          is_published: boolean
          published_at: string | null
          views: number
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          slug: string
          title: string
          excerpt?: string | null
          content: string
          image_url?: string | null
          category: string
          author?: string
          author_role?: string
          tags?: string[] | null
          is_published?: boolean
          published_at?: string | null
          views?: number
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          slug?: string
          title?: string
          excerpt?: string | null
          content?: string
          image_url?: string | null
          category?: string
          author?: string
          author_role?: string
          tags?: string[] | null
          is_published?: boolean
          published_at?: string | null
          views?: number
          created_at?: string
          updated_at?: string
        }
      }
      desaweb_potensi: {
        Row: {
          id: string
          slug: string
          title: string
          category: string
          description: string | null
          content: string | null
          tags: string[] | null
          stats: Json | null
          gradient_class: string
          image_url: string | null
          is_featured: boolean
          sort_order: number
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          slug: string
          title: string
          category: string
          description?: string | null
          content?: string | null
          tags?: string[] | null
          stats?: Json | null
          gradient_class?: string
          image_url?: string | null
          is_featured?: boolean
          sort_order?: number
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          slug?: string
          title?: string
          category?: string
          description?: string | null
          content?: string | null
          tags?: string[] | null
          stats?: Json | null
          gradient_class?: string
          image_url?: string | null
          is_featured?: boolean
          sort_order?: number
          created_at?: string
          updated_at?: string
        }
      }
      desaweb_galeri: {
        Row: {
          id: string
          title: string
          description: string | null
          image_url: string
          thumbnail_url: string | null
          category: string | null
          is_featured: boolean
          sort_order: number
          created_at: string
        }
        Insert: {
          id?: string
          title: string
          description?: string | null
          image_url: string
          thumbnail_url?: string | null
          category?: string | null
          is_featured?: boolean
          sort_order?: number
          created_at?: string
        }
        Update: {
          id?: string
          title?: string
          description?: string | null
          image_url?: string
          thumbnail_url?: string | null
          category?: string | null
          is_featured?: boolean
          sort_order?: number
          created_at?: string
        }
      }
      desaweb_pesan_kontak: {
        Row: {
          id: string
          nama: string
          email: string
          telepon: string | null
          subjek: string | null
          pesan: string
          is_read: boolean
          replied_at: string | null
          created_at: string
        }
        Insert: {
          id?: string
          nama: string
          email: string
          telepon?: string | null
          subjek?: string | null
          pesan: string
          is_read?: boolean
          replied_at?: string | null
          created_at?: string
        }
        Update: {
          id?: string
          nama?: string
          email?: string
          telepon?: string | null
          subjek?: string | null
          pesan?: string
          is_read?: boolean
          replied_at?: string | null
          created_at?: string
        }
      }
    }
    Functions: {
      desaweb_increment_berita_views: {
        Args: {
          berita_id: string
        }
        Returns: undefined
      }
    }
  }
}

// Convenience types
export type InfoDesa = Database['public']['Tables']['desaweb_info_desa']['Row']
export type PerangkatDesa = Database['public']['Tables']['desaweb_perangkat_desa']['Row']
export type StatistikPenduduk = Database['public']['Tables']['desaweb_statistik_penduduk']['Row']
export type ApbdesTahun = Database['public']['Tables']['desaweb_apbdes_tahun']['Row']
export type ApbdesPendapatan = Database['public']['Tables']['desaweb_apbdes_pendapatan']['Row']
export type ApbdesBelanja = Database['public']['Tables']['desaweb_apbdes_belanja']['Row']
export type ApbdesPembiayaan = Database['public']['Tables']['desaweb_apbdes_pembiayaan']['Row']
export type Berita = Database['public']['Tables']['desaweb_berita']['Row']
export type Potensi = Database['public']['Tables']['desaweb_potensi']['Row']
export type Galeri = Database['public']['Tables']['desaweb_galeri']['Row']
export type PesanKontak = Database['public']['Tables']['desaweb_pesan_kontak']['Row']