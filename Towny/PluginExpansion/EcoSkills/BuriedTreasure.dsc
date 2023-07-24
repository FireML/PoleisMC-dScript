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
    - playsound <[target]> sound:ENTITY_ARROW_HIT_PLAYER
    - if <[target].inventory.can_fit[treasurechest_item]>:
        - give TreasureChest_Item to:<[target].inventory>
    - else:
        - drop TreasureChest_Item <player.location>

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
        on player right clicks block with:TreasureChest_Item using:hand:
        - determine passively cancelled
        - define yaml <server.flag[EcoSkills.treasure]>
        - define number <util.random.int[1].to[75]>
        - foreach <[yaml].keys> as:category:
            - define min <[yaml].get[<[category]>].get[chancemin]>
            - define max <[yaml].get[<[category]>].get[chancemax]>
            - define range <util.list_numbers[from=<[min]>;to=<[max]>]>
            - if <[number]> matches <[range]>:
                - define item <[yaml].get[<[category]>].get[items].random>
                - take iteminhand
                - if <[item].starts_with[command<&co>]>:
                    - execute as_server <[item].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>
                - else:
                    - give to:<player.inventory> <[item]>
                - stop
            - else:
                - foreach next
        on player right clicks block with:TreasureChest_Item using:off_hand:
        - determine cancelled

TreasureChest_Item:
    type: item
    debug: false
    material: player_head
    display name: <&6>Treasure Chest
    lore:
    - <&a>Right Click to Open
    flags:
      PreventPlace: true
      PreventEquip: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNTM1YzE2NTUxYWYzOTI4MWQ4MzA3ODAwZjg1NGMxOGRiNTg3NDdhMWNiYjAxMTYyODY1OGZjYzI1NWExM2M3YyJ9fX0=