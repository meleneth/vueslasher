<template lang="pug">
  .home
    hr
    pre {{ entries }}
    hr
</template>

<script lang="coffee">
import { mapState, mapActions } from 'vuex'

export default
  name: 'beastiary'
  computed: mapState ['entries']
</script>
