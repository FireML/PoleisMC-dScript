Explorer_Dump_Command:
    type: command
    debug: false
    name: dump
    description: Dumps your inventory into a container
    usage: /dump
    permission: poleis.jobperk.explorer.1
    permission message: <&c>Sorry, you can't use this command until you are <&e>Explorer Level 50.
    script:
    - define block <player.cursor_on.material.name>
    - if <[block]> matches chest|*shulker_box|barrel|trapped_chest|ender_chest:
        - define items <player.inventory.list_contents.if_null[null]>
        - if <[items]> == null || <[items].is_empty>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>Your inventory has no items to dump"
            - stop
        - if <[block]> == ender_chest:
            - define inventory <player.enderchest>
        - else:
            - define inventory <player.cursor_on.inventory>
        - if <[inventory].can_fit[<[items]>].not>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>There is not enough space in this container to dump your inventory."
            - stop
        - inventory clear destination:<player.inventory>
        - give <[items]> to:<[inventory]>
    - else:
        - narrate "<server.flag[ServerName]> <&7>» <&c>You must be looking at a valid container"