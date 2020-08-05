<template lang="pug">
  .home
    hr
    pre {{ entries }}
    hr
    hello-world(msg="Welcome to Your Vue.js App")
</template>

<script lang="coffee">
import { mapState, mapActions } from 'vuex'

import HelloWorld from '@/components/HelloWorld.vue'

export default
  name: 'home'
  mounted: ->
    @$store.dispatch 'load_db'
  components:
    "hello-world": HelloWorld
  computed: mapState ['entries']
</script>
