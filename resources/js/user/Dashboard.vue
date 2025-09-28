<template>
    <div :class="{ 'dark': darkMode, 'light': !darkMode }" class="flex flex-row w-full relative">
        <Sidebar :dark-mode="darkMode" :social-media="socialMedia" :offers="offers" :setDarkMode="setDarkMode"
            :setLightMode="setLightMode" :sidebarOpen="sidebarOpen" :toggleSidebar="toggleSidebar" />

        <!-- Main Content -->
        <div class="w-[100%] lg:w-9/12 xl:w-10/12 lg:py-4 lg:pr-4"
            :class="darkMode ? 'bg-[#0F172A] text-white/60' : 'bg-gray-100 text-gray-800'">
            <div class="rounded-lg lg:pb-6 pt-2"
                :class="darkMode ? 'bg-[#020617] text-white/60' : 'bg-gray-50 text-gray-800'">
                <!-- Header -->
                <Header :darkMode="darkMode" />

                <!-- Content Area -->
                <div class="flex flex-col md:flex-row gap-6 px-5 pb-4 pt-6">
                    <CopyReferralLink :darkMode="darkMode" :showRefferalModal="showRefferalModal"
                        :handleRefferalModal="handleRefferalModal" />

                    <!-- card area -->
                    <PointsBalanceCard :darkMode="darkMode" />
                </div>

                <!-- responsive table -->
                <ReferralHistoryTable :darkMode="darkMode" />

                <div
                    class="bg-[url('https://i.postimg.cc/jjB2wWcy/Background.png')] bg-no-repeat bg-cover text-gray-600 flex flex-row items-center justify-between sm:hidden relative shadow-[0px_4px_16px_0px_rgba(0, 6, 23, .5)] z-10 mt-13 -bottom-10 ">
                    <!-- left side menu -->
                    <div class="flex flex-row gap-6 pl-5 xs:pl-5 justify-center py-5">
                        <div class="flex flex-col items-center">
                            <div class="w-5 h-5">
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                    <path fill="currentColor"
                                        d="M20 20a1 1 0 0 1-1 1H5a1 1 0 0 1-1-1v-9H1l10.327-9.388a1 1 0 0 1 1.346 0L23 11h-3zM8 15v2h8v-2z" />
                                </svg>
                            </div>
                            <span class="text-sm">Home</span>
                        </div>
                        <div class="flex flex-col items-center justify-center">
                            <div class="w-5 h-5">
                                <svg viewBox="0 0 24 24" stroke="currentColor" stroke-width="2" fill="none"
                                    stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                                    <rect x="1" y="4" width="22" height="16" rx="2" ry="2"></rect>
                                    <line x1="1" y1="10" x2="23" y2="10"></line>
                                </svg>
                            </div>
                            <span class="text-sm">Payments</span>
                        </div>
                    </div>

                    <!-- right side menu -->
                    <div class="flex flex-row gap-6 pr-5 py-5">
                        <div class="flex flex-col items-center justify-center">
                            <div class="w-5 h-5">
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 576 512">
                                    <path fill="currentColor"
                                        d="M425.5 7c-6.9-6.9-17.2-8.9-26.2-5.2S384.5 14.3 384.5 24v56h-48c-88.4 0-160 71.6-160 160c0 46.7 20.7 80.4 43.6 103.4c8.1 8.2 16.5 14.9 24.3 20.4c9.2 6.5 21.7 5.7 30.1-1.9s10.2-20 4.5-29.8c-3.6-6.3-6.5-14.9-6.5-26.7c0-36.2 29.3-65.5 65.5-65.5h46.5v56c0 9.7 5.8 18.5 14.8 22.2s19.3 1.7 26.2-5.2l136-136c9.4-9.4 9.4-24.6 0-33.9zm7 97V81.9l78.1 78.1l-78.1 78.1V216c0-13.3-10.7-24-24-24H338c-50.9 0-93.9 33.5-108.3 79.6c-3.3-9.4-5.2-19.8-5.2-31.6c0-61.9 50.1-112 112-112h72c13.3 0 24-10.7 24-24m-320-8c-44.2 0-80 35.8-80 80v256c0 44.2 35.8 80 80 80h256c44.2 0 80-35.8 80-80v-24c0-13.3-10.7-24-24-24s-24 10.7-24 24v24c0 17.7-14.3 32-32 32h-256c-17.7 0-32-14.3-32-32V176c0-17.7 14.3-32 32-32h24c13.3 0 24-10.7 24-24s-10.7-24-24-24z" />
                                </svg>
                            </div>
                            <span class="text-sm">Referral</span>
                        </div>
                        <div class="flex flex-col items-center justify-center">
                            <div class="w-5 h-5">
                                <svg viewBox="0 0 24 24" width="24" height="24" stroke="currentColor" stroke-width="2"
                                    fill="none" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                                    <circle cx="12" cy="7" r="4"></circle>
                                </svg>
                            </div>
                            <span class="text-sm">Profile</span>
                        </div>
                    </div>

                    <div
                        class="absolute z-10 -top-8 left-1/2 -translate-x-1/2 h-15 w-15  bg-gray-50 sm:bg-white  shadow-[0px_8px_20px_0px_rgba(0,93,93,0.24)] rounded-full">
                        <button class="central-btn rounded-full w-full h-full flex items-center justify-center"
                            @click="toggleSidebar">
                            <div class="text-white">
                                <img src="https://i.postimg.cc/Hn73bvfB/mobile-logo.png" class="w-13 h-13" alt="Menu">
                            </div>
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <!-- modal -->
        <ReferralForm :darkMode="darkMode" :showRefferalModal="showRefferalModal"
            :handleRefferalModal="handleRefferalModal" />
    </div>

