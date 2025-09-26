<template>
    <!-- Sidebar Navigation -->
    <aside class="min-h-screen theme-transition px-4 fixed top-0 left-0 z-40 lg:static" :class="[
        darkMode ? 'bg-gray-900 text-white' : 'bg-gray-100 text-gray-800 shadow-sm',
        sidebarOpen ? 'block' : 'hidden',
        'lg:block lg:w-3/12 xl:w-2/12'
    ]">
        <div class="p-5 border-b" :class="darkMode ? 'border-gray-700' : 'border-gray-200'">
            <h1 class="text-xl font-bold flex items-center">
                <i class="fas fa-wifi mr-2 text-blue-500"></i> Satisync Internet
            </h1>
            <p class="text-sm mt-1" :class="darkMode ? 'text-gray-400' : 'text-gray-600'">Samsung, Samsung Group</p>
        </div>

        <nav>
            <div class="flex-1">
                <div class="mb-8">
                    <h2 class="text-xs uppercase tracking-wider mb-3 pl-2"
                        :class="darkMode ? 'text-blue-400' : 'text-blue-600'">Main</h2>
                    <ul>
                        <li v-for="item in mainNav" :key="item" class="mb-2">
                            <a href="#" class="flex items-center p-2 rounded-lg theme-transition"
                                :class="darkMode ? 'hover:bg-gray-800' : 'hover:bg-blue-50'">
                                <span class="w-5 h-5"><svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                    <path fill="currentColor"
                                        d="M20 20a1 1 0 0 1-1 1H5a1 1 0 0 1-1-1v-9H1l10.327-9.388a1 1 0 0 1 1.346 0L23 11h-3zM8 15v2h8v-2z" />
                                </svg></span> {{ item }}
                            </a>
                        </li>
                    </ul>
                </div>

                <div class="mb-8">
                    <h2 class="text-xs uppercase tracking-wider mb-3 pl-2"
                        :class="darkMode ? 'text-blue-400' : 'text-blue-600'">Activity</h2>
                    <ul>
                        <li v-for="item in activityNav" :key="item" class="mb-2">
                            <a href="#" class="flex items-center p-2 rounded-lg theme-transition"
                                :class="darkMode ? 'hover:bg-gray-800' : 'hover:bg-blue-50'">
                                <i class="fas fa-tasks mr-3 w-5"
                                    :class="darkMode ? 'text-blue-400' : 'text-blue-600'"></i> {{ item }}
                            </a>
                        </li>
                    </ul>
                </div>

                <div>
                    <h2 class="text-xs uppercase tracking-wider mb-3 pl-2"
                        :class="darkMode ? 'text-blue-400' : 'text-blue-600'">Others</h2>
                    <ul>
                        <li v-for="item in othersNav" :key="item" class="mb-2">
                            <a href="#" class="flex items-center p-2 rounded-lg theme-transition"
                                :class="darkMode ? 'hover:bg-gray-800' : 'hover:bg-blue-50'">
                                <i class="fas fa-bell mr-3 w-5"
                                    :class="darkMode ? 'text-blue-400' : 'text-blue-600'"></i> {{ item }}
                            </a>
                        </li>
                    </ul>
                </div>
            </div>

            <!-- Dark/Light Mode Toggle at Bottom of Sidebar -->
            <div class="pt-4 border-t" :class="darkMode ? 'border-gray-700' : 'border-gray-900'">
                <div class="px-6 py-3 rounded-lg bg-gray-900" :class="darkMode ? 'bg-gray-800' : 'bg-blue-50'">
                    <p class="text-sm font-semibold text-white/80">Enterprise</p>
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
import { defineProps } from "vue";

const props = defineProps({
    darkMode: Boolean,
    mainNav: {
        type: Array,
        default: () => []
    },
    activityNav: {
        type: Array,
        default: () => []
    },
    othersNav: {
        type: Array,
        default: () => []
    },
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
});
</script>
