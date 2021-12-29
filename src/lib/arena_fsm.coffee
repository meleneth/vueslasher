machina = require 'machina'
_ = require 'lodash'

Arena_fsm = new machina.BehavioralFsm
  namespace: "Arena"
  initialState: "main"
  states:
    main:
      _onEnter: (client) ->
        client.playercombatqueue = []
        client.enemycombatqueue = []
        @transition client, 'needPlayers'
    needPlayers:
      tick: (client) ->
        client.add_players @playerQueue
        if client.players.length
          @transition client, 'needEnemies'
    needEnemies:
      tick: (client) ->
        client.add_enemies()
        @transition client, 'combatplayerattack'
    combatplayerattack:
      tick: (client) ->
        if client.playercombatqueue.length == 0
          for player in client.players
            client.playercombatqueue.push player
        player = client.playercombatqueue.pop()
        enemy = _.sample client.enemies
        if enemy and player
          dmg = player.atk - enemy.armor
          if dmg < 0
            dmg = 0
          client.log "#{ player.name } attacked #{enemy.name} for #{dmg} damage"
          enemy.hp = enemy.hp - dmg
          if enemy.hp < 1
            client.stats.enemyDeaths = client.stats.enemyDeaths + 1
            client.log "#{ player.name } has slain #{ enemy.name }!", "red-text"
            client.log "gained #{enemy.xp_value} XP", "yellow-text"
            _.pull client.enemies, enemy
            _.pull client.enemycombatqueue, enemy
            player.gain_xp enemy.xp_value
            if enemy.name == 'snek'
              player.inventory.currency.snekscale = player.inventory.currency.snekscale + 1
          else
            enemy.hp_percent = Math.trunc ((enemy.hp / enemy.max_hp) * 100)
        else
          client.log "You don't know why, but nothing happened", "blue-text"
        if client.players.length == 0
          @transition client, 'playersDead'
        else if client.enemies.length == 0
          @transition client, 'enemiesDead'
        else
          @transition client, 'combatenemyattack'
    combatenemyattack:
      tick: (client) ->
        if client.enemycombatqueue.length == 0
          for enemy in client.enemies
            client.enemycombatqueue.push enemy
        enemy = client.enemycombatqueue.pop()
        player = _.sample client.players
        if player
          dmg = enemy.atk - player.armor
          player.damage_equipment()
          if dmg < 0
            dmg = 0
          client.log "#{ enemy.name } attacked #{player.name} for #{dmg} damage"
          player.hp = player.hp - dmg
          if player.hp < 1
            client.stats.playerDeaths = client.stats.playerDeaths + 1
            client.log "#{ enemy.name } has slain #{ player.name }!", "red-text"
            _.pull client.players, player
            _.pull client.playercombatqueue, player
            player.hp = player.max_hp
          else
            player.hp_percent = Math.trunc ((player.hp / player.max_hp) * 100)
        else
          client.log "You don't know why, but nothing happened", "blue-text"
        if client.players.length == 0
          @transition client, 'playersDead'
        else if client.enemies.length == 0
          @transition client, 'enemiesDead'
        else
          @transition client, 'combatplayerattack'
    playersDead:
      tick: (client) ->
        client.stats.enemyTeamWins = client.stats.enemyTeamWins + 1
        @transition client, 'needPlayers'
    enemiesDead:
      _onEnter: (client) ->
        client.stats.playerTeamWins = client.stats.playerTeamWins + 1
        client.log "Congratulations to the heroes of #{client.name}"
      tick: (client) ->
        @transition client, 'needEnemies'
  init_Arena: (data, @playerQueue) ->
    if not data
      data = {}
    @handle data, 'tick'
  tick: (client) ->
    @handle client, 'tick'

module.exports = Arena_fsm
