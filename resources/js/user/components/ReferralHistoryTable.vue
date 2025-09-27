<template>
    <div class=" mx-5 mt-1 rounded-lg pt-6 pb-4 px-5"
        :class="darkMode ? 'bg-[#020617] text-white/60 border-1 border-gray-50/20' : 'bg-gray-50 text-gray-800 border-1 border-gray-200'">
        <h1>My Refferal History</h1>
        <div class="w-full sm:w-2/8 relative mt-2">
            <input type="text" placeholder="Search..." class="rounded-lg py-2 px-4 pl-10 block w-full "
                :class="darkMode ? 'bg-[#020617] border-1 border-gray-50/20 focus:outline-none focus:shadow-outline focus:ring-2 focus:ring-blue-600/40' : 'bg-gray-50 focus:outline-none focus:shadow-outline border text-white/60 border-gray-300 appearance-none leading-normal focus:ring-2 focus:ring-blue-600/40'">
            <svg viewBox="0 0 24 24" width="20" height="20" stroke="currentColor" stroke-width="2" fill="none"
                stroke-linecap="round" stroke-linejoin="round"
                class="css-i6dzq1 absolute left-3 top-1/2 -translate-y-1/2 text-gray-400">
                <circle cx="11" cy="11" r="8"></circle>
                <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
            </svg>
        </div>

        <div class="rounded-lg mt-4">
            <!-- Table Container -->
            <div class="overflow-x-auto rounded-lg">
                <!-- Desktop Table -->
                <table class="min-w-full divide-gray-200 md:table border border-gray-200 hidden sm:block"
                    :class="darkMode ? 'bg-[#020617] text-white/60 border-1 border-gray-50/20' : 'bg-gray-50 text-gray-800 border-1 border-gray-200'">
                    <thead
                        :class="darkMode ? 'bg-[#020617] text-white/60 border-1 border-gray-50/20' : 'bg-gray-50 text-gray-800 border-1 border-gray-200'">
                        <tr>
                            <th v-for="(header, index) in headers" :key="index"
                                class="px-6 py-3 text-left text-sm  font-semibold uppercase tracking-wider cursor-pointer"
                                @click="sortTable(header.key)">

                                <input type="checkbox"
                                    class="h-5 w-5 border-gray-100 font-normal align-middle relative -top-0.5 focus:ring-blue-500 cursor-pointer mr-1 rounded-md"
                                    v-if="index == 0">
                                {{ header.label }}
                            </th>
                        </tr>
                    </thead>

                    <tbody class=" divide-gray-200"
                        :class="darkMode ? 'bg-[#020617] text-white/60 border-1 border-gray-50/20' : 'bg-gray-50 text-gray-800 border-1 border-gray-200'">
                        <tr v-for="(row, index) in displayedItems" :key="index" class="transition-colors duration-150"
                            :class="darkMode ? 'hover:bg-gray-50/20' : 'hover:bg-gray-100 '">
                            <td class="px-6 py-4 whitespace-nowrap text-sm ">
                                <input type="checkbox"
                                    class="h-4 w-4 border-gray-100 font-normal align-middle relative -top-0.5 rounded-md focus:ring-blue-500 cursor-pointer mr-1">
                                {{ row.date }}
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm ">{{ row.name }}
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm ">{{ row.phone }}
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm ">{{ row.email }}
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap">
                                <span :class="[
                                    row.status === 'Success'
                                        ? (darkMode ? 'bg-green-100/70 text-green-800' : 'bg-green-100 text-green-800')
                                        : row.status === 'Pending'
                                            ? (darkMode ? 'bg-yellow-100/70 text-yellow-800' : 'bg-yellow-100 text-yellow-800')
                                            : row.status === 'Rejected'
                                                ? (darkMode ? 'bg-red-100/70 text-red-800' : 'bg-red-100 text-red-800')
                                                : ''
                                ]" class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full">
                                    {{ row.status }}
                                </span>
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm ">{{ row.discount ||
                                'N/A' }}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm ">{{ row.point ||
                                'N/A' }}</td>
                        </tr>
                    </tbody>
                </table>

                <!-- Mobile Table -->
                <table class="sm:hidden min-w-full divide-gray-200 table"
                    :class="darkMode ? 'bg-[#020617] text-white/60 border-1 border-gray-50/20' : 'bg-gray-50 text-gray-800 border-1 border-gray-200'">
                    <thead
                        :class="darkMode ? 'bg-[#020617] text-white/60 border-1 border-gray-50/20' : 'bg-gray-50 text-gray-800 border-1 border-gray-200'">
                        <tr>
                            <th v-for="(header, index) in mobileHeaders" :key="index"
                                class="px-6 py-3 text-left text-sm  font-semibold uppercase tracking-wider cursor-pointer hover:bg-gray-100"
                                @click="sortTable(header.key)">

                                <input type="checkbox"
                                    class="h-5 w-5 border-gray-100 font-normal align-middle relative -top-0.5 focus:ring-blue-500 cursor-pointer mr-1 rounded-md"
                                    v-if="index == 0">
                                {{ header.label }}
                            </th>
                        </tr>
                    </thead>

                    <tbody class=" divide-gray-200"
                        :class="darkMode ? 'bg-[#020617] text-white/60 border-1 border-gray-50/20' : 'bg-gray-50 text-gray-800 border-1 border-gray-200'">
                        <tr v-for="(row, index) in displayedItems" :key="index" class="transition-colors duration-150"
                            :class="darkMode ? 'hover:bg-gray-50/20' : 'hover:bg-gray-100 '">
                            <td class="px-6 py-4 whitespace-nowrap text-sm ">
                                <input type="checkbox"
                                    class="h-4 w-4 border-gray-100 font-normal align-middle relative -top-0.5 rounded-md focus:ring-blue-500 cursor-pointer mr-1">
                                <span class="font-semibold">{{ row.name }}</span><br>
                                <span class="pl-4.5">{{ row.date }} // {{ row.time }}</span>
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm ">{{ row.point }}
                            </td>
                        </tr>
                    </tbody>
                </table>

                <!-- desktop Pagination Buttons -->
                <div class="flex justify-between items-center mt-4 text-gray-600 overflow-hidden">
                    <p>{{ currentPage }} of {{ itemsPerPage }} row(s) selected.</p>
                    <div class="flex items-center gap-6 text-sm">

                        <div class="space-x-2 hidden sm:block">
                            <span>Rows per page</span>
                            <select class="border rounded border-gray-600  w-12 h-7 outline-none px-1"
                                :class="darkMode ? 'text-gray-50/20 bg-gray-100/10 border border-gray-50/20 backdrop-blur-sm' : 'text-white bg-gray-200'"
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
                                class="border rounded border-gray-600  w-7 h-7 flex items-center justify-center text-white"
                                :class="darkMode ? 'bg-gray-100/10' : 'bg-gray-200'">
                                <svg viewBox="0 0 24 24" stroke="currentColor" stroke-width="2" fill="none"
                                    stroke-linecap="round" stroke-linejoin="round" :class="prevBtnColor">
                                    <polyline points="11 17 6 12 11 7"></polyline>
                                    <polyline points="18 17 13 12 18 7"></polyline>
                                </svg>
                            </button>

                            <!-- First -->
                            <button @click="changePage(1)"
                                class="border rounded border-gray-400  w-7 h-7 flex items-center justify-center text-white"
                                :class="darkMode ? 'bg-gray-100/10' : 'bg-gray-200'">
                                <svg viewBox="0 0 24 24" stroke="currentColor" stroke-width="2" fill="none"
                                    stroke-linecap="round" stroke-linejoin="round" :class="firstBtnColor">
                                    <polyline points="15 18 9 12 15 6"></polyline>
                                </svg>
                            </button>

                            <!-- Last -->
                            <button @click="changePage(totalPages)"
                                class="border rounded border-gray-600  w-7 h-7 flex items-center justify-center text-white"
                                :class="darkMode ? 'bg-gray-100/10' : 'bg-gray-200'">
                                <svg viewBox="0 0 24 24" stroke="currentColor" stroke-width="2" fill="none"
                                    stroke-linecap="round" stroke-linejoin="round" :class="lastBtnColor">
                                    <polyline points="9 18 15 12 9 6"></polyline>
                                </svg>
                            </button>

                            <!-- Next -->
                            <button @click="changePage(currentPage + 1)" :disabled="currentPage === totalPages"
                                class="border rounded border-gray-600 w-7 h-7 flex items-center justify-center text-white"
                                :class="darkMode ? 'bg-gray-100/10' : 'bg-gray-200'">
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
</template>

<script setup>
import { ref, computed, defineProps, watchEffect } from "vue";
const props = defineProps({
    darkMode: Boolean,
});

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


</script>