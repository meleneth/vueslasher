import { createStore } from 'vuex'

import actions from './actions'
import getters from './getters'

_ = require 'lodash'

export default createStore
  entries: []
  loading: false
  saving: false
  db_loaded: false
  mutations:
    ADD_ENTRY: (state, entry) ->
      state.entries.push entry
    SET_ENTRIES: (state, entries) ->
      state.entries = entries
    SET_ENTRY: (state, entry) ->
      for value, index in state.entries
        if value._id == entry._id
          state.entries[index] = entry
          return
    SET_LOADING: (state, loading) ->
      state.loading  = loading
    SET_DBLOADED: (state, db_loaded) ->
      state.db_loaded = db_loaded
    SET_SAVING: (state, saving) ->
      state.saving = saving
  actions: actions
  getters: getters
