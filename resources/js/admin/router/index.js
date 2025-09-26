import { createRouter, createWebHistory } from 'vue-router';
import Login from '../auth/Login.vue';
import Dashboard from '../Dashboard.vue';

const routes = [
  { path: '/dashboard', component: Dashboard },
  { path: '/login', component: Login },
]

const router = createRouter({
  history: createWebHistory('/admin'),
  routes,
})

export default router