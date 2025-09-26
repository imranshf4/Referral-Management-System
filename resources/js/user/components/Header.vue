<template>
    <header
        class="flex justify-between items-center theme-transition border-b border-gray-100  px-7 py-4 rounded-t-lg relative"
        :class="darkMode ? 'bg-gray-900 text-white' : ' bg-gray-50 sm:bg-white  text-gray-800'">
        <div class="w-4/8 sm:w-3/8 lg:w-2/8 relative">
            <input type="text" placeholder="Type a command or search..."
                class=" bg-gray-50 sm:bg-white  focus:outline-none focus:shadow-outline border border-gray-300 rounded-lg py-2 px-4 pl-10 block w-full appearance-none leading-normal focus:ring-2 focus:ring-blue-600 focus:shadow-blue-300">
            <svg viewBox="0 0 24 24" width="20" height="20" stroke="currentColor" stroke-width="2" fill="none"
                stroke-linecap="round" stroke-linejoin="round"
                class="css-i6dzq1 absolute left-3 top-1/2 -translate-y-1/2 text-gray-400">
                <circle cx="11" cy="11" r="8"></circle>
                <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
            </svg>
        </div>
        <div class="flex items-center space-x-4">
            <div class="flex items-center space-x-2 px-3 py-2 rounded-lg bg-gray-100  text-gray-400"
                :class="darkMode ? 'text-gray-300' : 'text-gray-500'">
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
                <div class="flex items-center px-3 py-1.5 rounded-lg bg-gray-100  text-gray-400 cursor-pointer"
                    @click="profileModal = !profileModal">
                    <img src="https://images.unsplash.com/photo-1633332755192-727a05c4013d?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8YXZhdGFyfGVufDB8fDB8fHww"
                        alt="User" class="w-6 h-6 rounded-full">
                    <svg viewBox="0 0 24 24" width="20" height="20" stroke="currentColor" stroke-width="2" fill="none"
                        stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                        <polyline points="6 9 12 15 18 9"></polyline>
                    </svg>
                </div>
                <div class="text-right border border-white/80 rounded-lg absolute right-0 w-[180px] bg-gray-100"
                    v-if="profileModal">
                    <p class="pt-2 border-b pr-3 pb-1 border-white/80 cursor-pointer">Profile</p>
                    <p class="pt-2 border-b pr-3 pb-1 border-white/80 cursor-pointer">Change Password</p>
                    <p class="pt-2 pr-3 pb-1 cursor-pointer" @click="logout">Sign Out</p>
                </div>
            </div>
        </div>
    </header>
</template>
<script setup>
import { defineProps, ref } from "vue";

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
</script>