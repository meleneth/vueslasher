import Vue from 'vue'
import './plugins/axios'
import App from './App.vue'
import router from './router'
import store from './store'
import VueMaterial from 'vue-material'
import 'vue-material/dist/vue-material.min.css'
import VueTimers from 'vue-timers'
import Vue2Filters from 'vue2-filters'

Vue.use(VueTimers)
Vue.use(VueMaterial)
Vue.use(require('vue-moment'))

Vue.config.productionTip = false

new Vue({
  router,
  store,
  mixins: [Vue2Filters.mixin],
  render: h => h(App)
}).$mount('#app')
