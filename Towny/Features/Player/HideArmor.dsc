HideArmorCommand:
    type: command
    debug: false
    name: hidearmor
    description: Hides the armor of all online players
    usage: /hidearmor
    permission: poleis.user.hidearmor
    script:
    - if <player.has_flag[HideArmor]>:
        - narrate "<server.flag[ServerName]> <&7>» <&a>Now showing the armor of all players"
        - fakeequip <server.players> duration:reset
        - flag <player> PlayersHidden:!
        - flag <player> HideArmor:!
    - else:
        - narrate "<server.flag[ServerName]> <&7>» <&a>Hidden the armor of all players"
        - fakeequip <server.online_players> head:air chest:air legs:air boots:air
        - flag <player> PlayersHidden:<server.online_players>
        - flag <player> HideArmor

HideArmorHandler:
    type: world
    debug: false
    events:
        on player quits flagged:HideArmor:
        - fakeequip <player.flag[PlayersHidden]> duration:reset
        - flag <player> PlayersHidden:!
        - flag <player> HideArmor:!
        on player joins:
        - foreach <server.players_flagged[HideArmor]> as:player:
            - stop if:<[player].flag[PlayersHidden].contains[<player>]>
            - fakeequip <player> for:<[player]> head:air chest:air legs:air boots:air
            - flag <[player]> PlayersHidden:->:<player>