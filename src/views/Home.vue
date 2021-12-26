<template lang="pug">
.palette
  Arena(v-for="arena in game.arenas" :arena="arena" :slashergame="game")
</template>

<script lang="coffee">
import Arena from '@/components/Arena.vue'

export default
  name: 'Home'
  components: { Arena }
  data: ->
    stats: []
  props:
    game: Object
</script>

<!-- Add "scoped" attribute to limit CSS to this component only -->
<style>
@import url(https://fonts.googleapis.com/css?family=VT323);
@import url(https://fonts.googleapis.com/css?family=Share+Tech+Mono);
@import url(https://fonts.googleapis.com/css?family=Roboto+Mono);
</style>
<style scoped lang="stylus">
.palette
  display flex
  flex-wrap wrap
.crate
  width 900px
</style>
