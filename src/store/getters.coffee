_ = require 'lodash'

export default
  monsters: (state, getters) ->
    _.filter state.entries, (entity) ->
      entity.$ref == "http://slasher.sec7or.com/monster"
  possible_monsters_for_level: (state, getters) ->
    (level) ->
      _.filter getters.monsters, (m) ->
        level >= m.min_level and m.max_level >= level
