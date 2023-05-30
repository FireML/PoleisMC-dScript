Enchanted_Book_Cache:
    type: item
    debug: false
    material: book
    display name: <&e>Enchanted Book Cache
    flags:
      PreventUse: true
    lore:
    - <empty>
    - <&a>Right Click to Open

Enchanted_Book_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:Enchanted_Book_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[Enchanted_Book_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - give <[reward]>

Enchanted_Book_Cache_Items:
    type: data
    debug: false
    items:
    - Enchanted_Book[enchantment=mending]