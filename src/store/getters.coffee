_ = require 'lodash'

export default
  monsters: (state, getters) ->
    _.filter state.entries, (entity) ->
      entity.$ref == "http://slasher.sec7or.com/monster"
  images: (state, getters) ->
    return (filename) ->
      for entry in state.entries
        if entry._attachments
          for name, value of entry._attachments
            if filename == name
              return value.data
      console.log "Could not find entry for #{filename}"
  possible_monsters_for_level: (state, getters) ->
    (level) ->
      _.filter getters.monsters, (m) ->
        level >= m.min_level and m.max_level >= level
