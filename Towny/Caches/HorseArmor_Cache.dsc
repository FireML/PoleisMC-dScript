HorseArmor_Cache:
    type: item
    debug: false
    material: jukebox
    display name: <&b>Horse Armor Cache
    lore:
    - <empty>
    - <&a>Right Click to Open
    flags:
      PreventPlace: true
      preventequip: true

HorseArmor_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:HorseArmor_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[HorseArmor_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - give <[reward]>

HorseArmor_Cache_Items:
    type: data
    debug: false
    items:
    - IRON_HORSE_ARMOR
    - IRON_HORSE_ARMOR
    - IRON_HORSE_ARMOR
    - GOLDEN_HORSE_ARMOR
    - GOLDEN_HORSE_ARMOR
    - DIAMOND_HORSE_ARMOR