<template lang="pug">
.container
  .LeftPanel
    slot(name="left")
  .RightPanel
    slot(name="right")
</template>
<script lang="coffee">
export default
  name: 'MxTwoPanels'
</script>
<style scoped>
.container {
  display: grid;
  grid-template-columns: 1fr 1fr;
  grid-template-rows: 1fr;
  gap: 0px 0px;
  grid-auto-flow: row;
  grid-template-areas:
    "LeftPanel RightPanel";
}

.LeftPanel { grid-area: LeftPanel; }

.RightPanel { grid-area: RightPanel; }
</style>
