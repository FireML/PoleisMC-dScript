Beekeeper_Handler:
    type: world
    debug: false
    events:
        on bee targets player:
        - if <player.inventory.slot[helmet].has_flag[beekeeper]> && <player.inventory.slot[chestplate].has_flag[beekeeper]> && <player.inventory.slot[leggings].has_flag[beekeeper]> && <player.inventory.slot[boots].has_flag[beekeeper]>:
            - determine cancelled