<template>
  <div id="app">
    <div id="nav">
      <router-link to="/">Home</router-link> |
      <router-link to="/beastiary">Beastiary</router-link> |
      <router-link to="/about">About</router-link>
    </div>
    <router-view :game="game" />
  </div>
</template>
<script lang="coffee">
import axios from 'axios'
import moment from 'moment'

import SlasherGame from '@/lib/slasher_game.coffee'

export default
  name: 'Home'
  timers:
    gametick: {time: 50, autostart: false, repeat: true}
  data: ->
    stats: []
    game: {}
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
<style lang="stylus">
#app
  font-family 'Avenir', Helvetica, Arial, sans-serif
  -webkit-font-smoothing antialiased
  -moz-osx-font-smoothing grayscale
  color #2c3e50

#nav
  padding 30px
a
  font-weight bold
  color #2c3e50
&.router-link-exact-active
  color #42b983
.arena
  width 900px
.container
  border 15px solid black
  padding 5px
  vertical-align middle
  background-color #3e2723
  height 800px
.white-text
  text-color white
.black-text
  text-color black
.white
  background-color white
.black
  background-color black
.hindex
  font-family 'VT323'
.hneg1
  font-family 'Share Tech Mono'
.h0
  font-family 'Roboto Mono'
.yellow
  background-color #ffeb3b !important
.orange
  background-color #ff9800 !important
.red
  background-color #F44336 !important
.purple
  background-color #9c27b0 !important
.blue
  background-color #2196F3 !important
.green
  background-color #4CAF50 !important
.playerpanel
  background-color #757575 !important
  text-align left
  display inline
.playerpanel ul
  list-style-type none
  color white
ul
  padding-inline-start 0px

</style>
