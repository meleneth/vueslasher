moment = require 'moment'

import Arena from '@/lib/arena'
Arena_fsm = require '@/lib/arena_fsm'
Player = require '@/lib/player'
Enemy = require '@/lib/enemy'
Shop = require '@/lib/shop'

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

export default SlasherGame
