CustomItemHandler:
    type: world
    debug: false
    events:
        on player crafts item_flagged:Permission priority:-1:
        - if <player.has_permission[<context.item.flag[permission]>].not>:
            - determine passively cancelled
            - narrate "<server.flag[ServerName]> <&7>» <&c>You do not have permission to craft this item!"
            - inventory close

        on player prepares anvil craft item:
        - if <context.inventory.slot[2].enchantments.contains[mending]> && <context.item.script.exists>:
            - determine air
        
        on item recipe formed:
        - if <context.item.has_flag[QuantityRecipe].not> || <context.item.script.name.exists.not>:
            - stop
        - if <context.inventory.list_contents.contains[<context.recipe>].not>:
            - determine air
        
        on player crafts item:
        - if <context.item.has_flag[QuantityRecipe].not> || <context.item.script.name.exists.not>:
            - stop
        - repeat 9:
            - if <context.recipe.get[<[loop_index]>].exists>:
                - take slot:<[loop_index]> quantity:<context.recipe.get[<[loop_index]>].quantity.sub[1]> from:<context.inventory>