import { createRouter, createWebHistory } from 'vue-router';
import Login from '../auth/Login.vue';
import Dashboard from '../Dashboard.vue';

const routes = [
  { path: '/', component: Login },
  { path: '/user/dashboard', component: Dashboard },
]

const router = createRouter({
  history: createWebHistory(),
  routes,
})

export default router