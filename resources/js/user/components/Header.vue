<template>

    <header class="flex sm:hidden justify-between items-center theme-transition px-5 pb-4 pt-2 rounded-t-lg relative"
        :class="darkMode ? 'bg-[#020617] text-white/70 border-b-1 border-gray-50/20' : ' bg-gray-50 border-b border-gray-200 sm:bg-white  text-gray-800'">
        <!-- Package Info Section -->
        <div class="flex items-center  space-x-4">
            <div class="flex justify-start">
                <div class="relative">
                    <svg class="w-15 h-15" viewBox="0 0 100 100">
                        <circle cx="50" cy="50" r="45" stroke="#e5e7eb" stroke-width="8" fill="transparent" />

                        <circle class="progress-ring__circle" cx="50" cy="50" r="45" :stroke="selectedColor"
                            stroke-width="8" fill="transparent" stroke-linecap="round" :stroke-dasharray="circumference"
                            :stroke-dashoffset="strokeDashOffset" />
                    </svg>

                    <div class="absolute inset-0 flex items-center justify-center flex-col">
                        <span class="text-md font-bold text-blue-600 -mt-1">
                            21
                        </span>
                        <span class="text-[10px] text-gray-500 -mt-1">days left</span>
                    </div>
                </div>
            </div>
            <div>
                <h2 class="text-sm font-semibold">Package 1</h2>
                <p class="mt-1 text-sm text-blue-600">Next billing on <span class="">May 1, 2025</span>
                </p>
            </div>
        </div>
        <div class="text-right">
            <div class="relative">
                <svg viewBox="0 0 24 24" width="20" height="20" stroke="currentColor" stroke-width="2" fill="none"
                    stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                    <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"></path>
                    <path d="M13.73 21a2 2 0 0 1-3.46 0"></path>
                </svg>
                <span
                    class="absolute -top-1 -right-1 bg-red-500 text-white rounded-full w-4 h-4 text-xs flex items-center justify-center">3</span>
            </div>
        </div>
    </header>

    <header class="hidden sm:flex justify-between items-center theme-transition px-5 py-4 rounded-t-lg relative"
        :class="darkMode ? 'bg-[#020617] text-white border-b-1 border-gray-50/20' : ' bg-gray-50 border-b border-gray-200 sm:bg-white  text-gray-800'">
        <div class="w-4/8 sm:w-3/8 lg:w-2/8 relative">
            <input type="text" placeholder="Type a command or search..."
                class="rounded-lg py-2 px-4 pl-10 block w-full "
                :class="darkMode ? 'bg-[#020617] border-1 border-gray-50/20 focus:outline-none focus:shadow-outline focus:ring-2 focus:ring-blue-600/40' : 'bg-gray-50 focus:outline-none focus:shadow-outline border border-gray-300 appearance-none leading-normal focus:ring-2 focus:ring-blue-600/40'">
            <svg viewBox="0 0 24 24" width="20" height="20" stroke="currentColor" stroke-width="2" fill="none"
                stroke-linecap="round" stroke-linejoin="round"
                class="css-i6dzq1 absolute left-3 top-1/2 -translate-y-1/2 text-gray-400">
                <circle cx="11" cy="11" r="8"></circle>
                <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
            </svg>
        </div>
        <div class="flex items-center space-x-4">
            <div class="flex items-center space-x-2 px-3 py-2 rounded-lg"
                :class="darkMode ? 'text-white/60 bg-gray-100/10' : 'text-white bg-gray-400'">
                <div>
                    <svg viewBox="0 0 24 24" width="20" height="20" stroke="currentColor" stroke-width="2" fill="none"
                        stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                        <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
                    </svg>
                </div>
                <div class="relative">
                    <svg viewBox="0 0 24 24" width="20" height="20" stroke="currentColor" stroke-width="2" fill="none"
                        stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                        <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"></path>
                        <path d="M13.73 21a2 2 0 0 1-3.46 0"></path>
                    </svg>
                    <span
                        class="absolute -top-1 -right-1 bg-red-500 text-white rounded-full w-4 h-4 text-xs flex items-center justify-center">3</span>
                </div>

            </div>
            <div class="relative">
                <div class="flex items-center px-3 py-1.5 rounded-lg cursor-pointer"
                    :class="darkMode ? 'text-white/60 bg-gray-100/10 border border-gray-50/40' : 'text-white bg-gray-400 border border-white/80'"
                    @click="profileModal = !profileModal">
                    <img src="https://images.unsplash.com/photo-1633332755192-727a05c4013d?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8YXZhdGFyfGVufDB8fDB8fHww"
                        alt="User" class="w-6 h-6 rounded-full">
                    <svg viewBox="0 0 24 24" width="20" height="20" stroke="currentColor" stroke-width="2" fill="none"
                        stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                        <polyline points="6 9 12 15 18 9"></polyline>
                    </svg>
                </div>
                <div class="text-right rounded-lg absolute right-0 w-[180px] z-[99999999]"
                    :class="darkMode ? 'text-white/60 bg-gray-100/10 border border-gray-50/20 backdrop-blur-sm' : 'text-white bg-gray-400'"
                    v-if="profileModal">
                    <p class="pt-2 pr-3 pb-1 cursor-pointer"
                        :class="darkMode ? 'text-gray-50/40 border-b border-white/20' : ' border-b border-white/80'">
                        Profile</p>
                    <p class="pt-2 pr-3 pb-1 cursor-pointer"
                        :class="darkMode ? 'text-gray-50/40 border-b border-white/20' : ' border-b border-white/80'">
                        Change Password</p>
                    <p class="pt-2 pr-3 pb-1 cursor-pointer"
                        :class="darkMode ? 'text-gray-50/40 border-b border-white/20' : ' border-b border-white/80'"
                        @click="logout">Sign Out</p>
                </div>
            </div>
        </div>
    </header>
</template>
<script setup>
import { computed, defineProps, ref } from "vue";

const props = defineProps({
    darkMode: Boolean,
    profileModal: Boolean
});

// profile modal
const profileModal = ref(false);

//logout
const logout = () => {
    axios.post('/api/logout').then(() => {
        window.location.href = '/';
    })
};

const selectedColor = ref('#3b82f6');

// Computed properties for circular progress
const circumference = 230;

</script>
<style>
.progress-ring__circle {
    transition: stroke-dashoffset 0.35s;
    transform: rotate(-90deg);
    transform-origin: 50% 50%;
}

/* Custom styles for linear progress bar */
.linear-progress {
    transition: width 0.5s ease-in-out;
}

/* Custom slider styling */
.slider {
    -webkit-appearance: none;
    height: 8px;
    border-radius: 4px;
    background: #e5e7eb;
    outline: none;
}

.slider::-webkit-slider-thumb {
    -webkit-appearance: none;
    appearance: none;
    width: 20px;
    height: 20px;
    border-radius: 50%;
    background: #3b82f6;
    cursor: pointer;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
    transition: all 0.2s;
}

.slider::-webkit-slider-thumb:hover {
    transform: scale(1.1);
}

.slider::-moz-range-thumb {
    width: 20px;
    height: 20px;
    border-radius: 50%;
    background: #3b82f6;
    cursor: pointer;
    border: none;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
}
</style>