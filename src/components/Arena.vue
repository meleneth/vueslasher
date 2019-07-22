<template lang="pug">
  .arena(v-if="arena")
    .arena-layout
      .md-layout
        .md-layout-item.md-size-25
          .white-text.black.hneg1 {{ arena.name }}
          .h0.black-text.white
            | Deaths: {{ arena.stats.playerDeaths }},
            | Wins: {{ arena.stats.playerTeamWins }}
        .md-layout-item.md-size-50
          h3.hindex.white-text(v-bind:class="arena.color") {{ arena.name }}
        .md-layout-item.md-size-25
          .white-text.black.hneg1 {{ arena.name }}
          .h0.black-text.white
            | Deaths: {{ arena.stats.playerDeaths }},
            | Wins: {{ arena.stats.playerTeamWins }}
      .md-layout
        .md-layout-item.md-size-33.playerpanel
          ul
            li.white-text(v-for="player in arena.players")
              .h12.white-text(style="font-size: 2em", ui-sref="player({id: player.name})") {{ player.name }}
              | {{ player.equipment.chest.name }}
              br
              .h2 level {{ player.level }}
              br
              | {{ player.inventory.currency.copper }} copper
              br
              | {{ player.inventory.currency.snekscale }} snekscale
              .pink.green
              md-progress-bar.md-accent(md-mode="determinate" :md-value="player.hp_percent")
              span(style="text-align: right") {{ player.hp | number }}/{{ player.max_hp | number }} HP
              md-progress-bar(md-mode="determinate" :md-value="player.xp_percent")
              span(style="text-align: right") {{ player.xp }}/{{ player.xpToLevel }} XP

        .md-layout-item.md-size-33
          combat-graph(v-for="player in arena.players" v-bind:data="slashergame.playerqueue" v-bind:all-data="slashergame.players")
        .md-layout-item.md-size-33.playerpanel
          ul
            li(v-for="enemy in arena.enemies")
              .hindex.red-text(style="font-size: 2em") {{ enemy.name }}
              .hneg1 level {{ enemy.level }} {{enemy.hp}}/{{enemy.max_hp}}
              md-progress-bar(md-mode="determinate" :md-value="enemy.hp_percent")

</template>

<script lang="coffee">
import CombatGraph from '@/components/CombatGraph.vue'

export default 
  name: 'Arena',
  props:
    arena: Object
    slashergame: Object
  filters:
    number: (f) ->
      Math.trunc f
</script>

<!-- Add "scoped" attribute to limit CSS to this component only -->
<style scoped lang="stylus">
.arena
  width 900px
.arena-layout
  border 15px solid black
  padding 5px
  veritcal-align middle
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
.playerpanel ul
  list-style-type none
  color white
ul
  padding-inline-start 0px
</style>
