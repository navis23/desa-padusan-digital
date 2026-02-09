<template>
    <div
        class="min-h-screen bg-linear-to-br from-slate-50 via-emerald-50/30 to-teal-50/50 flex items-center justify-center p-4">
        <div class="w-full max-w-md">
            <!-- Logo & Title -->
            <div class="text-center mb-8">
                <div
                    class="inline-flex items-center justify-center w-16 h-16 bg-linear-to-br from-emerald-500 to-teal-600 rounded-2xl shadow-lg shadow-emerald-500/25 mb-4">
                    <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none"
                        stroke="white" stroke-width="2">
                        <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
                        <polyline points="9 22 9 12 15 12 15 22"></polyline>
                    </svg>
                </div>
                <h1 class="text-2xl font-bold text-slate-800">Admin Desa</h1>
                <p class="text-slate-500 mt-1">Masuk untuk mengelola website desa</p>
            </div>

            <!-- Login Card -->
            <div class="bg-white rounded-2xl shadow-xl shadow-slate-200/50 border border-slate-100 p-8">
                <form @submit.prevent="handleLogin" class="space-y-5">
                    <!-- Email -->
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Email</label>
                        <input v-model="email" type="email" required placeholder="admin@desa.go.id"
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition text-slate-800 placeholder:text-slate-400">
                    </div>

                    <!-- Password -->
                    <div>
                        <label class="block text-sm font-semibold text-slate-700 mb-2">Password</label>
                        <input v-model="password" type="password" required placeholder="••••••••"
                            class="w-full px-4 py-3.5 rounded-xl border border-slate-200 focus:border-emerald-500 focus:ring-4 focus:ring-emerald-500/10 outline-none transition text-slate-800 placeholder:text-slate-400">
                    </div>

                    <!-- Error Message -->
                    <div v-if="errorMessage" class="p-4 bg-red-50 border border-red-100 rounded-xl">
                        <p class="text-sm text-red-600">{{ errorMessage }}</p>
                    </div>

                    <!-- Submit Button -->
                    <button type="submit" :disabled="loading"
                        class="w-full bg-linear-to-r from-emerald-500 to-teal-500 hover:from-emerald-600 hover:to-teal-600 disabled:from-emerald-400 disabled:to-teal-400 text-white py-3.5 rounded-xl font-semibold shadow-lg shadow-emerald-500/25 transition-all hover:-translate-y-0.5 disabled:hover:translate-y-0">
                        <span v-if="loading" class="inline-flex items-center gap-2">
                            <svg class="animate-spin w-5 h-5" xmlns="http://www.w3.org/2000/svg" fill="none"
                                viewBox="0 0 24 24">
                                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor"
                                    stroke-width="4"></circle>
                                <path class="opacity-75" fill="currentColor"
                                    d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z">
                                </path>
                            </svg>
                            Memproses...
                        </span>
                        <span v-else>Masuk</span>
                    </button>
                </form>
            </div>

            <!-- Back Link -->
            <div class="text-center mt-6">
                <NuxtLink to="/" class="text-slate-500 hover:text-emerald-600 transition text-sm">
                    ← Kembali ke Website
                </NuxtLink>
            </div>
        </div>
    </div>
</template>

<script setup lang="ts">
definePageMeta({
    layout: false
})

const supabase = useSupabaseClient()
const router = useRouter()
const user = useSupabaseUser()

const email = ref('')
const password = ref('')
const loading = ref(false)
const errorMessage = ref('')

// Redirect if already logged in
watchEffect(() => {
    if (user.value) {
        router.push('/admin')
    }
})

const handleLogin = async () => {
    loading.value = true
    errorMessage.value = ''

    try {
        const { error } = await supabase.auth.signInWithPassword({
            email: email.value,
            password: password.value
        })

        if (error) {
            if (error.message.includes('Invalid login credentials')) {
                errorMessage.value = 'Email atau password salah'
            } else {
                errorMessage.value = error.message
            }
        } else {
            router.push('/admin')
        }
    } catch (err) {
        errorMessage.value = 'Terjadi kesalahan. Silakan coba lagi.'
    }

    loading.value = false
}
</script>
