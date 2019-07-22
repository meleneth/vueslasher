class Enemy
  constructor: (@name, defaults) ->
    defaults = defaults or {}
    @level = 1
    @max_hp = 20
    @hp = 20
    @armor = 1
    @atk = 1
    @xpValue = 0

    for key, value of defaults
      if @hasOwnProperty key
        this[key] = value
      
    @xpValue = 20 * @level unless @xpValue
    @max_hp = @max_hp * @level
    @hp = @max_hp
    @atk = @atk * @level * 2
    @hp_percent = Math.trunc ((@hp / @max_hp) * 100)

module.exports = Enemy
