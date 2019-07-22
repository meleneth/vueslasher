Equipment = require './equipment.coffee'

class Player
  constructor: (@name, @legacy) ->
    @level = 1
    @max_hp = 100 * @legacy
    @hp = 75 * @legacy
    @equipment =
      chest:
        new Equipment "Leather Jerkin",
          level: 2
          armor: 3
      sword:
        new Equipment "Iron Sticker",
          level: 2
          atk: 5
    @inventory =
      currency:
        snekscale: 0
        copper: 0
    @xpToLevel = 100
    @atk = 5 * @legacy
    @hp_percent = Math.trunc ((@hp / @max_hp) * 100)
    @xp = 0
    @xp_percent = Math.trunc ((@xp / @xpToLevel) * 100)
    @armor = 0
    @recalculate_stats()

  damage_equipment: () ->
    for label, piece of @equipment
      piece.durability = piece.durability - piece.wear
      if piece.durability < 0
        piece.armor = 0
        @recalculate_stats()

  gain_xp: (xpValue) ->
    @xp = @xp + xpValue
    if @xp >= @xpToLevel
      @xpToLevel = @xpToLevel * 2
      @xp = 0
      @level = @level + 1
      console.log "#{ @name } gained level #{@level}"
    @xp_percent = Math.trunc ((@xp / @xpToLevel) * 100)

  recalculate_stats: () ->
    armor = 0
    atk = 5 * @legacy
    for slot, piece of @equipment
      armor = armor + (piece.armor * @legacy)
      atk = atk + (piece.atk * @legacy)
    @atk = atk
    @armor = armor

module.exports = Player
