import { createRouter, createWebHistory } from 'vue-router';
import Login from '../auth/Login.vue';
import Dashboard from '../Dashboard.vue';
import ReferralHistoryTable from '../components/ReferralHistoryTable.vue';

const routes = [
  { path: '/', component: Login },
  { path: '/user/dashboard', component: Dashboard },
  { path: '/dashboard/referrals', component: ReferralHistoryTable },
]

const router = createRouter({
  history: createWebHistory(),
  routes,
})

export default router