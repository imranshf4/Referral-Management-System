<template>
    <div :class="{ 'dark': darkMode, 'light': !darkMode }" class="min-h-screen flex">
        <!-- Sidebar Navigation -->
        <aside class="w-64 min-h-screen hidden lg:block theme-transition"
            :class="darkMode ? 'bg-gray-900 text-white' : 'bg-white text-gray-800 shadow-sm'">
            <div class="p-5 border-b" :class="darkMode ? 'border-gray-700' : 'border-gray-200'">
                <h1 class="text-xl font-bold flex items-center">
                    <i class="fas fa-wifi mr-2 text-blue-500"></i> Satisync Internet
                </h1>
                <p class="text-sm mt-1" :class="darkMode ? 'text-gray-400' : 'text-gray-600'">Samsung, Samsung Group</p>
            </div>

            <nav class="p-4 flex flex-col h-[calc(100vh-80px)]">
                <div class="flex-1">
                    <div class="mb-8">
                        <h2 class="text-xs uppercase tracking-wider mb-3 pl-2"
                            :class="darkMode ? 'text-blue-400' : 'text-blue-600'">Main</h2>
                        <ul>
                            <li v-for="item in mainNav" :key="item" class="mb-2">
                                <a href="#" class="flex items-center p-2 rounded-lg theme-transition"
                                    :class="darkMode ? 'hover:bg-gray-800' : 'hover:bg-blue-50'">
                                    <i class="fas fa-home mr-3 w-5"
                                        :class="darkMode ? 'text-blue-400' : 'text-blue-600'"></i> {{ item }}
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
                <div class="pt-4 border-t" :class="darkMode ? 'border-gray-700' : 'border-gray-200'">
                    <div class="p-2 rounded-lg text-center" :class="darkMode ? 'bg-gray-800' : 'bg-blue-50'">
                        <span class="text-sm font-medium mb-2 block">Theme</span>
                        <div class="flex space-x-2 justify-center">
                            <button @click="setLightMode"
                                class="mode-button p-2 rounded-lg flex items-center justify-center"
                                :class="!darkMode ? 'bg-blue-600 text-white active' : 'bg-gray-300 text-gray-700'">
                                <i class="fas fa-sun mr-1"></i> Light
                            </button>
                            <button @click="setDarkMode"
                                class="mode-button p-2 rounded-lg flex items-center justify-center"
                                :class="darkMode ? 'bg-blue-600 text-white active' : 'bg-gray-700 text-gray-300'">
                                <i class="fas fa-moon mr-1"></i> Dark
                            </button>
                        </div>
                    </div>
                </div>
            </nav>
        </aside>

        <!-- Main Content -->
        <main class="flex-1 overflow-auto theme-transition p-5" :class="darkMode ? 'bg-gray-800' : 'bg-gray-100'">
            <div class="bg-white rounded-lg pb-6 pt-2">
                <!-- Header -->
                <header
                    class="flex justify-between items-center theme-transition border-b border-gray-100  px-7 py-4 rounded-t-lg relative"
                    :class="darkMode ? 'bg-gray-900 text-white' : 'bg-white text-gray-800'">
                    <div class="w-2/8 relative">
                        <input type="text" placeholder="Type a command or search..."
                            class="bg-white focus:outline-none focus:shadow-outline border border-gray-300 rounded-lg py-2 px-4 pl-10 block w-full appearance-none leading-normal focus:ring-2 focus:ring-blue-600 focus:shadow-blue-300">
                        <svg viewBox="0 0 24 24" width="20" height="20" stroke="currentColor" stroke-width="2"
                            fill="none" stroke-linecap="round" stroke-linejoin="round"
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
                                    class="bg-white px-4 py-2 rounded-lg flex items-center gap-2 cursor-pointer text-[16px] text-gray-600"><svg
                                        viewBox="0 0 24 24" width="18" height="18" stroke="currentColor"
                                        stroke-width="2" fill="none" stroke-linecap="round" stroke-linejoin="round"
                                        class="css-i6dzq1">
                                        <rect x="9" y="9" width="13" height="13" rx="2" ry="2"></rect>
                                        <path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"></path>
                                    </svg> Copy</button>
                            </div>
                        </div>
                        <div class="flex flex-row justify-between gap-4 mt-4">
                            <div>
                                <p class="text-white text-sm">Share with</p>
                                <div class="flex flex-row gap-2 mt-1.5">
                                    <a href="" class="px-2 py-2 flex items-center justify-center bg-white rounded-lg">
                                        <img src="https://i.postimg.cc/261rrySm/WhatsApp.png" alt="">
                                    </a>
                                    <a href=""
                                        class="px-2 py-2 flex items-center justify-center bg-white rounded-lg text-gray-600">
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
                                        class="px-2 py-2 flex items-center justify-center bg-white rounded-lg text-gray-600">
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
                            class="bg-white px-4 py-2 w-full rounded-lg flex items-center justify-center gap-2 cursor-pointer text-[16px] text-gray-800 mt-4">Request
                            for New Connection</button>
                    </div>

                    <!-- card area -->
                    <div class="w-full xl:w-5/8">
                        <div class="bg-white px-4 py-5 border-1 border-gray-200 rounded-lg flex flex-row justify-between items-end mb-4"
                            style="background-image: url('https://i.postimg.cc/DZkpgVvr/Gradien2t.png');background-repeat: no-repeat;background-size: contain;">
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
                            <div class="bg-white px-4 py-4 border-1 border-gray-200 rounded-lg flex flex-row items-center"
                                style="background-image: url('https://i.postimg.cc/5tXz7j7v/Gradient.png');background-repeat: no-repeat;background-size: contain;">
                                <div class="bg-blue-200 p-2 rounded-full text-blue-600">
                                    <svg viewBox="0 0 24 24" width="18" height="18" stroke="currentColor"
                                        stroke-width="2" fill="none" stroke-linecap="round" stroke-linejoin="round"
                                        class="css-i6dzq1">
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
                            <div class="bg-white px-4 py-4 border-1 border-gray-200 rounded-lg flex flex-row items-center"
                                style="background-image: url('https://i.postimg.cc/5tXz7j7v/Gradient.png');background-repeat: no-repeat;background-size: contain;">
                                <div class="bg-blue-200 p-2 rounded-full text-blue-600">
                                    <svg viewBox="0 0 24 24" width="18" height="18" stroke="currentColor"
                                        stroke-width="2" fill="none" stroke-linecap="round" stroke-linejoin="round"
                                        class="css-i6dzq1">
                                        <polyline points="20 6 9 17 4 12"></polyline>
                                    </svg>
                                </div>
                                <div class="flex flex-col ml-4 gap-2">
                                    <span class="font-[600] text-gray-600">Total Success</span>
                                    <span class="font-semibold text-3xl text-gray-600">16</span>
                                </div>
                            </div>
                            <div class="bg-white px-4 py-4 border-1 border-gray-200 rounded-lg flex flex-row items-center"
                                style="background-image: url('https://i.postimg.cc/5tXz7j7v/Gradient.png');background-repeat: no-repeat;background-size: contain;">
                                <div class="bg-blue-200 p-2 rounded-full text-blue-600">
                                    <svg viewBox="0 0 24 24" width="18" height="18" stroke="currentColor"
                                        stroke-width="2" fill="none" stroke-linecap="round" stroke-linejoin="round"
                                        class="css-i6dzq1">
                                        <circle cx="18" cy="5" r="3"></circle>
                                        <circle cx="6" cy="12" r="3"></circle>
                                        <circle cx="18" cy="19" r="3"></circle>
                                        <line x1="8.59" y1="13.51" x2="15.42" y2="17.49"></line>
                                        <line x1="15.41" y1="6.51" x2="8.59" y2="10.49"></line>
                                    </svg>
                                </div>
                                <div class="flex flex-col ml-4 gap-2">
                                    <span class="font-[600] text-gray-600">Total Pending</span>
                                    <span class="font-semibold text-3xl text-gray-600">4</span>
                                </div>
                            </div>
                            <div class="bg-white px-4 py-4 border-1 border-gray-200 rounded-lg flex flex-row items-center"
                                style="background-image: url('https://i.postimg.cc/5tXz7j7v/Gradient.png');background-repeat: no-repeat;background-size: contain;">
                                <div class="bg-blue-200 p-2 rounded-full text-blue-600">
                                    <svg viewBox="0 0 24 24" width="18" height="18" stroke="currentColor"
                                        stroke-width="2" fill="none" stroke-linecap="round" stroke-linejoin="round"
                                        class="css-i6dzq1">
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
                    <div class="w-2/8 relative mt-2">
                        <input type="text" placeholder="Search..."
                            class="bg-white focus:outline-none focus:shadow-outline border border-gray-300 rounded-lg py-2 px-4 pl-10 block w-full appearance-none leading-normal focus:ring-2 focus:ring-blue-600">
                        <svg viewBox="0 0 24 24" width="20" height="20" stroke="currentColor" stroke-width="2"
                            fill="none" stroke-linecap="round" stroke-linejoin="round"
                            class="css-i6dzq1 absolute left-3 top-1/2 -translate-y-1/2 text-gray-400">
                            <circle cx="11" cy="11" r="8"></circle>
                            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                        </svg>
                    </div>

                    <div class="bg-white rounded-lg mt-4">
                        <!-- Table Container -->
                        <div class="overflow-x-auto rounded-lg">
                            <!-- Desktop Table -->
                            <table class="min-w-full divide-gray-200 md:table border border-gray-200">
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

                                <tbody class="bg-white divide-y divide-gray-200">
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

                            <!-- Mobile Cards -->
                            <div class="md:hidden space-y-4 p-4">
                                <div v-for="(row, index) in paginatedData" :key="index"
                                    class="bg-white border border-gray-200 rounded-lg shadow-sm p-4">
                                    <div class="flex justify-between items-start mb-2">
                                        <div>
                                            <h4 class="text-sm font-medium text-gray-900">{{ row.name }}</h4>
                                            <p class="text-xs text-gray-500">{{ row.date }}</p>
                                        </div>
                                        <span :class="{
                                            'bg-green-100 text-green-800': row.status === 'Success',
                                            'bg-yellow-100 text-yellow-800': row.status === 'Pending',
                                            'bg-red-100 text-red-800': row.status === 'Rejected'
                                        }" class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full">
                                            {{ row.status }}
                                        </span>
                                    </div>

                                    <div class="grid grid-cols-2 gap-2 text-sm">
                                        <div>
                                            <span class="font-medium text-gray-500">Phone:</span>
                                            <p class="text-gray-900">{{ row.phone }}</p>
                                        </div>
                                        <div>
                                            <span class="font-medium text-gray-500">Email:</span>
                                            <p class="text-gray-900 truncate">{{ row.email }}</p>
                                        </div>
                                        <div>
                                            <span class="font-medium text-gray-500">Discount:</span>
                                            <p class="text-gray-900">{{ row.discount || 'N/A' }}</p>
                                        </div>
                                        <div>
                                            <span class="font-medium text-gray-500">Points:</span>
                                            <p class="text-gray-900">{{ row.point || 'N/A' }}</p>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Pagination Buttons -->
                            <div class="flex justify-between items-center mt-4 text-gray-600">
                                <p>1 of {{ itemsPerPage }} row(s) selected.</p>
                                <div class="flex items-center gap-6 text-sm">

                                    <div class="space-x-2">
                                        <span>Rows per page</span>
                                        <select
                                            class="border rounded border-gray-600 bg-white w-12 h-7 outline-none px-1" v-model="itemsPerPage">
                                            <option value="10">10</option>
                                            <option value="20">20</option>
                                            <option value="30">30</option>
                                            <option value="40">40</option>
                                            <option value="50">50</option>
                                        </select>
                                    </div>

                                    <p>Page {{ currentPage }} of {{ totalPages }}</p>

                                    <div class="flex justify-center items-center space-x-2">
                                        <!-- Prev -->
                                        <button @click="changePage(currentPage - 1)" :disabled="currentPage === 1"
                                            class="border rounded border-gray-600 bg-white w-7 h-7 flex items-center justify-center">
                                            <svg viewBox="0 0 24 24" stroke="currentColor" stroke-width="2" fill="none"
                                                stroke-linecap="round" stroke-linejoin="round" :class="prevBtnColor">
                                                <polyline points="11 17 6 12 11 7"></polyline>
                                                <polyline points="18 17 13 12 18 7"></polyline>
                                            </svg>
                                        </button>

                                        <!-- First -->
                                        <button @click="changePage(1)"
                                            class="border rounded border-gray-400 bg-white w-7 h-7 flex items-center justify-center">
                                            <svg viewBox="0 0 24 24" stroke="currentColor" stroke-width="2" fill="none"
                                                stroke-linecap="round" stroke-linejoin="round" :class="firstBtnColor">
                                                <polyline points="15 18 9 12 15 6"></polyline>
                                            </svg>
                                        </button>

                                        <!-- Last -->
                                        <button @click="changePage(totalPages)"
                                            class="border rounded border-gray-600 bg-white w-7 h-7 flex items-center justify-center">
                                            <svg viewBox="0 0 24 24" stroke="currentColor" stroke-width="2" fill="none"
                                                stroke-linecap="round" stroke-linejoin="round" :class="lastBtnColor">
                                                <polyline points="9 18 15 12 9 6"></polyline>
                                            </svg>
                                        </button>

                                        <!-- Next -->
                                        <button @click="changePage(currentPage + 1)"
                                            :disabled="currentPage === totalPages"
                                            class="border rounded border-gray-600 bg-white w-7 h-7 flex items-center justify-center">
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
            </div>
        </main>
    </div>
