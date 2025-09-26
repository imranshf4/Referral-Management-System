import './bootstrap';
import { createApp } from 'vue';
import App from './user/App.vue';
// import Example from './admin/components/Example.vue';
import router from './user/router';

const app = createApp(App);
// app.component('example-component', Example);
app.use(router);
app.mount('#app');
