HideArmor_Command:
    type: command
    debug: false
    name: hidearmor
    description: Hides the armor of all online players
    usage: /hidearmor
    permission: poleis.user.hidearmor
    script:
    - if <player.has_flag[HideArmor]>:
        - narrate "<proc[ServerName]> <&color[#87CEEB]>Now showing the armor of all players"
        - flag <player> HideArmor:!
        - fakeequip <server.players> for:<player> duration:reset
    - else:
        - narrate "<proc[ServerName]> <&color[#87CEEB]>Hidden the armor of all players"
        - flag <player> HideArmor
        - inject hidearmor_task

HideArmor_Handler:
    type: world
    debug: false
    events:
        on delta time secondly every:10:
        - inject hidearmor_task

HideArmor_Task:
    type: task
    debug: false
    script:
    - foreach <server.online_players> as:__player:
        - if <player.equipment_map.get[chestplate].material.name.if_null[]> == elytra:
            - fakeequip <player> for:<server.online_players_flagged[HideArmor]> head:air legs:air boots:air
        - else:
            - fakeequip <player> for:<server.online_players_flagged[HideArmor]> head:air chest:air legs:air boots:air