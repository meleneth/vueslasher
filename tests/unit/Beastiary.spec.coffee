import { expect } from 'chai'

import {add_monster_info, monsters, get_monster_for_level, reset_monsters} from '@/lib/beastiary'

describe 'beastiary.vue', () =>
  it "Supports adding monster info", () =>
    reset_monsters()
    monster_info = {}
    add_monster_info(monster_info)

    expect(monsters[0]).to.equal(monster_info)

  it "Supports getting a monster for the appropriate level", () =>
    reset_monsters()
    monster_info = {max_level: 10, min_level: 1}
    add_monster_info(monster_info)
    expect(get_monster_for_level(5)).to.equal
      max_level: 10
      min_level: 1
      level:     5
    expect(get_monster_for_level(1)).to.equal
      max_level: 10
      min_level: 1
      level:     1
    expect(get_monster_for_level(10)).to.equal
      max_level: 10
      min_level: 1
      level:     10
    expect(get_monster_for_level(11)).to.equal(undefined)

