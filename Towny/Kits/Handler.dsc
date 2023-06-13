KitHandler:
    type: world
    debug: false
    events:
        ## Claim
        on player right clicks block with:*Kit using:hand:
        - determine passively cancelled
        - ratelimit <player> 1t
        - define block <context.location.material.name>
        - define items <context.item.flag[Contents].if_null[<list>]>
        - if <[items].is_empty>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>This Kit does not have any contents. Please report this to a Staff Member."
            - stop
        
        - define commands <[items].filter[starts_with[command<&co>]]>
        - define items <[items].filter[starts_with[command<&co>].not]>

        ## Container Dump
        - if <player.has_flag[kits.unpack]> && <[block]> matches barrel|chest|ender_chest|*Shulker_Box:
            - stop if:<player.is_sneaking.not>
            - if <player.has_flag[kits.confirmunpack].not>:
                - flag <player> kits.confirmunpack expire:5s
                - narrate "<&c>Shift + Right Click again to confirm."
                - stop
            - if <[block]> == ender_chest:
                - define inventory <player.enderchest>
            - else:
                - define inventory <context.location.inventory>
            - if <[inventory].can_fit[<[items]>].not>:
                - narrate "<server.flag[ServerName]> <&7>» <&c>There is not enough space in this container to dump this kit."
                - stop
            - take item:<context.item>
            - give <[items]> to:<[inventory]>
            - foreach <[commands]> as:command:
                - execute as_server <[command].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>
            - narrate "<server.flag[ServerName]> <&7>» <&c>This kit contained commands. Any relevant items have been added to your inventory." if:<[commands].is_empty.not>

        ## Inventory Dump
        - else:
            - define checkitems <[items]>
            - foreach <[commands]> as:c:
                - define checkitems:->:<item[KitPreview_GUI_CommandMarker]>
            - if <player.inventory.can_fit[<[checkitems]>].not>:
                - narrate "<server.flag[ServerName]> <&7>» <&c>You do not have enough inventory space to open this kit."
                - stop
            - take item:<context.item>
            - give <[items]>
            - foreach <[commands]> as:command:
                - execute as_server <[command].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>

        ## Prevent Place
        on player places *Kit:
        - determine cancelled
        
        ## Prevent Offhand
        on player right clicks block with:*Kit using:off_hand:
        - determine cancelled