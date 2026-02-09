<template>
    <Teleport to="body">
        <Transition name="modal">
            <div v-if="show" class="fixed inset-0 z-50 flex items-center justify-center p-4"
                @click.self="handleBackdrop">
                <!-- Backdrop -->
                <div class="absolute inset-0 bg-slate-900/60 backdrop-blur-sm"></div>

                <!-- Modal -->
                <div class="relative bg-white rounded-2xl shadow-2xl w-full max-w-md transform transition-all">
                    <!-- Header -->
                    <div class="p-6 pb-0">
                        <div class="flex items-start gap-4">
                            <!-- Icon -->
                            <div :class="iconContainerClass">
                                <svg v-if="type === 'danger'" xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                    viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <path
                                        d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z">
                                    </path>
                                    <line x1="12" y1="9" x2="12" y2="13"></line>
                                    <line x1="12" y1="17" x2="12.01" y2="17"></line>
                                </svg>
                                <svg v-else-if="type === 'success'" xmlns="http://www.w3.org/2000/svg" width="24"
                                    height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
                                    <polyline points="22 4 12 14.01 9 11.01"></polyline>
                                </svg>
                                <svg v-else-if="type === 'warning'" xmlns="http://www.w3.org/2000/svg" width="24"
                                    height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <circle cx="12" cy="12" r="10"></circle>
                                    <line x1="12" y1="8" x2="12" y2="12"></line>
                                    <line x1="12" y1="16" x2="12.01" y2="16"></line>
                                </svg>
                                <svg v-else xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                    viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <circle cx="12" cy="12" r="10"></circle>
                                    <line x1="12" y1="16" x2="12" y2="12"></line>
                                    <line x1="12" y1="8" x2="12.01" y2="8"></line>
                                </svg>
                            </div>
                            <div class="flex-1 min-w-0">
                                <h3 class="text-lg font-bold text-slate-900">{{ title }}</h3>
                                <p class="mt-1 text-sm text-slate-600">{{ message }}</p>
                            </div>
                        </div>
                    </div>

                    <!-- Actions -->
                    <div class="p-6 pt-5 flex gap-3 justify-end">
                        <button v-if="showCancel" @click="handleCancel"
                            class="px-5 py-2.5 text-sm font-semibold text-slate-700 hover:bg-slate-100 rounded-xl transition">
                            {{ cancelText }}
                        </button>
                        <button @click="handleConfirm" :class="confirmButtonClass">
                            {{ confirmText }}
                        </button>
                    </div>
                </div>
            </div>
        </Transition>
    </Teleport>
</template>

<script setup lang="ts">
interface Props {
    show: boolean
    type?: 'info' | 'success' | 'warning' | 'danger'
    title: string
    message: string
    confirmText?: string
    cancelText?: string
    showCancel?: boolean
    closeOnBackdrop?: boolean
}

const props = withDefaults(defineProps<Props>(), {
    type: 'info',
    confirmText: 'OK',
    cancelText: 'Batal',
    showCancel: true,
    closeOnBackdrop: true
})

const emit = defineEmits<{
    confirm: []
    cancel: []
    'update:show': [value: boolean]
}>()

const iconContainerClass = computed(() => {
    const base = 'flex-shrink-0 w-12 h-12 rounded-full flex items-center justify-center'
    switch (props.type) {
        case 'danger': return `${base} bg-red-100 text-red-600`
        case 'success': return `${base} bg-emerald-100 text-emerald-600`
        case 'warning': return `${base} bg-amber-100 text-amber-600`
        default: return `${base} bg-blue-100 text-blue-600`
    }
})

const confirmButtonClass = computed(() => {
    const base = 'px-5 py-2.5 text-sm font-semibold rounded-xl transition'
    switch (props.type) {
        case 'danger': return `${base} bg-red-600 hover:bg-red-700 text-white`
        case 'success': return `${base} bg-emerald-600 hover:bg-emerald-700 text-white`
        case 'warning': return `${base} bg-amber-600 hover:bg-amber-700 text-white`
        default: return `${base} bg-blue-600 hover:bg-blue-700 text-white`
    }
})

const handleConfirm = () => {
    emit('confirm')
    emit('update:show', false)
}

const handleCancel = () => {
    emit('cancel')
    emit('update:show', false)
}

const handleBackdrop = () => {
    if (props.closeOnBackdrop) {
        handleCancel()
    }
}
</script>

<style scoped>
.modal-enter-active,
.modal-leave-active {
    transition: opacity 0.2s ease;
}

.modal-enter-from,
.modal-leave-to {
    opacity: 0;
}

.modal-enter-active .relative,
.modal-leave-active .relative {
    transition: transform 0.2s ease;
}

.modal-enter-from .relative,
.modal-leave-to .relative {
    transform: scale(0.95);
}
</style>
