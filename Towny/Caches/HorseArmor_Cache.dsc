HorseArmor_Cache:
    type: item
    debug: false
    material: player_head
    display name: <&b>Horse Armor Cache
    lore:
    - <empty>
    - <&a>Right Click to Open
    flags:
      PreventPlace: true
      preventequip: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTgxNDE2MTQ3NzAwZGQ5YzcwZGZmMzY5ODM1MGIxMzE5NjQyYTZmZDZlMGE3NzE3YTI2NzlmMzZmOTM5MjIzOSJ9fX0=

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
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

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