</template>
<script setup>
import { computed, onMounted, ref, watchEffect } from 'vue';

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

// Sample data
const tableData = [
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(270) 555-0117', email: 'nathan@gmail.com', status: 'Success', discount: 200, point: 200 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(603) 555-0123', email: 'N/A', status: 'Pending', discount: 'N/A', point: 'N/A' },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(671) 555-0110', email: 'Jessica@gmail.com', status: 'Rejected', discount: 'N/A', point: 'N/A' },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(225) 555-0118', email: 'tanya@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(302) 555-0107', email: 'N/A', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(209) 555-0104', email: 'neveeh@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(201) 555-0124', email: 'michelle@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(239) 555-0108', email: 'sanders@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(207) 555-0119', email: 'curtis@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(270) 555-0117', email: 'nathan@gmail.com', status: 'Success', discount: 200, point: 200 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(603) 555-0123', email: 'N/A', status: 'Pending', discount: 'N/A', point: 'N/A' },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(671) 555-0110', email: 'Jessica@gmail.com', status: 'Rejected', discount: 'N/A', point: 'N/A' },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(225) 555-0118', email: 'tanya@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(302) 555-0107', email: 'N/A', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(209) 555-0104', email: 'neveeh@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(201) 555-0124', email: 'michelle@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(239) 555-0108', email: 'sanders@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(207) 555-0119', email: 'curtis@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(270) 555-0117', email: 'nathan@gmail.com', status: 'Success', discount: 200, point: 200 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(603) 555-0123', email: 'N/A', status: 'Pending', discount: 'N/A', point: 'N/A' },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(671) 555-0110', email: 'Jessica@gmail.com', status: 'Rejected', discount: 'N/A', point: 'N/A' },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(225) 555-0118', email: 'tanya@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(302) 555-0107', email: 'N/A', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(209) 555-0104', email: 'neveeh@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(201) 555-0124', email: 'michelle@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(239) 555-0108', email: 'sanders@gmail.com', status: 'Success', discount: 10, point: 100 },
    { date: '29 January, 2019', name: 'Forhad Sheikh', phone: '(207) 555-0119', email: 'curtis@gmail.com', status: 'Success', discount: 10, point: 100 }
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
})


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