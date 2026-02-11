import { createClient } from '@supabase/supabase-js'
const supabase = createClient('https://rxabauhlxtkghurnabvr.supabase.co', process.env.SUPABASE_KEY || '')

async function seed() {
    console.log('🔐 Signing in...')
    const { error: authErr } = await supabase.auth.signInWithPassword({ email: 'enterbiner@gmail.com', password: 'Kambing23' })
    if (authErr) { console.error('❌', authErr.message); process.exit(1) }
    console.log('✅ Signed in')

    // Sambutan
    await supabase.from('desaweb_info_desa').upsert({ key: 'sambutan', value: `Assalamu'alaikum Warahmatullahi Wabarakatuh,\n\nPuji syukur kami panjatkan kehadirat Allah SWT. Website resmi desa ini hadir sebagai wujud komitmen kami untuk memberikan pelayanan yang transparan dan akuntabel kepada seluruh warga.\n\nMelalui platform digital ini, kami berharap dapat mempermudah akses informasi, meningkatkan partisipasi masyarakat, dan mewujudkan desa yang lebih maju, mandiri, dan sejahtera.\n\nWassalamu'alaikum Warahmatullahi Wabarakatuh` }, { onConflict: 'key' })

    const years = [
        {
            tahun: 2026, total_pendapatan: 1850000000, total_belanja: 1720000000, total_pembiayaan_penerimaan: 75000000, total_pembiayaan_pengeluaran: 50000000, status: 'approved', perdes_nomor: 'Perdes No. 5/2025', perdes_tanggal: '2025-12-28',
            pendapatan: [
                { kategori: 'pades', jenis: 'Hasil Usaha BUMDes Maju Bersama', anggaran: 80000000, realisasi: 0, sort_order: 1 },
                { kategori: 'pades', jenis: 'Hasil Sewa Tanah Kas Desa', anggaran: 35000000, realisasi: 0, sort_order: 2 },
                { kategori: 'pades', jenis: 'Hasil Pengelolaan Pasar Desa', anggaran: 20000000, realisasi: 0, sort_order: 3 },
                { kategori: 'pades', jenis: 'Swadaya, Partisipasi & Gotong Royong', anggaran: 15000000, realisasi: 0, sort_order: 4 },
                { kategori: 'transfer', jenis: 'Dana Desa (DD) dari APBN', anggaran: 1200000000, realisasi: 0, sort_order: 5 },
                { kategori: 'transfer', jenis: 'Alokasi Dana Desa (ADD)', anggaran: 250000000, realisasi: 0, sort_order: 6 },
                { kategori: 'transfer', jenis: 'Bagi Hasil Pajak Daerah', anggaran: 60000000, realisasi: 0, sort_order: 7 },
                { kategori: 'transfer', jenis: 'Bagi Hasil Retribusi Daerah', anggaran: 40000000, realisasi: 0, sort_order: 8 },
                { kategori: 'transfer', jenis: 'Bantuan Keuangan Provinsi', anggaran: 50000000, realisasi: 0, sort_order: 9 },
                { kategori: 'transfer', jenis: 'Bantuan Keuangan Kabupaten', anggaran: 50000000, realisasi: 0, sort_order: 10 },
                { kategori: 'lain_lain', jenis: 'Hibah dari Pihak Ketiga', anggaran: 30000000, realisasi: 0, sort_order: 11 },
                { kategori: 'lain_lain', jenis: 'Sumbangan Lain-lain', anggaran: 20000000, realisasi: 0, sort_order: 12 },
            ],
            belanja: [
                { bidang: 'pemerintahan', program: 'Penyelenggaraan Pemerintahan Desa', anggaran: 258000000, realisasi: 0, sort_order: 1 },
                { bidang: 'pembangunan', program: 'Pelaksanaan Pembangunan Desa', anggaran: 688000000, realisasi: 0, sort_order: 2 },
                { bidang: 'pembinaan', program: 'Pembinaan Kemasyarakatan', anggaran: 258000000, realisasi: 0, sort_order: 3 },
                { bidang: 'pemberdayaan', program: 'Pemberdayaan Masyarakat', anggaran: 344000000, realisasi: 0, sort_order: 4 },
                { bidang: 'bencana', program: 'Penanggulangan Bencana & Darurat', anggaran: 172000000, realisasi: 0, sort_order: 5 },
            ],
            pembiayaan: [
                { jenis: 'penerimaan', uraian: 'SiLPA Tahun 2025', anggaran: 50000000, realisasi: 0 },
                { jenis: 'penerimaan', uraian: 'Pencairan Dana Cadangan', anggaran: 25000000, realisasi: 0 },
                { jenis: 'pengeluaran', uraian: 'Penyertaan Modal BUMDes', anggaran: 30000000, realisasi: 0 },
                { jenis: 'pengeluaran', uraian: 'Pembentukan Dana Cadangan', anggaran: 20000000, realisasi: 0 },
            ]
        },
        {
            tahun: 2025, total_pendapatan: 1720000000, total_belanja: 1650000000, total_pembiayaan_penerimaan: 120000000, total_pembiayaan_pengeluaran: 80000000, status: 'published', perdes_nomor: 'Perdes No. 4/2024', perdes_tanggal: '2024-12-20',
            pendapatan: [
                { kategori: 'pades', jenis: 'Hasil Usaha BUMDes Maju Bersama', anggaran: 85000000, realisasi: 72000000, sort_order: 1 },
                { kategori: 'pades', jenis: 'Hasil Sewa Tanah Kas Desa', anggaran: 30000000, realisasi: 28000000, sort_order: 2 },
                { kategori: 'pades', jenis: 'Swadaya & Partisipasi Masyarakat', anggaran: 25000000, realisasi: 22000000, sort_order: 3 },
                { kategori: 'pades', jenis: 'Lain-lain PADes yang Sah', anggaran: 20000000, realisasi: 18000000, sort_order: 4 },
                { kategori: 'transfer', jenis: 'Dana Desa (DD) dari APBN', anggaran: 780000000, realisasi: 650000000, sort_order: 5 },
                { kategori: 'transfer', jenis: 'Alokasi Dana Desa (ADD)', anggaran: 420000000, realisasi: 380000000, sort_order: 6 },
                { kategori: 'transfer', jenis: 'Bagi Hasil Pajak & Retribusi', anggaran: 180000000, realisasi: 150000000, sort_order: 7 },
                { kategori: 'transfer', jenis: 'Bantuan Keuangan Provinsi', anggaran: 100000000, realisasi: 85000000, sort_order: 8 },
                { kategori: 'lain_lain', jenis: 'Hibah & Sumbangan Pihak Ketiga', anggaran: 40000000, realisasi: 32000000, sort_order: 9 },
                { kategori: 'lain_lain', jenis: 'Pendapatan Lain-lain', anggaran: 40000000, realisasi: 28000000, sort_order: 10 },
            ],
            belanja: [
                { bidang: 'pemerintahan', program: 'Penyelenggaraan Pemerintahan Desa', anggaran: 380000000, realisasi: 340000000, sort_order: 1 },
                { bidang: 'pembangunan', program: 'Pelaksanaan Pembangunan Desa', anggaran: 620000000, realisasi: 480000000, sort_order: 2 },
                { bidang: 'pembinaan', program: 'Pembinaan Kemasyarakatan Desa', anggaran: 250000000, realisasi: 210000000, sort_order: 3 },
                { bidang: 'pemberdayaan', program: 'Pemberdayaan Masyarakat Desa', anggaran: 280000000, realisasi: 230000000, sort_order: 4 },
                { bidang: 'bencana', program: 'Penanggulangan Bencana & Darurat', anggaran: 120000000, realisasi: 95000000, sort_order: 5 },
            ],
            pembiayaan: [
                { jenis: 'penerimaan', uraian: 'SiLPA Tahun 2024', anggaran: 95000000, realisasi: 95000000 },
                { jenis: 'penerimaan', uraian: 'Pencairan Dana Cadangan', anggaran: 25000000, realisasi: 25000000 },
                { jenis: 'pengeluaran', uraian: 'Pembentukan Dana Cadangan', anggaran: 50000000, realisasi: 40000000 },
                { jenis: 'pengeluaran', uraian: 'Penyertaan Modal BUMDes', anggaran: 30000000, realisasi: 25000000 },
            ]
        },
        {
            tahun: 2024, total_pendapatan: 1580000000, total_belanja: 1520000000, total_pembiayaan_penerimaan: 100000000, total_pembiayaan_pengeluaran: 70000000, status: 'published', perdes_nomor: 'Perdes No. 3/2023', perdes_tanggal: '2023-12-18',
            pendapatan: [
                { kategori: 'pades', jenis: 'Hasil Usaha BUMDes Maju Bersama', anggaran: 75000000, realisasi: 72000000, sort_order: 1 },
                { kategori: 'pades', jenis: 'Hasil Sewa Tanah Kas Desa', anggaran: 25000000, realisasi: 24000000, sort_order: 2 },
                { kategori: 'pades', jenis: 'Swadaya & Partisipasi Masyarakat', anggaran: 20000000, realisasi: 19000000, sort_order: 3 },
                { kategori: 'pades', jenis: 'Lain-lain PADes yang Sah', anggaran: 15000000, realisasi: 14000000, sort_order: 4 },
                { kategori: 'transfer', jenis: 'Dana Desa (DD) dari APBN', anggaran: 720000000, realisasi: 700000000, sort_order: 5 },
                { kategori: 'transfer', jenis: 'Alokasi Dana Desa (ADD)', anggaran: 380000000, realisasi: 370000000, sort_order: 6 },
                { kategori: 'transfer', jenis: 'Bagi Hasil Pajak & Retribusi', anggaran: 165000000, realisasi: 160000000, sort_order: 7 },
                { kategori: 'transfer', jenis: 'Bantuan Keuangan Provinsi', anggaran: 90000000, realisasi: 88000000, sort_order: 8 },
                { kategori: 'lain_lain', jenis: 'Hibah & Sumbangan Pihak Ketiga', anggaran: 50000000, realisasi: 48000000, sort_order: 9 },
                { kategori: 'lain_lain', jenis: 'Pendapatan Lain-lain', anggaran: 40000000, realisasi: 35000000, sort_order: 10 },
            ],
            belanja: [
                { bidang: 'pemerintahan', program: 'Penyelenggaraan Pemerintahan Desa', anggaran: 350000000, realisasi: 340000000, sort_order: 1 },
                { bidang: 'pembangunan', program: 'Pelaksanaan Pembangunan Desa', anggaran: 580000000, realisasi: 560000000, sort_order: 2 },
                { bidang: 'pembinaan', program: 'Pembinaan Kemasyarakatan Desa', anggaran: 230000000, realisasi: 220000000, sort_order: 3 },
                { bidang: 'pemberdayaan', program: 'Pemberdayaan Masyarakat Desa', anggaran: 260000000, realisasi: 250000000, sort_order: 4 },
                { bidang: 'bencana', program: 'Penanggulangan Bencana & Darurat', anggaran: 100000000, realisasi: 95000000, sort_order: 5 },
            ],
            pembiayaan: [
                { jenis: 'penerimaan', uraian: 'SiLPA Tahun 2023', anggaran: 80000000, realisasi: 80000000 },
                { jenis: 'penerimaan', uraian: 'Pencairan Dana Cadangan', anggaran: 20000000, realisasi: 20000000 },
                { jenis: 'pengeluaran', uraian: 'Pembentukan Dana Cadangan', anggaran: 45000000, realisasi: 42000000 },
                { jenis: 'pengeluaran', uraian: 'Penyertaan Modal BUMDes', anggaran: 25000000, realisasi: 22000000 },
            ]
        }
    ]

    for (const y of years) {
        const { tahun, pendapatan, belanja, pembiayaan, ...tahunFields } = y
        console.log(`\n📅 Year ${tahun}...`)
        let { data: rec } = await supabase.from('desaweb_apbdes_tahun').select('id').eq('tahun', tahun).single()
        if (rec) {
            await supabase.from('desaweb_apbdes_tahun').update(tahunFields).eq('id', rec.id)
            console.log(`  Updated id: ${rec.id}`)
        } else {
            const { data: n } = await supabase.from('desaweb_apbdes_tahun').insert({ tahun, ...tahunFields }).select('id').single()
            rec = n
            console.log(`  Created id: ${rec?.id}`)
        }
        if (!rec?.id) { console.error('  ❌ No ID'); continue }
        await supabase.from('desaweb_apbdes_pendapatan').delete().eq('tahun_id', rec.id)
        await supabase.from('desaweb_apbdes_belanja').delete().eq('tahun_id', rec.id)
        await supabase.from('desaweb_apbdes_pembiayaan').delete().eq('tahun_id', rec.id)
        const { error: e1 } = await supabase.from('desaweb_apbdes_pendapatan').insert(pendapatan.map(p => ({ ...p, tahun_id: rec.id })))
        console.log(`  Pendapatan: ${e1 ? '❌ ' + e1.message : '✅ ' + pendapatan.length}`)
        const { error: e2 } = await supabase.from('desaweb_apbdes_belanja').insert(belanja.map(b => ({ ...b, tahun_id: rec.id })))
        console.log(`  Belanja: ${e2 ? '❌ ' + e2.message : '✅ ' + belanja.length}`)
        const { error: e3 } = await supabase.from('desaweb_apbdes_pembiayaan').insert(pembiayaan.map(p => ({ ...p, tahun_id: rec.id })))
        console.log(`  Pembiayaan: ${e3 ? '❌ ' + e3.message : '✅ ' + pembiayaan.length}`)
    }

    // Verify
    console.log('\n📊 Verifying...')
    const { data: all } = await supabase.from('desaweb_apbdes_tahun').select('tahun, total_pendapatan, total_belanja').order('tahun', { ascending: false })
    for (const y of all || []) {
        const { data: t } = await supabase.from('desaweb_apbdes_tahun').select('id').eq('tahun', y.tahun).single()
        if (!t) continue
        const { data: p } = await supabase.from('desaweb_apbdes_pendapatan').select('id').eq('tahun_id', t.id)
        const { data: b } = await supabase.from('desaweb_apbdes_belanja').select('id').eq('tahun_id', t.id)
        const { data: pm } = await supabase.from('desaweb_apbdes_pembiayaan').select('id').eq('tahun_id', t.id)
        console.log(`  ${y.tahun}: ${p?.length}p ${b?.length}b ${pm?.length}pm`)
    }
    await supabase.auth.signOut()
    console.log('\n✅ Done!')
}
seed().catch(console.error)
