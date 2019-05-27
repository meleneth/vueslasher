<template>
  <div class="hello">
    <h1>{{ msg }}</h1>
    <p>
      For a guide and recipes on how to configure / customize this project,<br>
      check out the
      <a href="https://cli.vuejs.org" target="_blank" rel="noopener">vue-cli documentation</a>.
    </p>
    <h3>Installed CLI Plugins</h3>
    <ul>
      <li><a href="https://github.com/vuejs/vue-cli/tree/dev/packages/%40vue/cli-plugin-babel" target="_blank" rel="noopener">babel</a></li>
      <li><a href="https://github.com/vuejs/vue-cli/tree/dev/packages/%40vue/cli-plugin-unit-mocha" target="_blank" rel="noopener">unit-mocha</a></li>
    </ul>
    <h3>Essential Links</h3>
    <ul>
      <li><a href="https://vuejs.org" target="_blank" rel="noopener">Core Docs</a></li>
      <li><a href="https://forum.vuejs.org" target="_blank" rel="noopener">Forum</a></li>
      <li><a href="https://chat.vuejs.org" target="_blank" rel="noopener">Community Chat</a></li>
      <li><a href="https://twitter.com/vuejs" target="_blank" rel="noopener">Twitter</a></li>
      <li><a href="https://news.vuejs.org" target="_blank" rel="noopener">News</a></li>
    </ul>
    <h3>Ecosystem</h3>
    <ul>
      <li><a href="https://router.vuejs.org" target="_blank" rel="noopener">vue-router</a></li>
      <li><a href="https://vuex.vuejs.org" target="_blank" rel="noopener">vuex</a></li>
      <li><a href="https://github.com/vuejs/vue-devtools#vue-devtools" target="_blank" rel="noopener">vue-devtools</a></li>
      <li><a href="https://vue-loader.vuejs.org" target="_blank" rel="noopener">vue-loader</a></li>
      <li><a href="https://github.com/vuejs/awesome-vue" target="_blank" rel="noopener">awesome-vue</a></li>
    </ul>
  </div>
</template>

<script lang="coffee">
import SlasherGame from '@/lib/slasher_game.coffee'
import moment from 'moment'
export default 
  name: 'HelloWorld',
  data: ->
    game: false
    stats: []
  props: {
    msg: String
  }
  timers: {
    gametick: {time: 50, autostart: true, repeat: true}
  }
  methods: {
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
  }
  mounted: ->
    console.log "Mounted!"
    @create_game 1.0

</script>

<!-- Add "scoped" attribute to limit CSS to this component only -->
<style scoped lang="stylus">
h3
  margin 40px 0 0

ul
  list-style-type none
  padding 0

li
  display inline-block
  margin 0 10px

a
  color #42b983
</style>
