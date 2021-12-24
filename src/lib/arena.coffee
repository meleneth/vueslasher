_ = require 'lodash'
moment = require 'moment'

Arena_fsm = require './arena_fsm.coffee'
Enemy = require './enemy.coffee'

import { get_monster_for_level } from '@/lib/beastiary'

class Arena
  constructor: (@name, @color, playerQueue, @shop, @slashergame) ->
    @players = []
    @enemies = []
    @combatlog = []
    @stats = {playerDeaths: 0, enemyDeaths: 0, playerTeamWins: 0, enemyTeamWins: 0}
    Arena_fsm.init_Arena this, playerQueue

  add_enemies: () ->
    if @name == "Arena1"
      if @enemies.length < 1
        @enemies[0] = new Enemy "Honey Badger",
          level: 200
          max_hp: 500
          hp: 275
          atk: 5000
          armor: 999999
    hero_levels = _.map @players, (x) -> x.level
    max_hero_level = _.max hero_levels
    new_num_monsters = _.random 3, 5
    while @enemies.length < new_num_monsters
      monster = get_monster_for_level(max_hero_level)
      enemy = new Enemy monster.name, monster
      enemy.hp = 5
      @enemies.push enemy

  pick_enemy_type:() ->
    for enemy in @beastiary
      console.log enemy.name

  add_players: (playerQueue) ->
    while @players.length < 3 and playerQueue.length > 0
      player = playerQueue.pop()
      @slashergame.last_queue_movement = moment()
      @shop.visit this, player
      @players.push player

  log: (message, color) ->
    color = color or "white-text"
    @combatlog.push {message: message, color: color}
    #console.log message
    @combatlog = _.takeRight @combatlog, 11

export default Arena
