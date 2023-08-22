EMFPinata_Command:
    type: command
    debug: false
    name: emfpiñata
    description: A Piñata Extension for the EvenMoreFish Plugin
    usage: /emfpiñata
    aliases:
    - zpiñata
    permission: poleis.admin.emfpinata
    tab completions:
        1: <script[EMFPinata_Data].data_key[rarities].keys>
        2: <player.exists.if_true[<player.location.x.round_up>].if_false[x]>
        3: <player.exists.if_true[<player.location.y.round_up>].if_false[y]>
        4: <player.exists.if_true[<player.location.z.round_up>].if_false[z]>
        5: <server.worlds.parse[name]>
        default: <empty>
    script:
    - define rarities <script[EMFPinata_Data].parsed_key[rarities].if_null[<map>]>
    - if <context.args.size> >= 5 && <[rarities].keys.contains[<context.args.get[1]>]>:
        - define rarity <context.args.get[1]>
        - define location <location[<context.args.get[2]>,<context.args.get[3]>,<context.args.get[4]>,<context.args.get[5]>].if_null[null]>
        - if <[location]> == null:
            - narrate "<&c>Something went wrong. Please try again."
            - stop
        - inject EMFPinata_PinataCreator
    - else:
        - narrate "<&c>Please specify the coordinates of your Pinata..."
        - narrate "<&e>/<context.alias> [rarity] [x] [y] [z] [world]"