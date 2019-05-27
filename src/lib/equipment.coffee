class Equipment
  constructor: (@name, defaults) ->
    @level = 1
    @armor = 0
    @atk = 0
    @durability = 100
    @wear = .01
    for key, value of defaults
      if @hasOwnProperty key
        this[key] = value

module.exports = Equipment
