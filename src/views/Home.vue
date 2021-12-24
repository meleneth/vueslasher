<template lang="pug">
.palette
  Arena(v-for="arena in game.arenas" :arena="arena" :slashergame="game")
</template>

<script lang="coffee">
import axios from 'axios'
import moment from 'moment'

import Arena from '@/components/Arena.vue'
import SlasherGame from '@/lib/slasher_game.coffee'

export default
  name: 'HelloWorld'
  components: { Arena }
  data: ->
    game: {}
    stats: []
  props:
    msg: String
  timers:
    gametick: {time: 50, autostart: false, repeat: true}
  methods:
      gametick: ->
        @game.tick()
        dead_player_count = _.sumBy @game.arenas, (a) -> a.stats.playerDeaths
        if dead_player_count > 51
          console.log "#{dead_player_count} GLORIOUS KILLS! GADZOOKS!"
          @game.stats.legacy = @game.stats.legacy + 1.1
          console.log "Legacy level up!  now #{@game.stats.legacy}"
          @stats.push
            playerDeaths: dead_player_count
            duration: moment.duration @game.stats.started_at.diff moment()
          @create_game @game.stats.legacy
      create_game: (legacy) ->
        @game = new SlasherGame "A Laff Riot, in three acts", legacy
        for i in [1..52]
          @game.add_player "Player #{i}"
        @game.add_arena "Arena1", "yellow"
        @game.add_arena "Arena2", "orange"
        @game.add_arena "Arena3", "red"
        @game.add_arena "Arena4", "purple"
        @game.add_arena "Arena5", "blue"
        @game.add_arena "Arena6", "green"
  mounted: ->
    @$store.dispatch 'load_db_file'
      .then =>
        console.log "Officially starting the game"
        @create_game 1.0
        console.log "Mounted!"
        @$timer.start('gametick')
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
