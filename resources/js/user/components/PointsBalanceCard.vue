<template>
    <div class="w-full xl:w-5/8">
        <div class="px-5 py-5 rounded-lg flex flex-row justify-between items-end mb-4 bg-[url('https://i.postimg.cc/DZkpgVvr/Gradien2t.png')] bg-no-repeat bg-cover lg:bg-contain"
            :class="darkMode ? 'bg-[#020617] text-white/60 border-1 border-gray-50/20' : 'bg-gray-50 text-gray-800  border border-gray-200'">
            <div class="flex flex-row gap-4">
                <img src="https://i.postimg.cc/Y9zWH67L/image.png" class="w-16 h-21" alt="">
                <div class="flex flex-col justify-between">
                    <p class="font-[600]">Reword Point</p>
                    <span><b class="font-semibold text-2xl md:text-3xl">200</b><sub class="text-xl md:text-3xl pl-1">৳
                            2000</sub></span>
                </div>
            </div>
            <button class="bg-blue-600 px-3 py-1 rounded-lg text-white/60">Upgrade</button>
        </div>
        <div class="grid grid-cols-2 gap-4">
            <div class="px-4 py-4  rounded-lg flex flex-row items-center bg-[url('https://i.postimg.cc/5tXz7j7v/Gradient.png')] bg-no-repeat bg-cover xl:bg-contain"
                :class="darkMode ? 'bg-[#020617] text-white/60 border-1 border-gray-50/20' : ' bg-gray-50 border-1 border-gray-200 sm:bg-white  text-gray-800'">
                <div class="bg-blue-200 p-2 rounded-full text-blue-600">
                    <svg viewBox="0 0 24 24" width="18" height="18" stroke="currentColor" stroke-width="2" fill="none"
                        stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                        <circle cx="18" cy="5" r="3"></circle>
                        <circle cx="6" cy="12" r="3"></circle>
                        <circle cx="18" cy="19" r="3"></circle>
                        <line x1="8.59" y1="13.51" x2="15.42" y2="17.49"></line>
                        <line x1="15.41" y1="6.51" x2="8.59" y2="10.49"></line>
                    </svg>
                </div>
                <div class="flex flex-col ml-4 gap-2">
                    <span class="font-[600]" :class="darkMode ? 'text-white/60' : 'text-gray-600'">Total Reward</span>
                    <span class="font-semibold text-xl md:text-3xl"
                        :class="darkMode ? 'text-white/60' : 'text-gray-600'">{{ cardCalculation.totalRewards }}</span>
                </div>
            </div>
            <div class="px-4 py-4  rounded-lg flex flex-row items-center bg-[url('https://i.postimg.cc/5tXz7j7v/Gradient.png')] bg-no-repeat bg-cover xl:bg-contain"
                :class="darkMode ? 'bg-[#020617] text-white/60 border-1 border-gray-50/20' : ' bg-gray-50 border-1 border-gray-200 sm:bg-white  text-gray-800'">
                <div class="bg-blue-200 p-2 rounded-full text-blue-600">
                    <svg viewBox="0 0 24 24" width="18" height="18" stroke="currentColor" stroke-width="2" fill="none"
                        stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                        <polyline points="20 6 9 17 4 12"></polyline>
                    </svg>
                </div>
                <div class="flex flex-col ml-4 gap-2">
                    <span class="font-[600]" :class="darkMode ? 'text-white/60' : 'text-gray-600'">Total Success</span>
                    <span class="font-semibold text-xl md:text-3xl"
                        :class="darkMode ? 'text-white/60' : 'text-gray-600'">{{ cardCalculation.totalApproved }}</span>
                </div>
            </div>
            <div class="px-4 py-4  rounded-lg flex flex-row items-center bg-[url('https://i.postimg.cc/5tXz7j7v/Gradient.png')] bg-no-repeat bg-cover xl:bg-contain"
                :class="darkMode ? 'bg-[#020617] text-white/60 border-1 border-gray-50/20' : ' bg-gray-50 border-1 border-gray-200 sm:bg-white  text-gray-800'">
                <div class="bg-blue-200 p-2 rounded-full text-blue-600">
                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24">
                        <path fill="currentColor"
                            d="M6 4H4V2h16v2h-2v2c0 1.615-.816 2.915-1.844 3.977c-.703.726-1.558 1.395-2.425 2.023c.867.628 1.722 1.297 2.425 2.023C17.184 15.085 18 16.385 18 18v2h2v2H4v-2h2v-2c0-1.615.816-2.915 1.844-3.977c.703-.726 1.558-1.395 2.425-2.023c-.867-.628-1.722-1.297-2.425-2.023C6.816 8.915 6 7.615 6 6zm2 0v2c0 .885.434 1.71 1.281 2.586c.727.751 1.674 1.454 2.719 2.192c1.045-.738 1.992-1.441 2.719-2.192C15.566 7.71 16 6.885 16 6V4zm4 9.222c-1.045.738-1.992 1.441-2.719 2.192C8.434 16.29 8 17.115 8 18v2h8v-2c0-.885-.434-1.71-1.281-2.586c-.727-.751-1.674-1.454-2.719-2.192" />
                    </svg>
                </div>
                <div class="flex flex-col ml-4 gap-2">
                    <span class="font-[600]" :class="darkMode ? 'text-white/60' : 'text-gray-600'">Total Pending</span>
                    <span class="font-semibold text-xl md:text-3xl"
                        :class="darkMode ? 'text-white/60' : 'text-gray-600'">{{ cardCalculation.totalPending }}</span>
                </div>
            </div>
            <div class="px-4 py-4  rounded-lg flex flex-row items-center bg-[url('https://i.postimg.cc/5tXz7j7v/Gradient.png')] bg-no-repeat bg-cover xl:bg-contain"
                :class="darkMode ? 'bg-[#020617] text-white/60 border-1 border-gray-50/20' : ' bg-gray-50 border-1 border-gray-200 sm:bg-white  text-gray-800'">
                <div class="bg-blue-200 p-2 rounded-full text-blue-600">
                    <svg viewBox="0 0 24 24" width="18" height="18" stroke="currentColor" stroke-width="2" fill="none"
                        stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                        <line x1="18" y1="6" x2="6" y2="18"></line>
                        <line x1="6" y1="6" x2="18" y2="18"></line>
                    </svg>
                </div>
                <div class="flex flex-col ml-4 gap-2">
                    <span class="font-[600]" :class="darkMode ? 'text-white/60' : 'text-gray-600'">Total Rejected</span>
                    <span class="font-semibold text-xl md:text-3xl"
                        :class="darkMode ? 'text-white/60' : 'text-gray-600'">{{ cardCalculation.totalRejected }}</span>
                </div>
            </div>

        </div>
    </div>
</template>
<script setup>
import { defineProps, onMounted } from "vue";
import { useDashboardStore } from "../store/dashboard";

const props = defineProps({
    darkMode: Boolean
});

const cardCalculation = useDashboardStore();

onMounted(() => {
    cardCalculation.getCardCalculation();
});
</script>