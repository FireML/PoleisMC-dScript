Beekeeper_Handler:
    type: world
    debug: false
    events:
        after player equips item_flagged:beekeeper:
        - if <proc[Beekeeper_Proc]>:
            - execute as_server "god <player.name> true -s"
            - wait 1t
            - execute as_server "god <player.name> false -s"
        on bee targets player:
        - if <proc[Beekeeper_Proc]>:
            - determine cancelled

Beekeeper_Proc:
    type: procedure
    debug: false
    script:
    - if <player.inventory.slot[helmet].has_flag[beekeeper]> && <player.inventory.slot[chestplate].has_flag[beekeeper]> && <player.inventory.slot[leggings].has_flag[beekeeper]> && <player.inventory.slot[boots].has_flag[beekeeper]>:
        - determine true
    - else:
        - determine false