<template>
    <div class="w-full xl:w-3/8 px-7 py-5 rounded-lg flex flex-col justify-between" :class="darkMode ? 'bg-blue-600' : 'bg-gray-900'">
        <h1 class="text-3xl font-bold mb-2" :class="darkMode ? 'text-white/60' : 'text-white'">Refried friend and Get ৳10 off Get up to ৳600.
        </h1>
        <div>
            <p class="text-sm mb-1" :class="darkMode ? 'text-white/60' : 'text-white'">Your referral invite link</p>
            <div class="flex flex-row gap-2">
                <input type="text" placeholder="saltsync.com/EApVptt1jL3saltsync.com/EApVptt1jL3" v-model="referralLink"
                    class="bg-white text-gray-600 focus:outline-none focus:shadow-outline border border-gray-500 rounded-lg px-4 block w-full appearance-none leading-normal focus:ring-2 focus:ring-blue-600">
                <button
                    class=" bg-gray-50 sm:bg-white  px-4 py-2 rounded-lg flex items-center gap-2 cursor-pointer text-[16px] text-gray-600" @click="copyReferralLink"><svg
                        viewBox="0 0 24 24" width="18" height="18" stroke="currentColor" stroke-width="2" fill="none"
                        stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                        <rect x="9" y="9" width="13" height="13" rx="2" ry="2"></rect>
                        <path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"></path>
                    </svg> Copy</button>
            </div>
        </div>
        <div class="flex flex-row justify-between gap-4 mt-4">
            <div>
                <p class="text-sm" :class="darkMode ? 'text-white/60' : 'text-white'">Share with</p>
                <div class="flex flex-row gap-2 mt-1.5">
                    <a href="" class="px-2 py-2 flex items-center justify-center  bg-gray-50 sm:bg-white  rounded-lg">
                        <img src="https://i.postimg.cc/261rrySm/WhatsApp.png" alt="">
                    </a>
                    <a href=""
                        class="px-2 py-2 flex items-center justify-center  bg-gray-50 sm:bg-white  rounded-lg text-gray-600">
                        <svg viewBox="0 0 24 24" width="18" height="18" stroke="currentColor" stroke-width="2"
                            fill="none" stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                            <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z">
                            </path>
                            <polyline points="22,6 12,13 2,6"></polyline>
                        </svg>
                    </a>
                    <a href=""
                        class="px-2 py-2 flex items-center justify-center  bg-gray-50 sm:bg-white  rounded-lg text-gray-600">
                        <svg viewBox="0 0 24 24" width="18" height="18" stroke="currentColor" stroke-width="2"
                            fill="none" stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                            <path d="M18 2h-3a5 5 0 0 0-5 5v3H7v4h3v8h4v-8h3l1-4h-4V7a1 1 0 0 1 1-1h3z">
                            </path>
                        </svg>
                    </a>
                </div>
            </div>
            <div>
                <p class="text-sm" :class="darkMode ? 'text-white/60' : 'text-white'">Scan Me</p>
                <img src="https://i.postimg.cc/6QQSR0jt/image-2.png" class="w-14 h-14 mt-1.5" alt="">
            </div>
        </div>
        <button
            class=" bg-gray-50 sm:bg-white  px-4 py-2 w-full rounded-lg flex items-center justify-center gap-2 cursor-pointer text-[16px] text-gray-800 mt-4"
            @click="handleRefferalModal">Request
            for New Connection</button>
    </div>
</template>
<script setup>
import { computed, defineProps, onMounted, ref } from "vue";
import { useDashboardStore } from "../store/dashboard";
const referralUrl = useDashboardStore();
const props = defineProps({
    darkMode: Boolean,
    showRefferalModal: Boolean,
    handleRefferalModal: {
        type: Function,
    },
});

onMounted(() => {
    referralUrl.getCardCalculation();
});

const referralLink = computed(() => {
  return referralUrl.referralProfile?.referral_url
    ? `http://127.0.0.1:8000${referralUrl.referralProfile.referral_url}`
    : "";
});

const copyReferralLink = () => {
    navigator.clipboard.writeText(referralLink.value);
    alert("Copied the text: " + referralLink.value);
};
</script>