CustomItemHandler:
    type: world
    debug: false
    events:
        on player crafts item_flagged:Permission:
        - if <player.has_permission[<context.item.flag[permission]>].not>:
            - determine passively cancelled
            - narrate "<server.flag[ServerName]> <&7>» <&c>You do not have permission to craft this item!"
            - inventory close

        on player prepares anvil craft item:
        - if <context.inventory.slot[2].enchantment_types.parse[name].contains[mending]> && <context.inventory.slot[1].script.exists> || <context.item.script.exists>:
            - determine air