</template>
<script setup>
import { computed, onMounted, ref, watchEffect } from 'vue';
import Sidebar from './components/Sidebar.vue';
import axios from 'axios';
import ReferralForm from './components/ReferralForm.vue';
import ReferralHistoryTable from './components/ReferralHistoryTable.vue';
import CopyReferralLink from './components/CopyReferralLink.vue';
import PointsBalanceCard from './components/PointsBalanceCard.vue';
import Header from './components/Header.vue';

const darkMode = ref(false);

const socialMedia = ref([
    { name: 'WhatsApp', icon: 'whatsapp', color: 'green' },
    { name: 'Google', icon: 'google', color: 'blue' },
    { name: 'Facebook', icon: 'facebook', color: 'indigo' }
]);

const offers = ref([
    'Make a Referral & Earn BDT 500!',
    'Make a Referral & Earn BDT 500!',
    'Make a Referral & Earn BDT 500!',
    'Make a Referral & Earn BDT 500!'
]);


const setDarkMode = () => {
    darkMode.value = true;
    localStorage.setItem('darkMode', true);
};

const setLightMode = () => {
    darkMode.value = false;
    localStorage.setItem('darkMode', false);
};

onMounted(() => {
    const savedMode = localStorage.getItem('darkMode');
    if (savedMode !== null) {
        darkMode.value = savedMode === 'true';
    } else {
        // Check system preference
        darkMode.value = window.matchMedia('(prefers-color-scheme: dark)').matches;
    }
});

//toggle sidebar
const sidebarOpen = ref(false);

const toggleSidebar = () => {
    sidebarOpen.value = !sidebarOpen.value;
};

// modal open
const showRefferalModal = ref(false);
function handleRefferalModal() {
    showRefferalModal.value = !showRefferalModal.value;
}

</script>

<style>
.theme-transition * {
    transition: background-color 0.3s ease, color 0.3s ease, border-color 0.3s ease;
}

.gradient-bg {
    background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%);
}

.stat-card {
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.stat-card:hover {
    transform: translateY(-5px);
}

.mode-button {
    transition: all 0.3s ease;
}

.mode-button.active {
    box-shadow: 0 0 0 3px rgba(66, 153, 225, 0.5);
}
</style>