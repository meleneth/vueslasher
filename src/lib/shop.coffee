Equipment = require './equipment.coffee'

class Shop
  constructor: () ->
    @currency = {snekskins: 0, copper: 10000000000}

  visit: (arena, player) ->
    # sell snekscales
    sold = player.inventory.currency.snekscale
    player.inventory.currency.snekscale = 0
    profit = sold * 5
    player.inventory.currency.copper = player.inventory.currency.copper + profit
    arena.log "#{player.name} sold #{sold} sneksins for #{profit}"
    @currency.snekskins = @currency.snekskins + sold
    if @currency.snekskins > 100
      @currency.snekskins = @currency.snekskins - 100
      console.log "one free god level breastplate per 100 sneks killed!  free to a lucky customer"
      player.equipment.chest = new Equipment "snekscale plate",
        armor: 2000000
      player.recalculate_stats()

module.exports = Shop
