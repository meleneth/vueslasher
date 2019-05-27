moment = require 'moment'

Arena = require './arena.coffee'
Arena_fsm = require './arena_fsm.coffee'
Player = require './player.coffee'
Enemy = require './enemy.coffee'
Shop = require './shop.coffee'

class SlasherGame
  constructor: (@name, legacy) ->
    @arenas = []
    @players = []
    @playerQueue = []
    @shop = new Shop()
    @stats = {started_at: moment(), legacy: legacy}
    @last_queue_movement = moment()

  add_arena: (name, color) ->
    @arenas.push new Arena name, color, @playerQueue, @shop, this

  add_player: (name) ->
    player = new Player name, @stats.legacy
    @players.push player
    @playerQueue.unshift player
  
  tick: ->
    for arena in @arenas
      Arena_fsm.tick arena

module.exports = SlasherGame
