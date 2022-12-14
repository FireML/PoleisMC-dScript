CustomItemHandler:
    type: world
    events:
        on player crafts item_flagged:JobType:
        - if <context.item.has_flag[LevelUnlocked].not>:
            - determine passively cancelled
            - narrate "<server.flag[ServerName]> <&7>» <&c>This item doesn't seem to have an Unlock Level.<&nl>Please contact an admin immediately."
            - inventory close
            - stop
        - if <player.job[<context.item.flag[JobType]>].level.if_null[0]> < <context.item.flag[LevelUnlocked]>:
            - determine passively cancelled
            - narrate "<server.flag[ServerName]> <&7>» <&c>You must be <&6><context.item.flag[JobType]> Level <context.item.flag[LevelUnlocked]> <&c>to craft this item."
            - inventory close
            - stop

        on player smiths item_flagged:JobType:
        - if <context.item.has_flag[LevelUnlocked].not>:
            - determine passively cancelled
            - narrate "<server.flag[ServerName]> <&7>» <&c>This item doesn't seem to have an Unlock Level.<&nl>Please contact an admin immediately."
            - inventory close
            - stop
        - if <player.job[<context.item.flag[JobType]>].level.if_null[0]> < <context.item.flag[LevelUnlocked]>:
            - determine passively cancelled
            - narrate "<server.flag[ServerName]> <&7>» <&c>You must be <&6><context.item.flag[JobType]> Level <context.item.flag[LevelUnlocked]> <&c>to smith this item."
            - inventory close
            - stop

        on player prepares anvil craft item:
        - if <context.inventory.slot[2].enchantments.contains[mending]> && <context.item.script.exists>:
            - determine air

        on player prepares grindstone craft item:
        - if <context.result.script.exists>:
            - determine air