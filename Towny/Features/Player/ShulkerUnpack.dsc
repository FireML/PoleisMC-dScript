ShulkerUnpack_Command:
    type: command
    name: shulkerunpack
    description: Toggles Shulker Unpacking
    usage: /shulkerunpack
    tab completions:
      1: howto
    permission: poleis.user.shulkerunpack
    script:
    - if <context.args.get[1].if_null[null]> == howto:
        - narrate <empty>
        - narrate "<&b>Shift + Right Click a Container with a Shulker Box to put the Shulker Box's contents into the Container"
        - narrate <empty>
        - stop
    - if <player.has_flag[shulkerunpack]>:
        - flag <player> shulkerunpack:!
        - narrate "<&c>Disabled Shulker Unpacking"
    - else:
        - flag <player> shulkerunpack
        - narrate "<&a>Enabled Shulker Unpacking"

ShulkerUnpack_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:*Shulker_Box using:hand:
        - ratelimit <player> 1t
        - stop if:<player.is_sneaking.not>
        - if <player.has_flag[shulkerunpack].not>:
            - stop
        - determine passively cancelled
        - define block <context.location.material.name>
        - define items <context.item.inventory_contents.if_null[null]>
        - if <[block]> matches barrel|chest|ender_chest:
            - if <player.has_flag[confirmshulkerunpack].not>:
                - flag <player> confirmshulkerunpack expire:5s
                - narrate "<&c>Shift + Right Click again to confirm."
                - stop
            - if <[items]> == null || <[items].is_empty>:
                - narrate "<server.flag[ServerName]> <&7>» <&c>This Shulker does not have any contents."
                - stop
            - if <[block]> == ender_chest:
                - define inventory <player.enderchest>
            - else:
                - define inventory <context.location.inventory>
            - if <[inventory].can_fit[<[items]>].not>:
                - narrate "<server.flag[ServerName]> <&7>» <&c>There is not enough space in this container to dump this shulker."
                - stop
            - inventory adjust slot:hand inventory_contents:<list>
            - give <[items]> to:<[inventory]>