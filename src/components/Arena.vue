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
        .md-layout-item.md-size-33
          ul
            li.white-text(v-for="player in arena.players")
              .h12.white-text(style="font-size: 2em", ui-sref="player({id: player.name})") {{ player.name }}
              | {{ player.equipment.chest.name }}
              .h2 level {{ player.level }}
              | {{player.hp | number: 0}}/{{player.max_hp | number: 0}}
              | {{player.xp}}/{{player.xpToLevel}}
              | {{ player.inventory.currency.copper }} copper
              | {{ player.inventory.currency.snekscale }} snekscale
              .progress
                .determinate.pink(v-bind:style="{'width': player.hp_percent}")
              .progress
                .determinate.green(v-bind:style="{'width': player.xp_percent}")
        .md-layout-item.md-size-33
        .md-layout-item.md-size-33

</template>

<script lang="coffee">
export default 
  name: 'Arena',
  props: {
    arena: Object
  }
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
</style>
