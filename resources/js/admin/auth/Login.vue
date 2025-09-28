<template>
    <div class="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-100 flex items-center justify-center p-4">
        <div class="w-full max-w-md">
            <!-- Login Form -->
            <div v-if="currentView === 'login'" class="bg-white rounded-2xl shadow-xl p-8 transition-all duration-500">
                <div class="text-center mb-8">
                    <div
                        class="w-16 h-16 bg-gradient-to-r from-purple-500 to-indigo-600 rounded-full flex items-center justify-center mx-auto mb-4 shadow-md">
                        <i class="fas fa-lock text-white text-2xl"></i>
                    </div>
                    <h1 class="text-2xl font-bold text-gray-800">Welcome Back</h1>
                    <p class="text-gray-600 mt-2">Sign in to your account to continue</p>
                </div>

                <form @submit.prevent="handleLogin" class="space-y-6">
                    <div>
                        <label for="email" class="block text-sm font-medium text-gray-700 mb-1">Email Address</label>
                        <div class="relative">
                            <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                <i class="fas fa-envelope text-gray-400"></i>
                            </div>
                            <input id="email" type="email" v-model="loginForm.email"
                                class="pl-10 w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all duration-300"
                                placeholder="you@example.com">
                        </div>
                    </div>

                    <div>
                        <label for="password" class="block text-sm font-medium text-gray-700 mb-1">Password</label>
                        <div class="relative">
                            <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                <i class="fas fa-lock text-gray-400"></i>
                            </div>
                            <input id="password" :type="showPassword ? 'text' : 'password'" v-model="loginForm.password"
                                class="pl-10 pr-10 w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all duration-300"
                                placeholder="••••••••">
                            <button type="button" class="absolute inset-y-0 right-0 pr-3 flex items-center"
                                @click="showPassword = !showPassword">
                                <i
                                    :class="showPassword ? 'fas fa-eye-slash text-gray-400' : 'fas fa-eye text-gray-400'"></i>
                            </button>
                        </div>
                    </div>

                    <div class="flex items-center justify-between">
                        <div class="flex items-center">
                            <input id="remember-me" type="checkbox" v-model="loginForm.rememberMe"
                                class="h-4 w-4 text-indigo-600 focus:ring-indigo-500 border-gray-300 rounded">
                            <label for="remember-me" class="ml-2 block text-sm text-gray-700">Remember me</label>
                        </div>

                        <a href="#"
                            class="text-sm text-indigo-600 hover:text-indigo-500 transition-colors duration-300">Forgot
                            password?</a>
                    </div>

                    <button type="submit"
                        class="w-full bg-gradient-to-r from-purple-500 to-indigo-600 text-white py-3 px-4 rounded-lg hover:from-purple-600 hover:to-indigo-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500 transition-all duration-300 transform hover:-translate-y-0.5 shadow-md hover:shadow-lg"
                        :class="isLoading ? 'opacity-70 cursor-not-allowed' : ''" :disabled="isLoading">
                        <span v-if="!isLoading">Sign In</span>
                        <span v-else class="flex items-center justify-center">
                            <i class="fas fa-spinner fa-spin mr-2"></i> Signing In...
                        </span>
                    </button>
                </form>

                <div class="mt-6">
                    <div class="relative">
                        <div class="absolute inset-0 flex items-center">
                            <div class="w-full border-t border-gray-300"></div>
                        </div>
                        <div class="relative flex justify-center text-sm">
                            <span class="px-2 bg-white text-gray-500">Or continue with</span>
                        </div>
                    </div>

                    <div class="mt-4 grid grid-cols-3 gap-3">
                        <button
                            class="w-full inline-flex justify-center py-2 px-4 border border-gray-300 rounded-md shadow-sm bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 transition-colors duration-300">
                            <i class="fab fa-google text-red-500"></i>
                        </button>
                        <button
                            class="w-full inline-flex justify-center py-2 px-4 border border-gray-300 rounded-md shadow-sm bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 transition-colors duration-300">
                            <i class="fab fa-facebook-f text-blue-600"></i>
                        </button>
                        <button
                            class="w-full inline-flex justify-center py-2 px-4 border border-gray-300 rounded-md shadow-sm bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 transition-colors duration-300">
                            <i class="fab fa-github text-gray-800"></i>
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

</template>

<script setup>
import axios from 'axios';
import { ref } from 'vue';
import { useRouter } from 'vue-router';

const currentView = ref('login');
const showPassword = ref(false);
const isLoading = ref(false);

const router = useRouter();
const errors = ref({})
const loginForm = ref({
    email: '',
    password: '',
    rememberMe: false
});


const handleLogin = async () => {
    isLoading.value = true;
    try {
        const response = await axios.post('/api/admin/login', loginForm.value);
        isLoading.value = false;
        console.log('response:', response.data);

        if (response.data.success) {
            router.push(response.data.redirect);
        } else {
            alert(response.data.message);
        }
    } catch (error) {
        isLoading.value = false;
        alert(error.response?.data?.message || 'Login failed');
    }
};

</script>