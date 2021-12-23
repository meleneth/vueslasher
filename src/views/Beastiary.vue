<template lang="pug">
table
  tr
    th name
    th min_level
    th max_level
  tr(v-for="monster in monsters")
    td {{ monster.name }}
    td {{ monster.min_level }}
    td {{ monster.max_level }}
</template>

<script lang="coffee">
import { mapState, mapActions, mapGetters } from 'vuex'

export default
  name: 'beastiary'
  computed: {
    ...mapGetters({'monsters'})
  }
</script>
