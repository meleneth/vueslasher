_ = require 'lodash'
import store from '@/store'

get_monster_for_level = (level) ->
  possible_monsters = store.getters.possible_monsters_for_level(level)
  _.cloneDeep _.sample possible_monsters

export { get_monster_for_level }
