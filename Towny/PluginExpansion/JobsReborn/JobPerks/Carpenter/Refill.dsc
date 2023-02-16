## Refill
## Written by FireML (03/02/2023) <- dd/mm/yyyy

Carpenter_Refill_Command:
    type: command
    debug: false
    name: refill
    description: Replenishes the blocks in your hand if you run out
    usage: /refill
    permission: poleis.jobperk.carpenter.refill
    permission message: <&c>Sorry, you can't use this command until you are <&e>Carpenter Level x.
    script:
    - if <player.has_flag[refill]>:
        - flag <player> refill:!
        - narrate "<&color[#9c17a6]>Carpenter <&7>» <&c>Disabled Refill"
    - else:
        - flag <player> refill
        - narrate "<&color[#9c17a6]>Carpenter <&7>» <&a>Enabled Refill"

Carpenter_Refill_Handler:
    type: world
    debug: false
    events:
        after player places block flagged:refill:
        - define material <context.material>
        - if <context.hand> == hand:
            - stop if:<player.item_in_hand.quantity.equals[0].not>
            - define item <player.inventory.find_item[<context.material.name>]>
            - if <[item].exists> && <[item]> != -1 && <player.item_in_hand.material.name> == air:
                - inventory set slot:hand origin:<player.inventory.slot[<[item]>]>
                - inventory set slot:<[item]> origin:air
        - else:
            - stop if:<player.item_in_offhand.quantity.equals[0].not>
            - define item <player.inventory.find_item[<context.material.name>]>
            - if <[item].exists> && <[item]> != -1 && <player.item_in_offhand.material.name> == air:
                - inventory set slot:offhand origin:<player.inventory.slot[<[item]>]>
                - inventory set slot:<[item]> origin:air