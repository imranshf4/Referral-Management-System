import './bootstrap';
import { createApp } from 'vue';
import App from './user/App.vue';
// import Example from './admin/components/Example.vue';
import router from './user/router';
import { createPinia } from 'pinia';

const app = createApp(App);
const pinia = createPinia();
app.use(router);
app.use(pinia);
app.mount('#app');
