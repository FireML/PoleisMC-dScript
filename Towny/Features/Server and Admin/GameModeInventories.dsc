GameModeInventories:
    debug: false
    type: world
    events:
        on player changes gamemode:
        - define from <player.gamemode>
        - define to <context.gamemode>
        - flag <player> GamemodeInv.<[from]>_inventory:<player.inventory.list_contents>
        - define newInv <player.flag[GamemodeInv.<[to]>_inventory].if_null[<list>]>
        - inventory clear
        - if !<[newInv].is_empty>:
            - inventory set destination:<player.inventory> origin:<[newInv]>
