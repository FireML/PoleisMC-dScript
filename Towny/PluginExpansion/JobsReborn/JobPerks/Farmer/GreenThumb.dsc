Farmer_GreenThumb_Command:
    type: command
    debug: false
    name: greenthumb
    description: Allows conversion of dirt on shift + right click
    usage: /greenthumb
    permission: poleis.jobperk.farmer.1
    permission message: <&c>Sorry, you can't use this command until you are <&e>Farmer Level 50.
    script:
    - if <player.has_flag[greenthumb].not>:
        - flag <player> greenthumb
        - narrate "<&color[#07ab80]>Farmer <&7>» <&a>Enabled Green Thumb"
    - else:
        - flag <player> greenthumb:!
        - narrate "<&color[#07ab80]>Farmer <&7>» <&c>Disabled Green Thumb"

Farmer_GreenThumb_Handler:
    type: world
    debug: false
    events:
        on player right clicks dirt flagged:greenthumb:
        - stop if:<player.is_sneaking.not>
        - if <player.item_in_hand> matches wheat_seeds[quantity=64]:
            - inventory adjust slot:hand quantity:0
            - modifyblock <context.location> grass_block
        - else if <player.item_in_hand> matches red_mushroom[quantity=64]:
            - inventory adjust slot:hand quantity:0
            - modifyblock <context.location> mycelium
        - else if <player.item_in_hand> matches brown_mushroom[quantity=64]:
            - inventory adjust slot:hand quantity:0
            - modifyblock <context.location> mycelium