<template lang="pug">
table
  tr
    th name
    th min_level
    th max_level
    th
    th object
  tr(v-for="monster in monsters")
    td {{ monster.name }}
    td {{ monster.min_level }}
    td {{ monster.max_level }}
    td
      img(v-if="image_name_for_monster(monster)"
          :src="`data:image/png;base64,${images(image_name_for_monster(monster))}`"
      )
    td {{ monster }}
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
