import { createRouter, createWebHistory } from 'vue-router';
import About from '../components/About.vue';
import Login from '../auth/Login.vue';
import Dashboard from '../Dashboard.vue';

const routes = [
  // { path: '/about', component: About },
  { path: '/', component: Login },
  { path: '/user/dashboard', component: Dashboard },
]

const router = createRouter({
  history: createWebHistory(),
  routes,
})

export default router