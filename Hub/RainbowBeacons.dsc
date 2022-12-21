RainbowBeacon_Command:
    type: command
    debug: false
    name: rainbowbeacon
    description: Makes a beacon's beam rainbow
    usage: /rainbowbeacon [set/remove]
    aliases:
    - rb
    tab completions:
      1: set|remove
    permission: poleis.admin.rainbowbeacon
    script:
    - stop if:<context.source_type.equals[player].not>
    - choose <context.args.first>:
        - case set:
            - if <player.cursor_on[6].exists.not>:
                - narrate "<&c>You must be looking at something within 6 blocks"
                - stop
            - else:
                - define rainbow <player.cursor_on[6]>
                - if <[rainbow].material.name.advanced_matches[*Glass]>:
                    - flag server rainbowbeacons:->:<[rainbow]>
                    - narrate "<&a>This block will now be rainbow"
                    - stop
                - else:
                    - narrate "<&c>Please look at a glass block"
                    - stop
        - case remove:
            - if <player.cursor_on[6].exists.not>:
                - narrate "<&c>You must be looking at something within 6 blocks"
                - stop
            - else:
                - define rainbow <player.cursor_on[6]>
                - if <[rainbow].material.name.advanced_matches[*Glass]>:
                    - flag server rainbowbeacons:<-:<[rainbow]>
                    - narrate "<&a>This block will no longer be rainbow"
                    - stop
                - else:
                    - narrate "<&c>Please look at a rainbow location"
                    - stop
        - default:
            - narrate "<&b>Usage<&co> <&e>/<context.alias> <&lb>set/remove<&rb>"
            - stop

RainbowBeacon_Handler:
    type: world
    debug: false
    events:
        on server start:
        - flag server rainbowblocks:<list[red_stained_glass|orange_stained_glass|yellow_stained_glass|green_stained_glass|blue_stained_glass|purple_stained_glass]>
        on delta time secondly every:2:
        - stop if:<server.online_players.size.equals[0]>
        - stop if:<server.flag[rainbowbeacons].if_null[<list>].size.equals[0]>
        - foreach <server.flag[rainbowbeacons]> as:rainbow:
            - modifyblock <[rainbow]> <server.flag[rainbowblocks].random>
