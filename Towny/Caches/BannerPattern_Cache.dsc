BannerPattern_Cache:
    type: item
    debug: false
    material: player_head
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzYxODQ2MTBjNTBjMmVmYjcyODViYzJkMjBmMzk0MzY0ZTgzNjdiYjMxNDg0MWMyMzhhNmE1MjFhMWVlMTJiZiJ9fX0=
    display name: <&f>Banner Pattern Cache
    lore:
    - <empty>
    - <&a>Right Click to Open
    flags:
      PreventPlace: true
      preventequip: true

BannerPattern_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:BannerPattern_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[BannerPattern_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

BannerPattern_Cache_Items:
    type: data
    debug: false
    items:
    - FLOWER_BANNER_PATTERN
    - GLOBE_BANNER_PATTERN
    - PIGLIN_BANNER_PATTERN
    - CREEPER_BANNER_PATTERN
    - SKULL_BANNER_PATTERN
    - MOJANG_BANNER_PATTERN
