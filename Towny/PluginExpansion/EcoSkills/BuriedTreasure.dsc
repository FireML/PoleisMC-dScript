Treasure_Command:
    type: command
    name: treasure
    description: Gives Treasure to Linked Player
    usage: /treasure [player]
    permission: poleis.console.treasure
    script:
    - define __player <server.match_offline_player[<context.args.first>].if_null[null]>
    - stop if:<[player].equals[null]>
    - ~fileread path:configs/BuriedTreasure.yml save:treasure
    - define yaml <entry[treasure].data.utf8_decode.parse_yaml>
    - define key <[yaml].keys.random>
    - define item <[yaml].get[<[key]>].random>
    - give to:<player.inventory> <[item]>