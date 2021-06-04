import Vue from 'vue'
import Vuex from 'vuex'

import actions from './actions'
import getters from './getters'

import { add_monster_info } from '@/lib/beastiary'

_ = require 'lodash'

Vue.use(Vuex)


export default new Vuex.Store
  strict: true
  state:
    entries: []
    loading: false
    saving: false
    db_loaded: false
  mutations:
    ADD_ENTRY: (state, entry) ->
      state.entries.push entry
    SET_ENTRIES: (state, entries) ->
      Vue.set state, 'entries', entries
      for entry in entries
        if entry.$ref == "http://slasher.sec7or.com/monster#"
          add_monster_info entry
    SET_ENTRY: (state, entry) ->
      for value, index in state.entries
        if value._id == entry._id
          Vue.set state.entries, index, entry
          return
    SET_LOADING: (state, loading) ->
      Vue.set state, 'loading', loading
    SET_DBLOADED: (state, db_loaded) ->
      Vue.set state, 'db_loaded', db_loaded
    SET_SAVING: (state, saving) ->
      Vue.set state, 'saving', saving
  actions: actions
  getters: getters

