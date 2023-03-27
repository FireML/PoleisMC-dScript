Treasure_Command:
    type: command
    debug: false
    name: treasure
    description: Gives Treasure to Linked Player
    usage: /treasure [target]
    permission: poleis.console.treasure
    script:
    - define target <server.match_offline_player[<context.args.first>].if_null[null]>
    - stop if:<[target].equals[null]>
    - stop if:<[target].has_flag[NoTreasure]>
    - define yaml <server.flag[EcoSkills.treasure]>
    - define number <util.random.int[1].to[75]>
    - foreach <[yaml].keys> as:category:
        - define min <[yaml].get[<[category]>].get[chancemin]>
        - define max <[yaml].get[<[category]>].get[chancemax]>
        - define range <util.list_numbers[from=<[min]>;to=<[max]>]>
        - if <[number]> matches <[range]>:
            - define item <[yaml].get[<[category]>].get[items].random>
            - playsound <[target> sound:ENTITY_ARROW_HIT_PLAYER
            - give to:<[target].inventory> <[item]>
            - stop
        - else:
            - foreach next

ToggleTreasure_Command:
    type: command
    debug: false
    name: toggletreasure
    description: Toggles EcoSkills Treasure
    usage: /toggletreasure
    script:
    - if <player.has_flag[NoTreasure]>:
        - flag <player> NoTreasure:!
        - narrate "<&color[#ff00ae]><&l>EcoSkills <&8>» <&f>Enabled Treasure"
    - else:
        - flag <player> NoTreasure
        - narrate "<&color[#ff00ae]><&l>EcoSkills <&8>» <&f>Disabled Treasure"

Treasure_Handler:
    type: world
    debug: false
    events:
        after script reload:
        - wait 1s
        - ~fileread path:configs/BuriedTreasure.yml save:treasure
        - flag server EcoSkills.treasure:<entry[treasure].data.utf8_decode.parse_yaml>
        after server start:
        - wait 1s
        - ~fileread path:configs/BuriedTreasure.yml save:treasure
        - flag server EcoSkills.treasure:<entry[treasure].data.utf8_decode.parse_yaml>