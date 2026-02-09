export default defineNuxtRouteMiddleware((to) => {
    const user = useSupabaseUser()
    
    // Allow access to login page
    if (to.path === '/admin/login') {
        // If already logged in, redirect to dashboard
        if (user.value) {
            return navigateTo('/admin')
        }
        return
    }
    
    // Protect all other admin routes
    if (to.path.startsWith('/admin') && !user.value) {
        return navigateTo('/admin/login')
    }
})
