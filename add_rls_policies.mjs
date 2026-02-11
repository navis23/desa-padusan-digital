// Add RLS write policies for APBDes tables, then seed data
import { createClient } from '@supabase/supabase-js'
const supabase = createClient('https://rxabauhlxtkghurnabvr.supabase.co', process.env.SUPABASE_KEY || '')

async function run() {
    console.log('🔐 Signing in...')
    const { error: authErr } = await supabase.auth.signInWithPassword({ email: 'enterbiner@gmail.com', password: 'Kambing23' })
    if (authErr) { console.error('❌', authErr.message); process.exit(1) }
    console.log('✅ Signed in')

    // Try adding RLS policies via rpc (if the function exists)
    // But first, let's try to create a policy directly via SQL
    const tables = ['desaweb_apbdes_tahun', 'desaweb_apbdes_pendapatan', 'desaweb_apbdes_belanja', 'desaweb_apbdes_pembiayaan',
        'desaweb_info_desa', 'desaweb_berita', 'desaweb_potensi', 'desaweb_galeri', 'desaweb_perangkat_desa', 'desaweb_pesan_kontak']

    for (const table of tables) {
        for (const op of ['INSERT', 'UPDATE', 'DELETE']) {
            const policyName = `Auth ${op.toLowerCase()}`
            const sql = op === 'INSERT'
                ? `CREATE POLICY IF NOT EXISTS "${policyName}" ON ${table} FOR ${op} TO authenticated WITH CHECK (true);`
                : `CREATE POLICY IF NOT EXISTS "${policyName}" ON ${table} FOR ${op} TO authenticated USING (true);`

            const { error } = await supabase.rpc('exec_sql', { sql_query: sql })
            if (error) {
                console.log(`  ${table} ${op}: ${error.message}`)
            } else {
                console.log(`  ${table} ${op}: ✅`)
            }
        }
    }

    await supabase.auth.signOut()
    console.log('\nDone - if exec_sql function not found, you need to run the SQL manually in Supabase Dashboard')
}

run().catch(console.error)
