<template lang="pug">
table
  tr
    th name
    th min_level
    th max_level
    th xp_value
    th atk
    th mp
    th mana_regen
    th life_regen
    th armor
    th max_mp
    th max_hp
    th loot_tables
    th attacks
    th
  tr(v-for="monster in monsters")
    td {{ monster.name }}
    td {{ monster.min_level }}
    td {{ monster.max_level }}
    td {{ monster.xp_value }}
    td {{ monster.atk }}
    td {{ monster.mp }}
    td {{ monster.mana_regen }}
    td {{ monster.life_regen }}
    td {{ monster.armor }}
    td {{ monster.max_mp }}
    td {{ monster.max_hp }}
    td {{ monster.loot_tables }}
    td {{ monster.attacks }}
    td
      img(v-if="image_name_for_monster(monster)"
          :src="`data:image/png;base64,${images(image_name_for_monster(monster))}`"
      )
</template>

<script lang="coffee">
import { mapState, mapActions, mapGetters } from 'vuex'

export default
  name: 'beastiary'
  methods:
    image_name_for_monster: (monster) ->
      if monster._attachments
        for name, value of monster._attachments
          return name
      return false
  computed: {
    ...mapGetters({'monsters', 'images'})
  }
</script>
