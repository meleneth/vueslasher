import { createApp } from 'vue'
import App from './App.vue'
import router from './router'
import store from './store'
import VueTimers from 'vue-timers'
import Vue2Filters from 'vue2-filters'
import axios from 'axios'
import VueAxios from 'vue-axios'

createApp(App)
  .use(store)
  .use(router)
  .use(VueAxios, axios)
  .use(VueTimers)
  .mixin(Vue2Filters)
  .mount("#app")
