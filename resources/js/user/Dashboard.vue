<template>
    <div :class="{ 'dark': darkMode, 'light': !darkMode }" class="flex flex-row w-full relative">
        <Sidebar :dark-mode="darkMode" :main-nav="mainNav" :activity-nav="activityNav" :others-nav="othersNav"
            :social-media="socialMedia" :offers="offers" :setDarkMode="setDarkMode" :setLightMode="setLightMode"
            :sidebarOpen="sidebarOpen" />

        <!-- Main Content -->
        <div class="bg-gray-50 sm:bg-white rounded-lg pb-6 pt-2 w-[100%] lg:w-9/12 xl:w-10/12">
            <!-- Header -->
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
                            <svg viewBox="0 0 24 24" width="20" height="20" stroke="currentColor" stroke-width="2"
                                fill="none" stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                                <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
                            </svg>
                        </div>
                        <div class="relative">
                            <svg viewBox="0 0 24 24" width="20" height="20" stroke="currentColor" stroke-width="2"
                                fill="none" stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                                <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"></path>
                                <path d="M13.73 21a2 2 0 0 1-3.46 0"></path>
                            </svg>
                            <span
                                class="absolute -top-1 -right-1 bg-red-500 text-white rounded-full w-4 h-4 text-xs flex items-center justify-center">3</span>
                        </div>

                    </div>
                    <div class="flex items-center px-3 py-1.5 rounded-lg bg-gray-100  text-gray-400 cursor-pointer">
                        <img src="https://images.unsplash.com/photo-1633332755192-727a05c4013d?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8YXZhdGFyfGVufDB8fDB8fHww"
                            alt="User" class="w-6 h-6 rounded-full">
                        <svg viewBox="0 0 24 24" width="20" height="20" stroke="currentColor" stroke-width="2"
                            fill="none" stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                            <polyline points="6 9 12 15 18 9"></polyline>
                        </svg>
                    </div>
                </div>
            </header>

            <!-- Content Area -->
            <div class="flex flex-col md:flex-row gap-6 px-7 pb-4 pt-6">
                <div class="w-full xl:w-3/8 bg-blue-600 px-7 py-5 rounded-lg flex flex-col justify-between">
                    <h1 class="text-3xl font-bold mb-2 text-white">Refried friend and Get ৳10 off Get up to ৳600.
                    </h1>
                    <div>
                        <p class="text-sm text-white mb-1">Your referral invite link</p>
                        <div class="flex flex-row gap-2">
                            <input type="text" placeholder="saltsync.com/EApVptt1jL3saltsync.com/EApVptt1jL3"
                                class="bg-blue-600 focus:outline-none focus:shadow-outline border border-gray-50 rounded-lg px-4 block w-full appearance-none leading-normal focus:ring-2 focus:ring-blue-600">
                            <button
                                class=" bg-gray-50 sm:bg-white  px-4 py-2 rounded-lg flex items-center gap-2 cursor-pointer text-[16px] text-gray-600"><svg
                                    viewBox="0 0 24 24" width="18" height="18" stroke="currentColor" stroke-width="2"
                                    fill="none" stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                                    <rect x="9" y="9" width="13" height="13" rx="2" ry="2"></rect>
                                    <path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"></path>
                                </svg> Copy</button>
                        </div>
                    </div>
                    <div class="flex flex-row justify-between gap-4 mt-4">
                        <div>
                            <p class="text-white text-sm">Share with</p>
                            <div class="flex flex-row gap-2 mt-1.5">
                                <a href=""
                                    class="px-2 py-2 flex items-center justify-center  bg-gray-50 sm:bg-white  rounded-lg">
                                    <img src="https://i.postimg.cc/261rrySm/WhatsApp.png" alt="">
                                </a>
                                <a href=""
                                    class="px-2 py-2 flex items-center justify-center  bg-gray-50 sm:bg-white  rounded-lg text-gray-600">
                                    <svg viewBox="0 0 24 24" width="18" height="18" stroke="currentColor"
                                        stroke-width="2" fill="none" stroke-linecap="round" stroke-linejoin="round"
                                        class="css-i6dzq1">
                                        <path
                                            d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z">
                                        </path>
                                        <polyline points="22,6 12,13 2,6"></polyline>
                                    </svg>
                                </a>
                                <a href=""
                                    class="px-2 py-2 flex items-center justify-center  bg-gray-50 sm:bg-white  rounded-lg text-gray-600">
                                    <svg viewBox="0 0 24 24" width="18" height="18" stroke="currentColor"
                                        stroke-width="2" fill="none" stroke-linecap="round" stroke-linejoin="round"
                                        class="css-i6dzq1">
                                        <path d="M18 2h-3a5 5 0 0 0-5 5v3H7v4h3v8h4v-8h3l1-4h-4V7a1 1 0 0 1 1-1h3z">
                                        </path>
                                    </svg>
                                </a>
                            </div>
                        </div>
                        <div>
                            <p class="text-white text-sm">Scan Me</p>
                            <img src="https://i.postimg.cc/6QQSR0jt/image-2.png" class="w-14 h-14 mt-1.5" alt="">
                        </div>
                    </div>
                    <button
                        class=" bg-gray-50 sm:bg-white  px-4 py-2 w-full rounded-lg flex items-center justify-center gap-2 cursor-pointer text-[16px] text-gray-800 mt-4" @click="handleRefferalModal">Request
                        for New Connection</button>
                </div>

                <!-- card area -->
                <div class="w-full xl:w-5/8">
                    <div
                        class="px-4 py-5 border border-gray-200 rounded-lg flex flex-row justify-between items-end mb-4 bg-[url('https://i.postimg.cc/DZkpgVvr/Gradien2t.png')] bg-no-repeat bg-cover lg:bg-contain">
                        <div class="flex flex-row gap-4">
                            <img src="https://i.postimg.cc/Y9zWH67L/image.png" class="w-16 h-21" alt="">
                            <div class="flex flex-col justify-between">
                                <p class="font-[600] text-gray-600">Reword Point</p>
                                <span><b class="font-semibold text-3xl text-gray-600">200</b><sub
                                        class="text-3xl text-gray-600 pl-1">৳ 2000</sub></span>
                            </div>
                        </div>
                        <button class="bg-blue-600 px-3 py-1 rounded-lg text-white">Upgrade</button>
                    </div>
                    <div class="grid grid-cols-2 gap-4">
                        <div
                            class=" bg-gray-50 sm:bg-white  px-4 py-4 border-1 border-gray-200 rounded-lg flex flex-row items-center bg-[url('https://i.postimg.cc/5tXz7j7v/Gradient.png')] bg-no-repeat bg-cover xl:bg-contain">
                            <div class="bg-blue-200 p-2 rounded-full text-blue-600">
                                <svg viewBox="0 0 24 24" width="18" height="18" stroke="currentColor" stroke-width="2"
                                    fill="none" stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                                    <circle cx="18" cy="5" r="3"></circle>
                                    <circle cx="6" cy="12" r="3"></circle>
                                    <circle cx="18" cy="19" r="3"></circle>
                                    <line x1="8.59" y1="13.51" x2="15.42" y2="17.49"></line>
                                    <line x1="15.41" y1="6.51" x2="8.59" y2="10.49"></line>
                                </svg>
                            </div>
                            <div class="flex flex-col ml-4 gap-2">
                                <span class="font-[600] text-gray-600">Total Reward</span>
                                <span class="font-semibold text-3xl text-gray-600">20</span>
                            </div>
                        </div>
                        <div
                            class=" bg-gray-50 sm:bg-white  px-4 py-4 border-1 border-gray-200 rounded-lg flex flex-row items-center bg-[url('https://i.postimg.cc/5tXz7j7v/Gradient.png')] bg-no-repeat bg-cover xl:bg-contain">
                            <div class="bg-blue-200 p-2 rounded-full text-blue-600">
                                <svg viewBox="0 0 24 24" width="18" height="18" stroke="currentColor" stroke-width="2"
                                    fill="none" stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                                    <polyline points="20 6 9 17 4 12"></polyline>
                                </svg>
                            </div>
                            <div class="flex flex-col ml-4 gap-2">
                                <span class="font-[600] text-gray-600">Total Success</span>
                                <span class="font-semibold text-3xl text-gray-600">16</span>
                            </div>
                        </div>
                        <div
                            class=" bg-gray-50 sm:bg-white  px-4 py-4 border-1 border-gray-200 rounded-lg flex flex-row items-center bg-[url('https://i.postimg.cc/5tXz7j7v/Gradient.png')] bg-no-repeat bg-cover xl:bg-contain">
                            <div class="bg-blue-200 p-2 rounded-full text-blue-600">
                                <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24">
                                    <path fill="currentColor"
                                        d="M6 4H4V2h16v2h-2v2c0 1.615-.816 2.915-1.844 3.977c-.703.726-1.558 1.395-2.425 2.023c.867.628 1.722 1.297 2.425 2.023C17.184 15.085 18 16.385 18 18v2h2v2H4v-2h2v-2c0-1.615.816-2.915 1.844-3.977c.703-.726 1.558-1.395 2.425-2.023c-.867-.628-1.722-1.297-2.425-2.023C6.816 8.915 6 7.615 6 6zm2 0v2c0 .885.434 1.71 1.281 2.586c.727.751 1.674 1.454 2.719 2.192c1.045-.738 1.992-1.441 2.719-2.192C15.566 7.71 16 6.885 16 6V4zm4 9.222c-1.045.738-1.992 1.441-2.719 2.192C8.434 16.29 8 17.115 8 18v2h8v-2c0-.885-.434-1.71-1.281-2.586c-.727-.751-1.674-1.454-2.719-2.192" />
                                </svg>
                            </div>
                            <div class="flex flex-col ml-4 gap-2">
                                <span class="font-[600] text-gray-600">Total Pending</span>
                                <span class="font-semibold text-3xl text-gray-600">4</span>
                            </div>
                        </div>
                        <div
                            class=" bg-gray-50 sm:bg-white  px-4 py-4 border-1 border-gray-200 rounded-lg flex flex-row items-center bg-[url('https://i.postimg.cc/5tXz7j7v/Gradient.png')] bg-no-repeat bg-cover xl:bg-contain">
                            <div class="bg-blue-200 p-2 rounded-full text-blue-600">
                                <svg viewBox="0 0 24 24" width="18" height="18" stroke="currentColor" stroke-width="2"
                                    fill="none" stroke-linecap="round" stroke-linejoin="round" class="css-i6dzq1">
                                    <line x1="18" y1="6" x2="6" y2="18"></line>
                                    <line x1="6" y1="6" x2="18" y2="18"></line>
                                </svg>
                            </div>
                            <div class="flex flex-col ml-4 gap-2">
                                <span class="font-[600] text-gray-600">Total Rejected</span>
                                <span class="font-semibold text-3xl text-gray-600">0</span>
                            </div>
                        </div>

                    </div>
                </div>
            </div>

            <!-- responsive table -->
            <div class="border-1 border-gray-200 mx-7 mt-1 rounded-lg pt-6 pb-4 px-7">
                <h1>My Refferal History</h1>
                <div class="w-full sm:w-2/8 relative mt-2">
                    <input type="text" placeholder="Search..."
                        class="bg-gray-50 sm:bg-white  focus:outline-none focus:shadow-outline border border-gray-300 rounded-lg py-2 px-4 pl-10 block w-full appearance-none leading-normal focus:ring-2 focus:ring-blue-600">
                    <svg viewBox="0 0 24 24" width="20" height="20" stroke="currentColor" stroke-width="2" fill="none"
                        stroke-linecap="round" stroke-linejoin="round"
                        class="css-i6dzq1 absolute left-3 top-1/2 -translate-y-1/2 text-gray-400">
                        <circle cx="11" cy="11" r="8"></circle>
                        <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                    </svg>
                </div>

                <div class=" bg-gray-50 sm:bg-white  rounded-lg mt-4">
                    <!-- Table Container -->
                    <div class="overflow-x-auto rounded-lg">
                        <!-- Desktop Table -->
                        <table class="min-w-full divide-gray-200 md:table border border-gray-200 hidden sm:block">
                            <thead class="bg-gray-50">
                                <tr>
                                    <th v-for="(header, index) in headers" :key="index"
                                        class="px-6 py-3 text-left text-sm text-gray-900 font-semibold uppercase tracking-wider cursor-pointer hover:bg-gray-100"
                                        @click="sortTable(header.key)">

                                        <input type="checkbox"
                                            class="h-5 w-5 border-gray-100 font-normal align-middle relative -top-0.5 focus:ring-blue-500 cursor-pointer mr-1 rounded-md"
                                            v-if="index == 0">
                                        {{ header.label }}
                                    </th>
                                </tr>
                            </thead>

                            <tbody class=" bg-gray-50 sm:bg-white  divide-gray-200">
                                <tr v-for="(row, index) in displayedItems" :key="index"
                                    class="hover:bg-gray-50 transition-colors duration-150">
                                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                                        <input type="checkbox"
                                            class="h-4 w-4 border-gray-100 font-normal align-middle relative -top-0.5 rounded-md focus:ring-blue-500 cursor-pointer mr-1">
                                        {{ row.date }}
                                    </td>
                                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ row.name }}
                                    </td>
                                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ row.phone }}
                                    </td>
                                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ row.email }}
                                    </td>
                                    <td class="px-6 py-4 whitespace-nowrap">
                                        <span :class="{
                                            'bg-green-100 text-green-800': row.status === 'Success',
                                            'bg-yellow-100 text-yellow-800': row.status === 'Pending',
                                            'bg-red-100 text-red-800': row.status === 'Rejected'
                                        }" class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full">
                                            {{ row.status }}
                                        </span>
                                    </td>
                                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ row.discount ||
                                        'N/A' }}</td>
                                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ row.point ||
                                        'N/A' }}</td>
                                </tr>
                            </tbody>
                        </table>

                        <!-- Mobile Table -->
                        <table class="sm:hidden min-w-full divide-gray-200 table border border-gray-200">
                            <thead class="bg-gray-50">
                                <tr>
                                    <th v-for="(header, index) in mobileHeaders" :key="index"
                                        class="px-6 py-3 text-left text-sm text-gray-900 font-semibold uppercase tracking-wider cursor-pointer hover:bg-gray-100"
                                        @click="sortTable(header.key)">

                                        <input type="checkbox"
                                            class="h-5 w-5 border-gray-100 font-normal align-middle relative -top-0.5 focus:ring-blue-500 cursor-pointer mr-1 rounded-md"
                                            v-if="index == 0">
                                        {{ header.label }}
                                    </th>
                                </tr>
                            </thead>

                            <tbody class=" bg-gray-50 sm:bg-white  divide-gray-200">
                                <tr v-for="(row, index) in displayedItems" :key="index"
                                    class="hover:bg-gray-50 transition-colors duration-150">
                                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                                        <input type="checkbox"
                                            class="h-4 w-4 border-gray-100 font-normal align-middle relative -top-0.5 rounded-md focus:ring-blue-500 cursor-pointer mr-1">
                                        <span class="font-semibold">{{ row.name }}</span><br>
                                        <span class="pl-4.5">{{ row.date }} // {{ row.time }}</span>
                                    </td>
                                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ row.point }}
                                    </td>
                                </tr>
                            </tbody>
                        </table>

                        <!-- desktop Pagination Buttons -->
                        <div class="flex justify-between items-center mt-4 text-gray-600">
                            <p>{{ currentPage }} of {{ itemsPerPage }} row(s) selected.</p>
                            <div class="flex items-center gap-6 text-sm">

                                <div class="space-x-2 hidden sm:block">
                                    <span>Rows per page</span>
                                    <select
                                        class="border rounded border-gray-600  bg-gray-50 sm:bg-white  w-12 h-7 outline-none px-1"
                                        v-model="itemsPerPage">
                                        <option value="10">10</option>
                                        <option value="20">20</option>
                                        <option value="30">30</option>
                                        <option value="40">40</option>
                                        <option value="50">50</option>
                                    </select>
                                </div>

                                <p class='hidden sm:block'>Page {{ currentPage }} of {{ totalPages }}</p>

                                <div class="flex justify-center items-center space-x-2">
                                    <!-- Prev -->
                                    <button @click="changePage(currentPage - 1)" :disabled="currentPage === 1"
                                        class="border rounded border-gray-600  bg-gray-50 sm:bg-white  w-7 h-7 flex items-center justify-center">
                                        <svg viewBox="0 0 24 24" stroke="currentColor" stroke-width="2" fill="none"
                                            stroke-linecap="round" stroke-linejoin="round" :class="prevBtnColor">
                                            <polyline points="11 17 6 12 11 7"></polyline>
                                            <polyline points="18 17 13 12 18 7"></polyline>
                                        </svg>
                                    </button>

                                    <!-- First -->
                                    <button @click="changePage(1)"
                                        class="border rounded border-gray-400  bg-gray-50 sm:bg-white  w-7 h-7 flex items-center justify-center">
                                        <svg viewBox="0 0 24 24" stroke="currentColor" stroke-width="2" fill="none"
                                            stroke-linecap="round" stroke-linejoin="round" :class="firstBtnColor">
                                            <polyline points="15 18 9 12 15 6"></polyline>
                                        </svg>
                                    </button>

                                    <!-- Last -->
                                    <button @click="changePage(totalPages)"
                                        class="border rounded border-gray-600  bg-gray-50 sm:bg-white  w-7 h-7 flex items-center justify-center">
                                        <svg viewBox="0 0 24 24" stroke="currentColor" stroke-width="2" fill="none"
                                            stroke-linecap="round" stroke-linejoin="round" :class="lastBtnColor">
                                            <polyline points="9 18 15 12 9 6"></polyline>
                                        </svg>
                                    </button>

                                    <!-- Next -->
                                    <button @click="changePage(currentPage + 1)" :disabled="currentPage === totalPages"
                                        class="border rounded border-gray-600  bg-gray-50 sm:bg-white  w-7 h-7 flex items-center justify-center">
                                        <svg viewBox="0 0 24 24" stroke="currentColor" stroke-width="2" fill="none"
                                            stroke-linecap="round" stroke-linejoin="round" :class="nextBtnColor">
                                            <polyline points="13 17 18 12 13 7"></polyline>
                                            <polyline points="6 17 11 12 6 7"></polyline>
                                        </svg>
                                    </button>
                                </div>
                            </div>
                        </div>

                    </div>

                </div>
            </div>

            <div
                class="bg-[url('https://i.postimg.cc/jjB2wWcy/Background.png')] bg-no-repeat bg-cover text-gray-600 flex flex-row items-center justify-between sm:hidden relative shadow-[0px_4px_16px_0px_rgba(0, 6, 23, .5)] z-10 mt-13 ">
                <!-- left side menu -->
                <div class="flex flex-row gap-6 pl-5 xs:pl-10 justify-center py-5">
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

        <!-- modal -->

        <div class="bg-[#020617B2] flex items-center justify-center p-4 absolute z-[99999] w-full h-full"
            v-if="showRefferalModal" @click="handleRefferalModal">
            <div class="max-w-2xl bg-white w-full sm:w-4/8 lg:w-3/8 xl:w-2/8 text-left absolute right-0 top-0">
                <!-- Header -->
                <div class="text-gray-600 text-center pt-4">
                    <h1 class="text-2xl font-bold">New Connection Referred</h1>
                </div>

                <!-- Form Section -->
                <div class="px-6 py-4">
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
    </div>

