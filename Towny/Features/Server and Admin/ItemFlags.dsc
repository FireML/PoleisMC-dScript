ItemFlag_Handler:
    type: world
    events:
        on player places block using:off_hand:
        - if <player.item_in_offhand.has_flag[NoPlace]>:
            - determine cancelled
        on player places block using:hand:
        - if <player.item_in_hand.has_flag[NoPlace]>:
            - determine cancelled
        on player consumes item:
        - if <context.item.has_flag[NoConsume]>:
            - determine cancelled
        on player empties item:
        - if <context.item.has_flag[NoEmpty]>:
            - determine cancelled
        on player fills item:
        - if <context.item.has_flag[NoFill]>:
            - determine cancelled
        on player right clicks gold_block priority:-1:
        - if <context.item.has_flag[NoMMOSalvage]>:
            - determine passively cancelled
            - narrate "<&c>You can't salvage this item"
        on player right clicks iron_block priority:-1:
        - if <context.item.has_flag[NoMMORepair]>:
            - determine passively cancelled
            - narrate "<&c>You can't repair this item"