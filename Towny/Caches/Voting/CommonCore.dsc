CommonCore_Cache:
    type: item
    debug: false
    material: player_head
    display name: <&e>Common Core Cache
    lore:
    - <empty>
    - <&a>Right Click to Open
    flags:
      PreventPlace: true
      PreventEquip: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYjE2NzdkOTkzZDliMDQ1YzBkOTU5MTFmYmM3MWVhYWZlMTQxMGI0OGMwNGM4NDk5YzU0OTEwNWRjY2FmNjgwNSJ9fX0=

CommonCore_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:CommonCore_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[CommonCore_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

CommonCore_Cache_Items:
    type: data
    debug: false
    items:
    - pt_spawnercore_pig
    - pt_spawnercore_pig
    - pt_spawnercore_pig
    - pt_spawnercore_zombie
    - pt_spawnercore_zombie
    - pt_spawnercore_zombie
    - pt_spawnercore_cow
    - pt_spawnercore_sheep
    - pt_spawnercore_skeleton
    - pt_spawnercore_spider