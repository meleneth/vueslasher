<template lang="pug">
MxCard
  b {{ filename }}
  pre {{ content}}
</template>
<script lang="coffee">
import MxCard from '@/mx/Card.vue'

export default
  name: 'MxFileTile'
  props:
    filename: String
    content: String
  components: {
    MxCard
  }
</script>
<style scoped lang="stylus">
div
  background-color #aaaaaa
pre
  background-color #999999
</style>
