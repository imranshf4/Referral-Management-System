<template>
    <!-- Sidebar Navigation -->
    <aside
        class="min-h-screen theme-transition px-4 fixed top-0 left-0 z-40 lg:static bg-[url('https://i.postimg.cc/pV3dCkyV/Gradient1.png')] bg-no-repeat"
        :class="[
            darkMode ? 'bg-[#0F172A] text-white' : 'bg-gray-100 text-gray-800',
            sidebarOpen ? 'block' : 'hidden',
            'lg:block lg:w-3/12 xl:w-2/12 transition-all duration-300 ease-in-out'
        ]">
        <div class="p-5 border-b" :class="darkMode ? 'border-gray-700' : 'border-gray-200'">
            <h1 class="text-xl font-bold flex items-center">
                Satisync Internet <span class="block lg:hidden"><i class="fa fa-times ml-6 text-red-500" @click="toggleSidebar"></i></span>
            </h1>
            <p class="text-sm mt-1" :class="darkMode ? 'text-gray-400' : 'text-gray-600'">Samsung, Samsung Group</p>
        </div>

        <nav>
            <div class="flex-1">
                <div class="mb-8 mt-4">
                    <h2 class="text-xs uppercase tracking-wider mb-3 pl-2"
                        :class="darkMode ? 'text-blue-400' : 'text-blue-600'">Main</h2>
                    <ul>
                        <li class="mb-2">
                            <a href="#" class="flex items-center p-2 rounded-lg theme-transition" :class="[darkMode ? 'hover:bg-gray-800 text-white/60' : 'hover:bg-[#143A7A] hover:text-white/90',
                            active == 'home' ? 'bg-gradient-to-r from-[#143A7A] to-[#0F172A] text-white/90' : 'text-gray-800'
                            ]" @click="toggleActive('home')">
                                <i class="fas fa-home mr-3 w-5"
                                    :class="darkMode ? 'text-blue-400' : 'text-blue-600'"></i> Home
                            </a>
                        </li>
                        <li class="mb-2">
                            <a href="#" class="flex items-center p-2 rounded-lg theme-transition" :class="[darkMode ? 'hover:bg-gray-800 text-white/60' : 'hover:bg-[#143A7A] hover:text-white/90',
                            active == 'offer' ? 'bg-gradient-to-r from-[#143A7A] to-[#0F172A] text-white/90' : 'text-gray-800'
                            ]" @click="toggleActive('offer')">
                                <i class="fas fa-home mr-3 w-5"
                                    :class="darkMode ? 'text-blue-400' : 'text-blue-600'"></i> Offer
                            </a>
                        </li>
                        <li class="mb-2">
                            <a href="#" class="flex items-center p-2 rounded-lg theme-transition" :class="[darkMode ? 'hover:bg-gray-800 text-white/60' : 'hover:bg-[#143A7A] hover:text-white/90',
                            active == 'package' ? 'bg-gradient-to-r from-[#143A7A] to-[#0F172A] text-white/90' : 'text-gray-800'
                            ]" @click="toggleActive('package')">
                                <i class="fas fa-home mr-3 w-5"
                                    :class="darkMode ? 'text-blue-400' : 'text-blue-600'"></i> Package
                            </a>
                        </li>
                    </ul>
                </div>

                <div class="mb-8">
                    <h2 class="text-xs uppercase tracking-wider mb-3 pl-2"
                        :class="darkMode ? 'text-blue-400' : 'text-blue-600'">Activity</h2>
                    <ul>
                        <li class="mb-2">
                            <a href="#" class="flex items-center p-2 rounded-lg theme-transition" :class="[darkMode ? 'hover:bg-gray-800 text-white/60' : 'hover:bg-[#143A7A] hover:text-white/90',
                            active == 'task' ? 'bg-gradient-to-r from-[#143A7A] to-[#0F172A] text-white/90' : 'text-gray-800'
                            ]" @click="toggleActive('task')">
                                <i class="fas fa-tasks mr-3 w-5"
                                    :class="darkMode ? 'text-blue-400' : 'text-blue-600'"></i> Task
                            </a>
                        </li>
                        <li class="mb-2">
                            <a href="#" class="flex items-center p-2 rounded-lg theme-transition" :class="[darkMode ? 'hover:bg-gray-800 text-white/60' : 'hover:bg-[#143A7A] hover:text-white/90',
                            active == 'referral' ? 'bg-gradient-to-r from-[#143A7A] to-[#0F172A] text-white/90' : 'text-gray-800'
                            ]" @click="toggleActive('referral')">
                                <i class="fas fa-tasks mr-3 w-5"
                                    :class="darkMode ? 'text-blue-400' : 'text-blue-600'"></i> Referral
                            </a>
                        </li>
                        <li class="mb-2">
                            <a href="#" class="flex items-center p-2 rounded-lg theme-transition" :class="[darkMode ? 'hover:bg-gray-800 text-white/60' : 'hover:bg-[#143A7A] hover:text-white/90',
                            active == 'accounting' ? 'bg-gradient-to-r from-[#143A7A] to-[#0F172A] text-white/90' : 'text-gray-800'
                            ]" @click="toggleActive('accounting')">
                                <i class="fas fa-tasks mr-3 w-5"
                                    :class="darkMode ? 'text-blue-400' : 'text-blue-600'"></i> Accounting
                            </a>
                        </li>
                        <li class="mb-2">
                            <a href="#" class="flex items-center p-2 rounded-lg theme-transition" :class="[darkMode ? 'hover:bg-gray-800 text-white/60' : 'hover:bg-[#143A7A] hover:text-white/90',
                            active == 'report' ? 'bg-gradient-to-r from-[#143A7A] to-[#0F172A] text-white/90' : 'text-gray-800'
                            ]" @click="toggleActive('report')">
                                <i class="fas fa-tasks mr-3 w-5"
                                    :class="darkMode ? 'text-blue-400' : 'text-blue-600'"></i> Report
                            </a>
                        </li>
                    </ul>
                </div>

                <div>
                    <h2 class="text-xs uppercase tracking-wider mb-3 pl-2"
                        :class="darkMode ? 'text-blue-400' : 'text-blue-600'">Others</h2>
                    <ul>
                        <li class="mb-2">
                            <a href="#" class="flex items-center p-2 rounded-lg theme-transition" :class="[darkMode ? 'hover:bg-gray-800 text-white/60' : 'hover:bg-[#143A7A] hover:text-white/90',
                            active == 'notification' ? 'bg-gradient-to-r from-[#143A7A] to-[#0F172A] text-white/90' : 'text-gray-800'
                            ]" @click="toggleActive('notification')">
                                <i class="fas fa-bell mr-3 w-5"
                                    :class="darkMode ? 'text-blue-400' : 'text-blue-600'"></i> Notification
                            </a>
                        </li>
                        <li class="mb-2">
                            <a href="#" class="flex items-center p-2 rounded-lg theme-transition" :class="[darkMode ? 'hover:bg-gray-800 text-white/60' : 'hover:bg-[#143A7A] hover:text-white/90',
                            active == 'myaccount' ? 'bg-gradient-to-r from-[#143A7A] to-[#0F172A] text-white/90' : 'text-gray-800'
                            ]" @click="toggleActive('myaccount')">
                                <i class="fas fa-bell mr-3 w-5"
                                    :class="darkMode ? 'text-blue-400' : 'text-blue-600'"></i> My account
                            </a>
                        </li>
                    </ul>
                </div>
            </div>

            <!-- Dark/Light Mode Toggle at Bottom of Sidebar -->
            <div class="pt-4 border-t" :class="darkMode ? 'border-gray-700' : 'border-gray-200'">
                <div class="px-6 py-3 rounded-lg bg-gray-900" :class="darkMode ? 'bg-gray-800' : 'bg-blue-50'">
                    <p class="text-sm font-semibold" :class="darkMode ? 'text-white/60' : 'text-white'">Enterprise</p>
                    <span class="text-blue-500 text-xs">Next billing on May 1, 2025</span>
                </div>
                <div class="flex justify-between items-center mt-4 bg-white/90 px-3 py-3 rounded-lg">
                    <!-- <button @click="setLightMode"
                            class="mode-button p-2 rounded-lg flex items-center justify-center"
                            :class="!darkMode ? 'bg-blue-600 text-white active' : 'bg-gray-300 text-gray-700'">
                            <i class="fas fa-sun mr-1"></i> Light
                        </button> -->
                    <button @click="setLightMode" class="flex items-center justify-center gap-4"
                        :class="!darkMode ? 'px-5 py-2 rounded-lg bg-blue-50 text-blue-600 active' : 'text-gray-700 px-5 py-2'">
                        <span :class="!darkMode ? 'w-2 h-2 bg-blue-600 rounded-full' : 'hidden'"></span> Light
                    </button>
                    <button @click="setDarkMode"
                        class="mode-button p-2 rounded-lg flex items-center justify-center gap-4"
                        :class="darkMode ? 'px-5 py-2 rounded-lg bg-blue-50 text-blue-600' : 'text-gray-700 px-5 py-2'">
                        <span :class="darkMode ? 'w-2 h-2 bg-blue-600 rounded-full' : 'hidden'"></span> Dark
                    </button>
                </div>
            </div>
        </nav>
    </aside>

</template>

<script setup>
import { defineProps, ref } from "vue";

const props = defineProps({
    darkMode: Boolean,
    socialMedia: {
        type: Array,
        default: () => []
    },
    offers: {
        type: Array,
        default: () => []
    },
    setDarkMode: {
        type: Function,
        default: () => { }
    },
    setLightMode: {
        type: Function,
        default: () => { }
    },
    sidebarOpen: {
        type: Boolean,
        default: false
    }
    , toggleSidebar: {
        type: Function,
        default: () => { }
    }
});

const active = ref('home');
const toggleActive = (item) => {
    active.value = item;
}
</script>
