class Enemy
  constructor: (@name, overrides) ->
    overrides = overrides or {}
    @level = 1
    @max_hp = 20
    @hp = 20
    @armor = 1
    @atk = 1
    @xpValue = 0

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
      
    @xpValue = 20 * @level unless @xpValue
    @max_hp = @max_hp * @level
    @hp = @max_hp
    @atk = @atk * @level * 2
    @hp_percent = Math.trunc ((@hp / @max_hp) * 100)

module.exports = Enemy
