-- =====================================================
-- Village Web Database Schema for Supabase
-- All tables prefixed with desaweb_
-- =====================================================

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =====================================================
-- 1. Village Information
-- =====================================================
CREATE TABLE IF NOT EXISTS desaweb_info_desa (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    key VARCHAR(100) UNIQUE NOT NULL,
    value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =====================================================
-- 2. Village Officials
-- =====================================================
CREATE TABLE IF NOT EXISTS desaweb_perangkat_desa (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    nama VARCHAR(200) NOT NULL,
    jabatan VARCHAR(100) NOT NULL,
    foto_url TEXT,
    nip VARCHAR(50),
    telepon VARCHAR(20),
    sort_order INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =====================================================
-- 3. Population Statistics
-- =====================================================
CREATE TABLE IF NOT EXISTS desaweb_statistik_penduduk (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    tahun INTEGER NOT NULL,
    total_penduduk INTEGER NOT NULL,
    laki_laki INTEGER NOT NULL,
    perempuan INTEGER NOT NULL,
    kepala_keluarga INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(tahun)
);

-- =====================================================
-- 4. APBDes Tables
-- =====================================================
CREATE TABLE IF NOT EXISTS desaweb_apbdes_tahun (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    tahun INTEGER UNIQUE NOT NULL,
    total_pendapatan BIGINT NOT NULL DEFAULT 0,
    total_belanja BIGINT NOT NULL DEFAULT 0,
    total_pembiayaan_penerimaan BIGINT DEFAULT 0,
    total_pembiayaan_pengeluaran BIGINT DEFAULT 0,
    status VARCHAR(50) DEFAULT 'draft',
    perdes_nomor VARCHAR(50),
    perdes_tanggal DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS desaweb_apbdes_pendapatan (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    tahun_id UUID NOT NULL REFERENCES desaweb_apbdes_tahun(id) ON DELETE CASCADE,
    kategori VARCHAR(50) NOT NULL,
    jenis VARCHAR(200) NOT NULL,
    anggaran BIGINT NOT NULL DEFAULT 0,
    realisasi BIGINT DEFAULT 0,
    keterangan TEXT,
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS desaweb_apbdes_belanja (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    tahun_id UUID NOT NULL REFERENCES desaweb_apbdes_tahun(id) ON DELETE CASCADE,
    bidang VARCHAR(100) NOT NULL,
    program VARCHAR(200) NOT NULL,
    kegiatan TEXT,
    anggaran BIGINT NOT NULL DEFAULT 0,
    realisasi BIGINT DEFAULT 0,
    keterangan TEXT,
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS desaweb_apbdes_pembiayaan (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    tahun_id UUID NOT NULL REFERENCES desaweb_apbdes_tahun(id) ON DELETE CASCADE,
    jenis VARCHAR(50) NOT NULL,
    uraian VARCHAR(200) NOT NULL,
    anggaran BIGINT NOT NULL DEFAULT 0,
    realisasi BIGINT DEFAULT 0,
    keterangan TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =====================================================
-- 5. News/Berita
-- =====================================================
CREATE TABLE IF NOT EXISTS desaweb_berita (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    slug VARCHAR(200) UNIQUE NOT NULL,
    title VARCHAR(500) NOT NULL,
    excerpt TEXT,
    content TEXT NOT NULL,
    image_url TEXT,
    category VARCHAR(100) NOT NULL,
    author VARCHAR(200) DEFAULT 'Admin Desa',
    author_role VARCHAR(100) DEFAULT 'Pengelola Website',
    tags TEXT[],
    is_published BOOLEAN DEFAULT false,
    published_at TIMESTAMP WITH TIME ZONE,
    views INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_desaweb_berita_slug ON desaweb_berita(slug);
CREATE INDEX IF NOT EXISTS idx_desaweb_berita_published ON desaweb_berita(is_published, published_at DESC);

-- =====================================================
-- 6. Village Potentials
-- =====================================================
CREATE TABLE IF NOT EXISTS desaweb_potensi (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    slug VARCHAR(200) UNIQUE NOT NULL,
    title VARCHAR(500) NOT NULL,
    category VARCHAR(100) NOT NULL,
    description TEXT,
    content TEXT,
    tags TEXT[],
    stats JSONB,
    gradient_class VARCHAR(100) DEFAULT 'from-emerald-400 to-green-600',
    is_featured BOOLEAN DEFAULT false,
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_desaweb_potensi_slug ON desaweb_potensi(slug);

-- =====================================================
-- 7. Gallery
-- =====================================================
CREATE TABLE IF NOT EXISTS desaweb_galeri (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    image_url TEXT NOT NULL,
    thumbnail_url TEXT,
    category VARCHAR(100),
    is_featured BOOLEAN DEFAULT false,
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =====================================================
-- 8. Contact Messages
-- =====================================================
CREATE TABLE IF NOT EXISTS desaweb_pesan_kontak (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    nama VARCHAR(200) NOT NULL,
    email VARCHAR(200) NOT NULL,
    telepon VARCHAR(20),
    subjek VARCHAR(300),
    pesan TEXT NOT NULL,
    is_read BOOLEAN DEFAULT false,
    replied_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =====================================================
-- Functions
-- =====================================================
CREATE OR REPLACE FUNCTION desaweb_increment_berita_views(berita_id UUID)
RETURNS void AS $$
BEGIN
    UPDATE desaweb_berita SET views = views + 1 WHERE id = berita_id;
END;
$$ LANGUAGE plpgsql;

-- =====================================================
-- Row Level Security
-- =====================================================
ALTER TABLE desaweb_info_desa ENABLE ROW LEVEL SECURITY;
ALTER TABLE desaweb_perangkat_desa ENABLE ROW LEVEL SECURITY;
ALTER TABLE desaweb_statistik_penduduk ENABLE ROW LEVEL SECURITY;
ALTER TABLE desaweb_apbdes_tahun ENABLE ROW LEVEL SECURITY;
ALTER TABLE desaweb_apbdes_pendapatan ENABLE ROW LEVEL SECURITY;
ALTER TABLE desaweb_apbdes_belanja ENABLE ROW LEVEL SECURITY;
ALTER TABLE desaweb_apbdes_pembiayaan ENABLE ROW LEVEL SECURITY;
ALTER TABLE desaweb_berita ENABLE ROW LEVEL SECURITY;
ALTER TABLE desaweb_potensi ENABLE ROW LEVEL SECURITY;
ALTER TABLE desaweb_galeri ENABLE ROW LEVEL SECURITY;
ALTER TABLE desaweb_pesan_kontak ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Public read" ON desaweb_info_desa FOR SELECT USING (true);
CREATE POLICY "Public read" ON desaweb_perangkat_desa FOR SELECT USING (is_active = true);
CREATE POLICY "Public read" ON desaweb_statistik_penduduk FOR SELECT USING (true);
CREATE POLICY "Public read" ON desaweb_apbdes_tahun FOR SELECT USING (true);
CREATE POLICY "Public read" ON desaweb_apbdes_pendapatan FOR SELECT USING (true);
CREATE POLICY "Public read" ON desaweb_apbdes_belanja FOR SELECT USING (true);
CREATE POLICY "Public read" ON desaweb_apbdes_pembiayaan FOR SELECT USING (true);
CREATE POLICY "Public read" ON desaweb_berita FOR SELECT USING (is_published = true);
CREATE POLICY "Public read" ON desaweb_potensi FOR SELECT USING (true);
CREATE POLICY "Public read" ON desaweb_galeri FOR SELECT USING (true);
CREATE POLICY "Public insert" ON desaweb_pesan_kontak FOR INSERT WITH CHECK (true);

-- =====================================================
-- DUMMY DATA
-- =====================================================

-- Info Desa
INSERT INTO desaweb_info_desa (key, value) VALUES
    ('nama_desa', 'Desa Sukamaju'),
    ('kecamatan', 'Kecamatan Cianjur Selatan'),
    ('kabupaten', 'Kabupaten Cianjur'),
    ('provinsi', 'Jawa Barat'),
    ('kode_pos', '43253'),
    ('telepon', '(0263) 123-4567'),
    ('email', 'desa.sukamaju@cianjur.go.id'),
    ('alamat', 'Jl. Raya Sukamaju No. 01, RT 01/RW 01'),
    ('visi', 'Mewujudkan Desa Sukamaju yang Mandiri, Sejahtera, dan Berbudaya melalui Pembangunan Berkelanjutan'),
    ('misi', '1. Meningkatkan kualitas pelayanan publik berbasis teknologi\n2. Mengembangkan ekonomi kerakyatan melalui BUMDes\n3. Melestarikan budaya dan kearifan lokal\n4. Membangun infrastruktur desa yang berkualitas\n5. Meningkatkan kualitas SDM masyarakat'),
    ('kepala_desa', 'H. Ahmad Sudirman, S.Sos'),
    ('sekretaris_desa', 'Ibu Siti Rahayu, S.Pd'),
    ('luas_wilayah', '1.250 Hektar'),
    ('jumlah_dusun', '4 Dusun'),
    ('jumlah_rt', '24 RT'),
    ('jumlah_rw', '6 RW');

-- Perangkat Desa
INSERT INTO desaweb_perangkat_desa (nama, jabatan, nip, telepon, sort_order) VALUES
    ('H. Ahmad Sudirman, S.Sos', 'Kepala Desa', '19750315 200501 1 001', '081234567890', 1),
    ('Siti Rahayu, S.Pd', 'Sekretaris Desa', '19800420 200801 2 002', '081234567891', 2),
    ('Bambang Hermawan', 'Kaur Keuangan', '19850612 201001 1 003', '081234567892', 3),
    ('Dewi Lestari, A.Md', 'Kaur Perencanaan', '19880815 201201 2 004', '081234567893', 4),
    ('Agus Setiawan', 'Kaur TU & Umum', '19780310 200601 1 005', '081234567894', 5),
    ('Hendra Kusuma', 'Kasi Pemerintahan', '19820905 200901 1 006', '081234567895', 6),
    ('Sri Wahyuni', 'Kasi Kesejahteraan', '19850720 201101 2 007', '081234567896', 7),
    ('Joko Santoso', 'Kasi Pelayanan', '19790225 200701 1 008', '081234567897', 8),
    ('Ratna Dewi', 'Kepala Dusun I', NULL, '081234567898', 9),
    ('Budi Hartono', 'Kepala Dusun II', NULL, '081234567899', 10),
    ('Surya Pratama', 'Kepala Dusun III', NULL, '081234567800', 11),
    ('Eko Prasetyo', 'Kepala Dusun IV', NULL, '081234567801', 12);

-- Statistik Penduduk
INSERT INTO desaweb_statistik_penduduk (tahun, total_penduduk, laki_laki, perempuan, kepala_keluarga) VALUES
    (2026, 4523, 2287, 2236, 1240),
    (2025, 4450, 2250, 2200, 1220),
    (2024, 4380, 2210, 2170, 1200),
    (2023, 4310, 2175, 2135, 1180);

-- APBDes 2026
DO $$
DECLARE
    tahun_id UUID;
BEGIN
    INSERT INTO desaweb_apbdes_tahun (tahun, total_pendapatan, total_belanja, total_pembiayaan_penerimaan, total_pembiayaan_pengeluaran, status, perdes_nomor, perdes_tanggal)
    VALUES (2026, 1850000000, 1720000000, 75000000, 50000000, 'approved', 'Perdes No. 5/2025', '2025-12-28')
    RETURNING id INTO tahun_id;
    
    INSERT INTO desaweb_apbdes_pendapatan (tahun_id, kategori, jenis, anggaran, realisasi, sort_order) VALUES
        (tahun_id, 'pades', 'Hasil Usaha BUMDes Maju Bersama', 80000000, 75000000, 1),
        (tahun_id, 'pades', 'Hasil Sewa Tanah Kas Desa', 35000000, 32000000, 2),
        (tahun_id, 'pades', 'Hasil Pengelolaan Pasar Desa', 20000000, 18000000, 3),
        (tahun_id, 'pades', 'Swadaya, Partisipasi & Gotong Royong', 15000000, 15000000, 4),
        (tahun_id, 'transfer', 'Dana Desa (DD) dari APBN', 1200000000, 1200000000, 5),
        (tahun_id, 'transfer', 'Alokasi Dana Desa (ADD)', 250000000, 250000000, 6),
        (tahun_id, 'transfer', 'Bagi Hasil Pajak Daerah', 60000000, 55000000, 7),
        (tahun_id, 'transfer', 'Bagi Hasil Retribusi Daerah', 40000000, 40000000, 8),
        (tahun_id, 'transfer', 'Bantuan Keuangan Provinsi', 50000000, 50000000, 9),
        (tahun_id, 'transfer', 'Bantuan Keuangan Kabupaten', 50000000, 50000000, 10),
        (tahun_id, 'lain_lain', 'Hibah dari PT. Sinar Mas Agro', 30000000, 28000000, 11),
        (tahun_id, 'lain_lain', 'Sumbangan Pihak Ketiga', 20000000, 18000000, 12);
    
    INSERT INTO desaweb_apbdes_belanja (tahun_id, bidang, program, anggaran, realisasi, sort_order) VALUES
        (tahun_id, 'pemerintahan', 'Penyelenggaraan Pemerintahan Desa', 258000000, 240000000, 1),
        (tahun_id, 'pembangunan', 'Pelaksanaan Pembangunan Desa', 688000000, 650000000, 2),
        (tahun_id, 'pembinaan', 'Pembinaan Kemasyarakatan', 258000000, 230000000, 3),
        (tahun_id, 'pemberdayaan', 'Pemberdayaan Masyarakat', 344000000, 320000000, 4),
        (tahun_id, 'bencana', 'Penanggulangan Bencana & Darurat', 172000000, 150000000, 5);
    
    INSERT INTO desaweb_apbdes_pembiayaan (tahun_id, jenis, uraian, anggaran, realisasi) VALUES
        (tahun_id, 'penerimaan', 'SiLPA Tahun 2025', 50000000, 50000000),
        (tahun_id, 'penerimaan', 'Pencairan Dana Cadangan', 25000000, 25000000),
        (tahun_id, 'pengeluaran', 'Penyertaan Modal BUMDes', 30000000, 30000000),
        (tahun_id, 'pengeluaran', 'Pembentukan Dana Cadangan', 20000000, 20000000);
END $$;

-- Berita
INSERT INTO desaweb_berita (slug, title, excerpt, content, category, tags, is_published, published_at, views) VALUES
    ('musrenbangdes-2027', 'Musyawarah Perencanaan Pembangunan Desa Tahun 2027', 
     'Masyarakat desa berkumpul untuk membahas prioritas pembangunan tahun depan demi kemajuan bersama.',
     '<p>Bertempat di Balai Desa Sukamaju, pada hari Minggu tanggal 12 Oktober 2026, telah dilaksanakan Musyawarah Perencanaan Pembangunan Desa (Musrenbangdes) untuk tahun anggaran 2027.</p><h3>Prioritas Pembangunan 2027</h3><ul><li>Pembangunan jalan rabat beton Dusun III sepanjang 800 meter</li><li>Renovasi gedung PAUD Tunas Harapan</li><li>Pembangunan MCK komunal di Dusun IV</li><li>Pengadaan pompa air untuk irigasi pertanian</li></ul><p>Musrenbang ditutup dengan penandatanganan berita acara oleh seluruh peserta.</p>',
     'Pembangunan', ARRAY['Musrenbang', 'Pembangunan', 'Partisipasi'], true, NOW() - INTERVAL '2 days', 245),
    
    ('penyaluran-blt-tahap-3', 'Penyaluran Bantuan Langsung Tunai (BLT) Dana Desa Tahap III',
     'Pemerintah desa kembali menyalurkan bantuan kepada 150 KPM yang membutuhkan.',
     '<p>Pemerintah Desa Sukamaju telah menyalurkan Bantuan Langsung Tunai (BLT) Dana Desa tahap ketiga kepada 150 Keluarga Penerima Manfaat (KPM).</p><p>Setiap KPM menerima bantuan sebesar Rp 300.000 per bulan selama 3 bulan. Total anggaran yang disalurkan pada tahap ini mencapai Rp 135 juta.</p><h3>Kriteria Penerima</h3><ul><li>Keluarga miskin berdasarkan data DTKS</li><li>Kehilangan pekerjaan akibat pandemi</li><li>Kepala keluarga meninggal</li></ul>',
     'Sosial', ARRAY['BLT', 'Bantuan', 'Dana Desa'], true, NOW() - INTERVAL '5 days', 312),
    
    ('gotong-royong-irigasi', 'Gotong Royong Membersihkan Saluran Irigasi Desa',
     'Warga desa bahu-membahu membersihkan saluran irigasi menjelang musim tanam.',
     '<p>Sebanyak 200 warga dari keempat dusun di Desa Sukamaju mengikuti kegiatan gotong royong membersihkan saluran irigasi sepanjang 3 kilometer.</p><p>Kegiatan ini rutin dilaksanakan menjelang musim tanam untuk memastikan pasokan air ke sawah-sawah warga berjalan lancar.</p><p>Kepala Desa H. Ahmad Sudirman turut hadir dan ikut serta dalam kegiatan ini sebagai bentuk dukungan terhadap pertanian desa.</p>',
     'Kegiatan', ARRAY['Gotong Royong', 'Irigasi', 'Pertanian'], true, NOW() - INTERVAL '10 days', 189),
    
    ('pelatihan-digital-marketing', 'Pelatihan Digital Marketing untuk UMKM Desa',
     'Sebanyak 50 pelaku UMKM desa mengikuti pelatihan pemasaran digital.',
     '<p>Desa Sukamaju bekerja sama dengan Dinas Koperasi dan UMKM Kabupaten Cianjur menyelenggarakan pelatihan digital marketing bagi pelaku UMKM desa.</p><h3>Materi Pelatihan</h3><ul><li>Pembuatan akun marketplace (Tokopedia, Shopee)</li><li>Fotografi produk dengan smartphone</li><li>Strategi promosi di media sosial</li><li>Manajemen pesanan dan pengiriman</li></ul><p>Peserta diharapkan dapat memasarkan produknya secara online setelah pelatihan ini.</p>',
     'Kegiatan', ARRAY['Pelatihan', 'Digital', 'UMKM'], true, NOW() - INTERVAL '15 days', 278),
    
    ('jadwal-posyandu-oktober', 'Pengumuman Jadwal Posyandu Bulan November 2026',
     'Pemerintah desa mengumumkan jadwal pelaksanaan posyandu di setiap dusun.',
     '<p>Berikut jadwal pelaksanaan Posyandu di Desa Sukamaju bulan November 2026:</p><h3>Jadwal Posyandu</h3><ul><li>Dusun I (Posyandu Melati): Rabu, 6 November 2026</li><li>Dusun II (Posyandu Mawar): Kamis, 7 November 2026</li><li>Dusun III (Posyandu Dahlia): Jumat, 8 November 2026</li><li>Dusun IV (Posyandu Anggrek): Sabtu, 9 November 2026</li></ul><p>Waktu: 08.00 - 12.00 WIB. Harap membawa buku KIA dan KMS.</p>',
     'Pengumuman', ARRAY['Posyandu', 'Kesehatan', 'Jadwal'], true, NOW() - INTERVAL '20 days', 156),
    
    ('peresmian-jalan-desa', 'Peresmian Jalan Rabat Beton Hasil Dana Desa 2026',
     'Kepala desa meresmikan jalan beton sepanjang 2 kilometer di Dusun II.',
     '<p>Bupati Cianjur, Dr. H. Herman Suherman, M.Pd., beserta Kepala Desa Sukamaju meresmikan jalan rabat beton sepanjang 2 kilometer yang menghubungkan Dusun II dengan jalan raya kabupaten.</p><p>Pembangunan ini menghabiskan anggaran Dana Desa sebesar Rp 450 juta dan dikerjakan secara swakelola oleh masyarakat.</p><h3>Manfaat</h3><ul><li>Memperlancar transportasi hasil pertanian</li><li>Mempercepat akses ke fasilitas kesehatan</li><li>Meningkatkan nilai jual tanah di sekitar jalan</li></ul>',
     'Pembangunan', ARRAY['Infrastruktur', 'Jalan', 'Dana Desa'], true, NOW() - INTERVAL '25 days', 423),
    
    ('lomba-17-agustus', 'Kemeriahan Lomba 17 Agustus di Desa Sukamaju',
     'Berbagai lomba tradisional digelar dalam rangka memperingati HUT RI ke-81.',
     '<p>Dalam rangka memperingati HUT Kemerdekaan RI ke-81, Desa Sukamaju menggelar berbagai lomba tradisional yang diikuti oleh warga dari seluruh dusun.</p><h3>Lomba yang Digelar</h3><ul><li>Panjat pinang berhadiah</li><li>Tarik tambang antar RT</li><li>Balap karung</li><li>Makan kerupuk</li><li>Lomba masak untuk ibu-ibu</li></ul><p>Total hadiah yang disediakan mencapai Rp 15 juta.</p>',
     'Kegiatan', ARRAY['HUT RI', 'Lomba', 'Tradisional'], true, NOW() - INTERVAL '90 days', 567),
    
    ('vaksinasi-covid-booster', 'Vaksinasi COVID-19 Booster Kedua di Puskesmas Pembantu Desa',
     'Puskesmas pembantu desa menyediakan 500 dosis vaksin booster kedua.',
     '<p>Puskesmas Pembantu Desa Sukamaju menyediakan layanan vaksinasi COVID-19 booster kedua bagi seluruh warga yang memenuhi syarat.</p><p>Syarat: Sudah menerima booster pertama minimal 6 bulan yang lalu. Membawa KTP dan kartu vaksinasi.</p><p>Waktu: Senin - Jumat, 08.00 - 14.00 WIB. Gratis untuk seluruh warga.</p>',
     'Kesehatan', ARRAY['Vaksinasi', 'COVID-19', 'Kesehatan'], true, NOW() - INTERVAL '45 days', 234);

-- Potensi
INSERT INTO desaweb_potensi (slug, title, category, description, content, tags, stats, gradient_class, is_featured, sort_order) VALUES
    ('pertanian-padi-organik', 'Pertanian Padi Organik', 'Pertanian',
     'Lahan pertanian padi organik seluas 450 hektar dengan sistem irigasi modern yang menghasilkan beras berkualitas tinggi.',
     '<p>Desa Sukamaju memiliki lahan pertanian padi organik yang membentang seluas 450 hektar. Pertanian organik ini telah dikembangkan sejak tahun 2018 dan kini menjadi salah satu kebanggaan masyarakat desa.</p><h3>Keunggulan Beras Organik Sukamaju</h3><ul><li>100% bebas pestisida dan bahan kimia</li><li>Kaya akan nutrisi dan serat alami</li><li>Rasa pulen dengan aroma khas</li><li>Proses budidaya ramah lingkungan</li></ul><h3>Pemasaran</h3><p>Hasil panen dipasarkan melalui BUMDes ke berbagai kota di Jawa Barat. Beberapa hotel dan restoran premium di Jakarta juga menjadi pelanggan tetap.</p>',
     ARRAY['Organik', 'Padi', 'Irigasi', 'Ekspor'],
     '{"luas": "450 Ha", "kelompok_tani": "12", "produksi": "1.800 Ton/Tahun", "petani": "320"}',
     'from-emerald-400 to-green-600', true, 1),
    
    ('wisata-curug-cilember', 'Wisata Air Terjun Curug Cilember', 'Pariwisata',
     'Air terjun setinggi 35 meter dengan 7 tingkatan yang menjadi destinasi wisata favorit.',
     '<p>Curug Cilember adalah air terjun bertingkat 7 dengan ketinggian total mencapai 35 meter. Terletak di lereng Gunung Gede pada ketinggian 1.200 mdpl.</p><h3>Fasilitas</h3><ul><li>Area parkir luas (kapasitas 200 kendaraan)</li><li>Warung makan tradisional</li><li>Toilet dan mushola</li><li>Camping ground</li><li>Kolam renang alami</li></ul><h3>Tiket Masuk</h3><p>Dewasa: Rp 25.000 | Anak-anak: Rp 15.000</p>',
     ARRAY['Wisata Alam', 'Air Terjun', 'Camping', 'Outbound'],
     '{"tinggi": "35 Meter", "pengunjung": "8.000/Bulan", "fasilitas": "Lengkap", "rating": "4.5/5"}',
     'from-blue-400 to-cyan-600', true, 2),
    
    ('kerajinan-anyaman-bambu', 'Kerajinan Anyaman Bambu', 'UMKM',
     'Produk anyaman bambu berkualitas ekspor yang dibuat oleh pengrajin terampil.',
     '<p>Sentra kerajinan anyaman bambu di Dusun III telah berdiri sejak tahun 1985. Para pengrajin menghasilkan berbagai produk mulai dari peralatan rumah tangga hingga furniture.</p><h3>Produk Unggulan</h3><ul><li>Kursi dan meja tamu</li><li>Keranjang dan vas bunga</li><li>Tikar dan kipas tradisional</li><li>Aksesoris interior</li></ul><h3>Pasar Ekspor</h3><p>Produk telah diekspor ke Jepang, Korea Selatan, dan Australia.</p>',
     ARRAY['Kerajinan', 'Bambu', 'Ekspor', 'Handmade'],
     '{"pengrajin": "85", "produk": "50+ Jenis", "ekspor": "3 Negara", "omset": "500 Juta/Tahun"}',
     'from-amber-400 to-orange-600', true, 3),
    
    ('perkebunan-kopi-arabika', 'Perkebunan Kopi Arabika', 'Perkebunan',
     'Perkebunan kopi arabika premium di ketinggian 1.200 mdpl dengan cita rasa khas.',
     '<p>Perkebunan kopi arabika Desa Sukamaju terletak di lereng gunung dengan ketinggian 1.200 mdpl. Kondisi iklim dan tanah yang ideal menghasilkan biji kopi dengan cita rasa premium.</p><h3>Varietas</h3><ul><li>Arabika Typica</li><li>Arabika Lini S795</li><li>Arabika Kartika</li></ul><h3>Pengolahan</h3><p>Menggunakan metode full-washed yang menghasilkan kopi dengan karakteristik clean cup dan acidity yang seimbang.</p>',
     ARRAY['Kopi', 'Arabika', 'Premium', 'Single Origin'],
     '{"luas": "120 Ha", "petani": "75", "produksi": "180 Ton/Tahun", "harga": "Rp 85.000/Kg"}',
     'from-yellow-600 to-amber-800', true, 4),
    
    ('peternakan-domba-garut', 'Peternakan Domba Garut', 'Peternakan',
     'Peternakan domba Garut dengan populasi 800 ekor untuk kontes dan produksi daging.',
     '<p>Desa Sukamaju memiliki peternakan domba Garut yang telah berdiri selama puluhan tahun. Domba Garut terkenal dengan postur tubuh yang besar dan tanduk yang melengkung indah.</p><h3>Program Unggulan</h3><ul><li>Breeding domba kontes</li><li>Aqiqah dan qurban</li><li>Wisata edukasi peternakan</li><li>Penjualan kambing potong</li></ul>',
     ARRAY['Domba', 'Garut', 'Kontes', 'Qurban'],
     '{"populasi": "800 Ekor", "peternak": "45", "juara": "12x Regional", "harga": "5-50 Juta/Ekor"}',
     'from-orange-400 to-red-600', true, 5),
    
    ('kampung-budaya-sukamaju', 'Kampung Budaya Sukamaju', 'Budaya',
     'Pusat pelestarian tradisi dan kesenian Sunda termasuk gamelan, tari, dan wayang.',
     '<p>Kampung Budaya Sukamaju adalah pusat pelestarian kebudayaan Sunda yang menjaga tradisi turun-temurun.</p><h3>Kesenian yang Dilestarikan</h3><ul><li>Gamelan Degung</li><li>Tari Jaipong dan Ketuk Tilu</li><li>Wayang Golek</li><li>Pencak Silat Cimande</li><li>Upacara Adat Seren Taun</li></ul><h3>Kegiatan</h3><p>Setiap Sabtu malam diadakan pertunjukan seni tradisional yang terbuka untuk umum.</p>',
     ARRAY['Budaya', 'Sunda', 'Tradisional', 'Kesenian'],
     '{"sanggar": "5", "seniman": "120", "pertunjukan": "4x/Bulan", "wisatawan": "500/Bulan"}',
     'from-purple-400 to-pink-600', true, 6);

-- Galeri
INSERT INTO desaweb_galeri (title, description, image_url, category, is_featured, sort_order) VALUES
    ('Sawah Padi Organik', 'Hamparan sawah padi organik yang menghijau di musim tanam', '/images/sawah-1.jpg', 'Pertanian', true, 1),
    ('Curug Cilember', 'Keindahan air terjun Curug Cilember di pagi hari', '/images/curug-1.jpg', 'Wisata', true, 2),
    ('Pengrajin Anyaman', 'Pengrajin bambu sedang menganyam keranjang', '/images/anyaman-1.jpg', 'UMKM', true, 3),
    ('Perkebunan Kopi', 'Petani kopi memetik buah kopi merah', '/images/kopi-1.jpg', 'Perkebunan', true, 4),
    ('Balai Desa Sukamaju', 'Gedung Balai Desa yang baru direnovasi', '/images/balai-1.jpg', 'Pemerintahan', true, 5),
    ('Gotong Royong', 'Warga bergotong royong membangun jalan desa', '/images/gotroy-1.jpg', 'Kegiatan', false, 6),
    ('Upacara HUT RI', 'Upacara bendera HUT RI ke-81', '/images/hut-ri-1.jpg', 'Kegiatan', false, 7),
    ('Posyandu Balita', 'Kegiatan posyandu untuk balita di Dusun I', '/images/posyandu-1.jpg', 'Kesehatan', false, 8),
    ('Pelatihan UMKM', 'Peserta pelatihan digital marketing', '/images/pelatihan-1.jpg', 'UMKM', false, 9),
    ('Pertunjukan Jaipong', 'Penari Jaipong di Kampung Budaya', '/images/jaipong-1.jpg', 'Budaya', true, 10),
    ('Domba Garut Juara', 'Domba Garut pemenang kontes tingkat provinsi', '/images/domba-1.jpg', 'Peternakan', false, 11),
    ('Panen Raya Padi', 'Petani bergembira saat panen raya', '/images/panen-1.jpg', 'Pertanian', false, 12);

-- Pesan Kontak (contoh)
INSERT INTO desaweb_pesan_kontak (nama, email, telepon, subjek, pesan, is_read) VALUES
    ('Budi Santoso', 'budi.santoso@gmail.com', '081234567890', 'Pertanyaan tentang BUMDes', 'Selamat pagi, saya ingin mengetahui lebih lanjut tentang produk BUMDes Maju Bersama. Apakah bisa COD ke Jakarta? Terima kasih.', false),
    ('Rina Wati', 'rinawati@yahoo.com', '085678901234', 'Kunjungan Wisata Edukasi', 'Kami dari SDN Sukabumi ingin melakukan kunjungan wisata edukasi ke Curug Cilember untuk 100 siswa. Mohon info paket dan harganya.', true),
    ('PT Sinar Jaya', 'procurement@sinarjaya.co.id', '021-7654321', 'Kerja Sama Pembelian Beras Organik', 'Kami tertarik untuk bekerja sama dalam pembelian beras organik untuk kebutuhan restoran kami. Mohon dapat dihubungi untuk diskusi lebih lanjut.', false);
