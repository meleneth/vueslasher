class Enemy
  constructor: (@name, overrides) ->
    overrides = overrides or {}
    @level = 1
    @max_hp = 20
    @hp = 20
    @armor = 1
    @atk = 1
    @xp_value = 0
    @loot_tables = ['basic']
    @attacks = [{name: 'bite', type: 'physical', dmg: 2}]

    if overrides._attachments
      for name, value of overrides._attachments
        @image = name
    if @name == false
      @name = overrides.name
    delete overrides.name

    stats = ['hp', 'mp', 'atk', 'def', 'mag_atk', 'mag_def', 'spd', 'wis', 'dex']
    elements = ['fire', 'ice', 'poison', 'lit', 'phys', 'sick', 'tech']

    for key, value of overrides
      if @hasOwnProperty key
        this[key] = value
    @hp = @max_hp
    @hp_percent = Math.trunc ((@hp / @max_hp) * 100)

module.exports = Enemy
