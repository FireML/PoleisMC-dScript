HideArmorCommand:
    type: command
    debug: false
    name: hidearmor
    description: Hides the armor of all online players
    usage: /hidearmor
    permission: poleis.user.hidearmor
    script:
    - if <player.has_flag[HideArmor]>:
        - narrate "<server.flag[ServerName]> <&7>» <&color[#87CEEB]>Now showing the armor of all players"
        - flag <player> HideArmor:!
        - fakeequip <server.players> for:<player> duration:reset
    - else:
        - narrate "<server.flag[ServerName]> <&7>» <&color[#87CEEB]>Hidden the armor of all players"
        - flag <player> HideArmor
        - fakeequip <server.online_players> for:<player> head:air chest:air legs:air boots:air

HideArmorHandler:
    type: world
    debug: false
    events:
        on delta time secondly every:5:
        - fakeequip <server.online_players> for:<server.online_players_flagged[HideArmor]> head:air chest:air legs:air boots:air