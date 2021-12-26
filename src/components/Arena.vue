<template lang="pug">
.container
  .LeftTopPanel
    .white-text.black.hneg1 {{ arena.name }}
    .h0.black-text.white
      | Deaths: {{ arena.stats.playerDeaths }},
      | Wins: {{ arena.stats.playerTeamWins }}
  .MiddleTopPanel
    h3.hindex.white-text(v-bind:class="arena.color") {{ arena.name }}
  .RightTopPanel
    .white-text.black.hneg1 {{ arena.name }}
    .h0.black-text.white
      | Deaths: {{ arena.stats.playerDeaths }},
      | Wins: {{ arena.stats.playerTeamWins }}
  .Players.playerpanel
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
        mx-progress-bar(:md-value="player.hp_percent")
        span(style="text-align: right") {{ num_f(player.hp) }}/{{ num_f(player.max_hp) }} HP
        mx-progress-bar(:value="player.xp_percent")
        span(style="text-align: right") {{ player.xp }}/{{ player.xpToLevel }} XP
  .ArenaGraph
    combat-graph(v-for="player in arena.players" v-bind:data="slashergame.playerqueue" v-bind:all-data="slashergame.players")
  .Enemies.playerpanel
    ul
      li(v-for="enemy in arena.enemies")
        .hindex.red-text(style="font-size: 2em") {{ enemy.name }}
        .hneg1
          | level {{ enemy.level }}
          span(style="text-align: right")
          | {{enemy.hp}}/{{enemy.max_hp}}
        img(v-if="enemy.image"
            :src="`data:image/png;base64,${images(enemy.image)}`"
        )
        mx-progress-bar(:value="enemy.hp_percent")
  .CombatLog
    .ul
      .li(v-for="log in arena.combatlog" :class='log.color') {{ log.message }}
</template>

<script lang="coffee">
import { mapState, mapActions, mapGetters } from 'vuex'

import MxFileTile from '@/mx/FileTile.vue'
import MxTwoPanels from '@/mx/TwoPanels.vue'
import MxThreePanels from '@/mx/ThreePanels.vue'
import MxStringInput from '@/mx/StringInput.vue'
import MxCard from '@/mx/Card.vue'
import MxProgressBar from '@/mx/ProgressBar.vue'

import CombatGraph from '@/components/CombatGraph.vue'

export default
  name: 'Arena'
  components: {
    "mx-file-tile": MxFileTile
    "mx-two-panels": MxTwoPanels
    "mx-three-panels": MxThreePanels
    "mx-string-input": MxStringInput
    "mx-card": MxCard
    "mx-progress-bar": MxProgressBar
    "combat-graph": CombatGraph
  }
  computed: {
    ...mapGetters({'images'})
  }
  methods:
    num_f: (f) ->
      Math.trunc f
    image_name_for_monster: (monster) ->
      if monster._attachments
        for name, value of monster._attachments
          return name
  props:
    arena: Object
    slashergame: Object
</script>
<style scoped>
.container {  display: grid;
  width: 33%;
  grid-template-columns: 1fr 1fr 1fr;
  grid-template-rows: 0.2fr 1.5fr 1.3fr;
  gap: 0px 0px;
  grid-auto-flow: row;
  grid-template-areas:
    "LeftTopPanel MiddleTopPanel RightTopPanel"
    "Players ArenaGraph Enemies"
    "CombatLog CombatLog CombatLog";
}
ul {
  list-style-type: none;
  color: white;
}

.LeftTopPanel { grid-area: LeftTopPanel; }

.CombatLog { grid-area: CombatLog; }

.Players { grid-area: Players; }

.Enemies { grid-area: Enemies; }

.ArenaGraph { grid-area: ArenaGraph; }

.MiddleTopPanel { grid-area: MiddleTopPanel; }

.RightTopPanel { grid-area: RightTopPanel; }

.one-third-width {
  width: 33%;
}
.one-half-width {
  width: 50%;
}
.one-quarter-width {
  width: 25%;
}
.white-text {
  color: white;
}
.red-text {
  color: red;
}
.yellow-text {
  color: yellow;
}
</style>
