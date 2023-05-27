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

        ## Inventory Dump
        - else:
            - if <player.inventory.can_fit[<[items]>].not>:
                - narrate "<server.flag[ServerName]> <&7>» <&c>You do not have enough inventory space to open this kit."
                - stop
            - take item:<context.item>
            - give <[items]>

        ## Prevent Place
        on player places *Kit:
        - determine cancelled
        
        ## Prevent Offhand
        on player right clicks block with:*Kit using:off_hand:
        - determine cancelled

        ## Preview
        on player left clicks block with:*Kit:
        - define contents <context.item.flag[contents].if_null[<list>]>
        - inventory open destination:KitPreview_GUI
        - inventory set destination:<player.open_inventory> origin:<[contents]>