<template>
    <transition name="fade">
        <div class="bg-[#020617B2] flex items-center justify-center p-4 absolute z-[99999] w-full h-full "
            v-if="showRefferalModal">
            <div
                class="max-w-2xl bg-white w-full sm:w-4/8 lg:w-3/8 xl:w-2/8 text-left absolute right-0 top-0 bg-[url('https://i.postimg.cc/tJWpwtfK/Gradient.png')] bg-no-repeat bg-cotain">

                <!-- Header -->
                <div class="text-gray-600 text-center pt-4">
                    <h1 class="text-2xl font-bold">New Connection Referred</h1>
                    <i class="fa fa-times cursor-pointer text-red-500 absolute top-6 right-6 font-bold"
                        aria-hidden="true" @click="handleRefferalModal"></i>
                </div>

                <!-- Form Section -->
                <div class="px-5 py-4">
                    <form class="space-y-6">
                        <!-- Name Field -->
                        <div>
                            <label class="block text-gray-700 font-medium mb-2">Name*</label>
                            <div class="relative">
                                <input type="text" placeholder="Enter name"
                                    class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-200">

                            </div>
                        </div>

                        <!-- Phone Field -->
                        <div>
                            <label class="block text-gray-700 font-medium mb-2">Phone*</label>
                            <div class="relative">
                                <input type="tel" placeholder="Enter phone number"
                                    class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-200">

                            </div>
                        </div>

                        <!-- Email Field -->
                        <div>
                            <label class="block text-gray-700 font-medium mb-2">Email*</label>
                            <div class="relative">
                                <input type="email" placeholder="Enter email address"
                                    class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-200">
                            </div>
                        </div>

                        <!-- District Name Field -->
                        <div>
                            <label class="block text-gray-700 font-medium mb-2">District Name*</label>
                            <div class="relative">
                                <select
                                    class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent appearance-none bg-white">
                                    <option>Select district name</option>
                                    <option>Downtown District</option>
                                    <option>North District</option>
                                    <option>South District</option>
                                    <option>East District</option>
                                    <option>West District</option>
                                </select>
                            </div>
                        </div>

                        <!-- Unsatila Name Field -->
                        <div>
                            <label class="block text-gray-700 font-medium mb-2">Unsatila Name*</label>
                            <div class="relative">
                                <select
                                    class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent appearance-none bg-white">
                                    <option>Select upstairs name</option>
                                    <option>First Floor</option>
                                    <option>Second Floor</option>
                                    <option>Third Floor</option>
                                    <option>Penthouse</option>
                                </select>
                            </div>
                        </div>

                        <!-- Address Field -->
                        <div>
                            <label class="block text-gray-700 font-medium mb-2">Address*</label>
                            <div class="relative">
                                <textarea placeholder="Enter address" rows="3"
                                    class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-200"></textarea>
                            </div>
                        </div>

                        <!-- Package Name Field -->
                        <div>
                            <label class="block text-gray-700 font-medium mb-2">Package Name*</label>
                            <div class="relative">
                                <select
                                    class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent appearance-none bg-white">
                                    <option>Select package</option>
                                    <option>Basic Package</option>
                                    <option>Standard Package</option>
                                    <option>Premium Package</option>
                                    <option>Ultimate Package</option>
                                </select>
                            </div>
                        </div>

                        <!-- Submit Button -->
                        <div class="pt-4">
                            <button type="submit"
                                class="w-full bg-gradient-to-r from-blue-600 to-blue-800 text-white py-3 rounded-lg font-semibold hover:from-blue-700 hover:to-blue-900 transition-all duration-200 shadow-md hover:shadow-lg">
                                Request for New Connection
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </transition>
</template>
<script setup>
import { defineProps } from "vue";
const props = defineProps({
    darkmode: Boolean,
    showRefferalModal: Boolean,
    handleRefferalModal: {
        type: Function,
        default: () => { }
    }
});
</script>

<style>
.fade-enter-active,
.fade-leave-active {
    transition: all 2s ease;
}

.fade-enter-from,
.fade-leave-to {
    opacity: 0;
}

.fade-enter-to,
.fade-leave-from {
    opacity: 1;
}
</style>