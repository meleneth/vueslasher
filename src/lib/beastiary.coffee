_ = require 'lodash'

monsters = []

add_monster_info = (monster_info) ->
  monsters.push monster_info

get_monster_for_level = (level) ->
  monster =  _.sample  _.filter monsters, (m) ->
    level >= m.min_level and m.max_level >= level
  monster = JSON.parse JSON.stringify monster
  monster.level = level
  return monster

reset_monsters = () ->
  monsters.length = 0

module.exports = {add_monster_info, get_monster_for_level, monsters, reset_monsters}
