import getters from '@/store/getters'

import { expect } from 'chai'

import state from './test_state'

describe 'getters/monsters', () =>
  it 'filters for monster entries', () =>
    expect(getters.monsters(state)[0]).to.deep.equal({'$ref': "http://slasher.sec7or.com/monster", name: "cat", min_level: 1, max_level: 4})

describe "getters/images", =>
  it "Filters to an existing filename", =>
    expect(getters.images(""))

describe 'getters/possible_monsters_for_level', () =>
  it 'returns a monster from template within the level range', () =>
    monsters = [
      {name: "cat", min_level: 1, max_level: 4}
      {name: "dog", min_level: 3, max_level: 7}
    ]
    monster = getters.possible_monsters_for_level(state, { monsters })(5)
    expect(monster[0]).to.deep.equal({name: "dog", min_level: 3, max_level: 7})
