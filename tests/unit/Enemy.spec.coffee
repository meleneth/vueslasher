import { expect } from 'chai'

import Enemy from '@/lib/enemy'

describe 'enemy.coffee', () =>
  it "Can accept false as a name to read it from defaults", =>
    enemy = new Enemy false,
      name: 'humbug'
    expect(enemy.name).to.equal("humbug")

  it "uses first argument as name normally", =>
    enemy = new Enemy "showercap",
      name: 'humbug'
    expect(enemy.name).to.equal("showercap")

