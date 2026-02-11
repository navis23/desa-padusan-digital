-- APBDes Seed Data for 2024 and 2025
-- This script also inserts sambutan kepala desa into desaweb_info_desa

-- ============================================
-- SAMBUTAN KEPALA DESA
-- ============================================
INSERT INTO desaweb_info_desa (key, value)
VALUES ('sambutan', 'Assalamu''alaikum Warahmatullahi Wabarakatuh,

Puji syukur kami panjatkan kehadirat Allah SWT atas segala rahmat dan karunia-Nya. Website resmi desa ini hadir sebagai wujud komitmen kami untuk memberikan pelayanan yang transparan dan akuntabel kepada seluruh warga.

Melalui platform digital ini, kami berharap dapat mempermudah akses informasi, meningkatkan partisipasi masyarakat, dan mewujudkan desa yang lebih maju, mandiri, dan sejahtera.

Kami mengundang seluruh warga untuk aktif memanfaatkan layanan ini dan memberikan masukan untuk perbaikan pelayanan ke depan.

Wassalamu''alaikum Warahmatullahi Wabarakatuh')
ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value;

-- ============================================
-- TAHUN 2025
-- ============================================
INSERT INTO desaweb_apbdes_tahun (tahun, total_pendapatan, total_belanja, realisasi_persen, status)
VALUES (2025, 1720000000, 1650000000, 78, 'published')
ON CONFLICT (tahun) DO UPDATE SET 
  total_pendapatan = EXCLUDED.total_pendapatan,
  total_belanja = EXCLUDED.total_belanja,
  realisasi_persen = EXCLUDED.realisasi_persen,
  status = EXCLUDED.status;

-- Get the tahun_id for 2025
DO $$
DECLARE
  tahun_2025_id UUID;
BEGIN
  SELECT id INTO tahun_2025_id FROM desaweb_apbdes_tahun WHERE tahun = 2025;
  
  -- Clean existing data
  DELETE FROM desaweb_apbdes_pendapatan WHERE tahun_id = tahun_2025_id;
  DELETE FROM desaweb_apbdes_belanja WHERE tahun_id = tahun_2025_id;
  DELETE FROM desaweb_apbdes_pembiayaan WHERE tahun_id = tahun_2025_id;
  
  -- PENDAPATAN 2025
  -- PADes
  INSERT INTO desaweb_apbdes_pendapatan (tahun_id, kategori, nama, anggaran, realisasi, sort_order)
  VALUES
    (tahun_2025_id, 'pades', 'Hasil Usaha Desa', 85000000, 72000000, 0),
    (tahun_2025_id, 'pades', 'Hasil Aset Desa', 45000000, 38000000, 1),
    (tahun_2025_id, 'pades', 'Swadaya & Partisipasi', 30000000, 25000000, 2),
    (tahun_2025_id, 'pades', 'Lain-lain PADes', 20000000, 18000000, 3);
  
  -- Transfer
  INSERT INTO desaweb_apbdes_pendapatan (tahun_id, kategori, nama, anggaran, realisasi, sort_order)
  VALUES
    (tahun_2025_id, 'transfer', 'Dana Desa (DD)', 780000000, 650000000, 0),
    (tahun_2025_id, 'transfer', 'Alokasi Dana Desa (ADD)', 420000000, 380000000, 1),
    (tahun_2025_id, 'transfer', 'Bagi Hasil Pajak', 180000000, 150000000, 2),
    (tahun_2025_id, 'transfer', 'Bantuan Keuangan Provinsi', 100000000, 85000000, 3);
  
  -- Lain-lain
  INSERT INTO desaweb_apbdes_pendapatan (tahun_id, kategori, nama, anggaran, realisasi, sort_order)
  VALUES
    (tahun_2025_id, 'lain_lain', 'Hibah & Sumbangan', 40000000, 32000000, 0),
    (tahun_2025_id, 'lain_lain', 'Pendapatan Lain', 20000000, 15000000, 1);
  
  -- BELANJA 2025
  INSERT INTO desaweb_apbdes_belanja (tahun_id, nama, anggaran, realisasi, sort_order)
  VALUES
    (tahun_2025_id, 'Bidang Penyelenggaraan Pemerintahan', 380000000, 340000000, 0),
    (tahun_2025_id, 'Bidang Pembangunan Desa', 620000000, 480000000, 1),
    (tahun_2025_id, 'Bidang Pembinaan Kemasyarakatan', 250000000, 210000000, 2),
    (tahun_2025_id, 'Bidang Pemberdayaan Masyarakat', 280000000, 230000000, 3),
    (tahun_2025_id, 'Bidang Penanggulangan Bencana', 120000000, 95000000, 4);
  
  -- PEMBIAYAAN 2025
  INSERT INTO desaweb_apbdes_pembiayaan (tahun_id, jenis, nama, anggaran, realisasi)
  VALUES
    (tahun_2025_id, 'penerimaan', 'SiLPA Tahun Sebelumnya', 95000000, 95000000),
    (tahun_2025_id, 'penerimaan', 'Pencairan Dana Cadangan', 25000000, 25000000),
    (tahun_2025_id, 'pengeluaran', 'Pembentukan Dana Cadangan', 50000000, 40000000),
    (tahun_2025_id, 'pengeluaran', 'Penyertaan Modal BUMDes', 30000000, 25000000);
END $$;

-- ============================================
-- TAHUN 2024
-- ============================================
INSERT INTO desaweb_apbdes_tahun (tahun, total_pendapatan, total_belanja, realisasi_persen, status)
VALUES (2024, 1580000000, 1520000000, 95, 'published')
ON CONFLICT (tahun) DO UPDATE SET 
  total_pendapatan = EXCLUDED.total_pendapatan,
  total_belanja = EXCLUDED.total_belanja,
  realisasi_persen = EXCLUDED.realisasi_persen,
  status = EXCLUDED.status;

DO $$
DECLARE
  tahun_2024_id UUID;
BEGIN
  SELECT id INTO tahun_2024_id FROM desaweb_apbdes_tahun WHERE tahun = 2024;
  
  -- Clean existing data
  DELETE FROM desaweb_apbdes_pendapatan WHERE tahun_id = tahun_2024_id;
  DELETE FROM desaweb_apbdes_belanja WHERE tahun_id = tahun_2024_id;
  DELETE FROM desaweb_apbdes_pembiayaan WHERE tahun_id = tahun_2024_id;
  
  -- PENDAPATAN 2024
  -- PADes
  INSERT INTO desaweb_apbdes_pendapatan (tahun_id, kategori, nama, anggaran, realisasi, sort_order)
  VALUES
    (tahun_2024_id, 'pades', 'Hasil Usaha Desa', 75000000, 72000000, 0),
    (tahun_2024_id, 'pades', 'Hasil Aset Desa', 40000000, 38000000, 1),
    (tahun_2024_id, 'pades', 'Swadaya & Partisipasi', 25000000, 24000000, 2),
    (tahun_2024_id, 'pades', 'Lain-lain PADes', 15000000, 14000000, 3);
  
  -- Transfer
  INSERT INTO desaweb_apbdes_pendapatan (tahun_id, kategori, nama, anggaran, realisasi, sort_order)
  VALUES
    (tahun_2024_id, 'transfer', 'Dana Desa (DD)', 720000000, 700000000, 0),
    (tahun_2024_id, 'transfer', 'Alokasi Dana Desa (ADD)', 380000000, 370000000, 1),
    (tahun_2024_id, 'transfer', 'Bagi Hasil Pajak', 165000000, 160000000, 2),
    (tahun_2024_id, 'transfer', 'Bantuan Keuangan Provinsi', 90000000, 88000000, 3);
  
  -- Lain-lain
  INSERT INTO desaweb_apbdes_pendapatan (tahun_id, kategori, nama, anggaran, realisasi, sort_order)
  VALUES
    (tahun_2024_id, 'lain_lain', 'Hibah & Sumbangan', 50000000, 48000000, 0),
    (tahun_2024_id, 'lain_lain', 'Pendapatan Lain', 20000000, 18000000, 1);
  
  -- BELANJA 2024
  INSERT INTO desaweb_apbdes_belanja (tahun_id, nama, anggaran, realisasi, sort_order)
  VALUES
    (tahun_2024_id, 'Bidang Penyelenggaraan Pemerintahan', 350000000, 340000000, 0),
    (tahun_2024_id, 'Bidang Pembangunan Desa', 580000000, 560000000, 1),
    (tahun_2024_id, 'Bidang Pembinaan Kemasyarakatan', 230000000, 220000000, 2),
    (tahun_2024_id, 'Bidang Pemberdayaan Masyarakat', 260000000, 250000000, 3),
    (tahun_2024_id, 'Bidang Penanggulangan Bencana', 100000000, 95000000, 4);
  
  -- PEMBIAYAAN 2024
  INSERT INTO desaweb_apbdes_pembiayaan (tahun_id, jenis, nama, anggaran, realisasi)
  VALUES
    (tahun_2024_id, 'penerimaan', 'SiLPA Tahun Sebelumnya', 80000000, 80000000),
    (tahun_2024_id, 'penerimaan', 'Pencairan Dana Cadangan', 20000000, 20000000),
    (tahun_2024_id, 'pengeluaran', 'Pembentukan Dana Cadangan', 45000000, 42000000),
    (tahun_2024_id, 'pengeluaran', 'Penyertaan Modal BUMDes', 25000000, 22000000);
END $$;
