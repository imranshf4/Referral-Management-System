import './bootstrap';
import { createApp } from 'vue';
import App from './frontend/App.vue';
// import Example from './admin/components/Example.vue';
import router from './frontend/router';

const app = createApp(App);
// app.component('example-component', Example);
app.use(router);
app.mount('#app');