</template>
<script setup>
import { computed, onMounted, ref, watchEffect } from 'vue';
import Sidebar from './sidebar.vue';

const darkMode = ref(false);
const mainNav = ref(['Home', 'Offer', 'Package']);
const activityNav = ref(['Task', 'Referral', 'Accounting', 'Report']);
const othersNav = ref(['Notification', 'My account']);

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

const headers = ref([
    { label: 'Date', key: 'date' },
    { label: 'Name', key: 'name' },
    { label: 'Phone', key: 'phone' },
    { label: 'Email', key: 'email' },
    { label: 'Status', key: 'status' },
    { label: 'Discount', key: 'discount' },
    { label: 'Point', key: 'point' }
]);
const mobileHeaders = ref([
    { label: 'Channel & Date', key: 'date' },
    { label: 'Points', key: 'points' },
]);

// Sample data
const tableData = [
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(270) 555-0117', email: 'nathan@gmail.com', status: 'Success', discount: 200, point: 200 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(603) 555-0123', email: 'N/A', status: 'Pending', discount: 'N/A', point: 'N/A' },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(671) 555-0110', email: 'Jessica@gmail.com', status: 'Rejected', discount: 'N/A', point: 'N/A' },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(225) 555-0118', email: 'tanya@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(302) 555-0107', email: 'N/A', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(209) 555-0104', email: 'neveeh@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(201) 555-0124', email: 'michelle@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(239) 555-0108', email: 'sanders@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(207) 555-0119', email: 'curtis@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(270) 555-0117', email: 'nathan@gmail.com', status: 'Success', discount: 200, point: 200 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(603) 555-0123', email: 'N/A', status: 'Pending', discount: 'N/A', point: 'N/A' },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(671) 555-0110', email: 'Jessica@gmail.com', status: 'Rejected', discount: 'N/A', point: 'N/A' },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(225) 555-0118', email: 'tanya@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(302) 555-0107', email: 'N/A', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(209) 555-0104', email: 'neveeh@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(201) 555-0124', email: 'michelle@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(239) 555-0108', email: 'sanders@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(207) 555-0119', email: 'curtis@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(270) 555-0117', email: 'nathan@gmail.com', status: 'Success', discount: 200, point: 200 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(603) 555-0123', email: 'N/A', status: 'Pending', discount: 'N/A', point: 'N/A' },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(671) 555-0110', email: 'Jessica@gmail.com', status: 'Rejected', discount: 'N/A', point: 'N/A' },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(225) 555-0118', email: 'tanya@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(302) 555-0107', email: 'N/A', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(209) 555-0104', email: 'neveeh@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(201) 555-0124', email: 'michelle@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(239) 555-0108', email: 'sanders@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', time: '16:39:24 PM', name: 'Forhad Sheikh', phone: '(207) 555-0119', email: 'curtis@gmail.com', status: 'Success', discount: 10, point: 100 }
];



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

// pagination
const itemsPerPage = ref(10);
const currentPage = ref(1);

watchEffect(() => {
    if (tableData.length < itemsPerPage.value) {
        itemsPerPage.value = tableData.length;
    }
});

const totalPages = computed(() => {
    return Math.ceil(tableData.length / itemsPerPage.value);
});

const prevBtnColor = computed(() =>
    currentPage.value === 1 ? "text-gray-400" : "text-gray-600"
);

const firstBtnColor = computed(() =>
    currentPage.value === 1 ? "text-gray-400" : "text-gray-600"
);

const nextBtnColor = computed(() =>
    currentPage.value === totalPages.value ? "text-gray-400" : "text-gray-600"
);

const lastBtnColor = computed(() =>
    currentPage.value === totalPages.value ? "text-gray-400" : "text-gray-600"
);

function changePage(page) {
    if (page >= 1 && page <= totalPages.value) {
        currentPage.value = page;
    }
}

const displayedItems = computed(() => {
    const startIndex = (currentPage.value - 1) * itemsPerPage.value;
    return tableData.slice(startIndex, startIndex + itemsPerPage.value)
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