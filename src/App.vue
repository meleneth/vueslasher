<template>
  <div id="app">
    <div id="nav">
      <router-link to="/">Home</router-link> |
      <router-link to="/beastiary">Beastiary</router-link> |
      <router-link to="/about">About</router-link>
    </div>
    <router-view/>
  </div>
</template>
<style lang="stylus">
#app
  font-family 'Avenir', Helvetica, Arial, sans-serif
  -webkit-font-smoothing antialiased
  -moz-osx-font-smoothing grayscale
  color #2c3e50

#nav
  padding 30px
a
  font-weight bold
  color #2c3e50
&.router-link-exact-active
  color #42b983
.arena
  width 900px
.container
  border 15px solid black
  padding 5px
  vertical-align middle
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
.red
  background-color #F44336 !important
.purple
  background-color #9c27b0 !important
.blue
  background-color #2196F3 !important
.green
  background-color #4CAF50 !important
.playerpanel
  background-color #757575 !important
  text-align left
  display inline
.playerpanel ul
  list-style-type none
  color white
ul
  padding-inline-start 0px

</style>
