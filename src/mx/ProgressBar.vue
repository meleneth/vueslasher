<template lang="pug">
.remaining
  .complete(:style="{'width': decorated_percent}")
</template>
<script lang="coffee">
export default
  name: 'MxProgressBar'
  computed:
    percent: ->
      @value
    decorated_percent: ->
      "#{@percent}%"
  props:
    value: Number
</script>
<style scoped lang="stylus">
div
  height 4px
.complete
  background-color green
  height: 4px
.remaining
  background-color red
</style>
