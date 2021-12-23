<template lang="pug">
svg(class="line-chart" :viewBox="viewBox")
  g(transform="translate(0, 10)")
    path(:d="line")
</template>

<script lang="coffee">
d3 = require 'd3'

export default {
  name: 'SimpleGraph',
  props: {
    data: Object
    allData: Object
  }
  data:
    padding: 60
    width: 200
    height: 100
  computed:
    viewBox: ->
      "0 0 #{ @width } #{ @height }"
      ""
  methods:
    line: ->
      []
    setup_chart: ->
      chart_div = @$el.getElementsByClassName("chart")[0]
      chart_div.style.height = "165px"
      chart_div.style.width= "265px"
      @svg = d3.select div
        .append "svg"
        .attr("width", full_width)
        .attr("height", full_height)
          .append("g")
            .attr("transform", "translate(" + margin.left + "," + margin.top + ")")
    update_chart: ->
      chart_div = @$el.getElementsByClassName("chart")[0]
      if @data && @allData
        margin = {top: 0, right: 0, bottom: 0, left: 0}
        height = 165
        width = 265
        full_width = width + margin.left + margin.right
        # we get numbers higher then should be max for tooltip generation, so give 20 padding
        full_height = height + margin.top + margin.bottom
        chart_height = 165


        bars = d3.select chart_div
          .selectAll 'div'
          .data @renderdata
        bars.enter()
          .append "div"
          .style "width", (d) -> "#{d}px"
          .style "background-color", "green"
          .merge(bars)
          .text (d) -> d
        bars.exit().remove()
}
</script>

<!-- Add "scoped" attribute to limit CSS to this component only -->
<style scoped lang="stylus">
h3
  margin 40px 0 0

ul
  list-style-type none
  padding 0

li
  display inline-block
  margin 0 10px

a
  color #42b983
</style>
