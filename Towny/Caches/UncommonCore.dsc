UncommonCore_Cache:
    type: item
    debug: false
    material: player_head
    display name: <&a>Uncommon Core Cache
    lore:
    - <empty>
    - <&a>Right Click to Open
    flags:
      PreventPlace: true
      PreventEquip: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzEzNzRhMDY2MWNlNzczMTE5Yjg3YWM3ZDhmNDZlOTA5NTgyZTYwZTY1MjEzNGQzNmRlMTQ0YjQ3YzNjYTEwNyJ9fX0=

UncommonCore_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:UncommonCore_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[UncommonCore_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

UncommonCore_Cache_Items:
    type: data
    debug: false
    items:
    - pt_spawnercore_bat
    - pt_spawnercore_cat
    - pt_spawnercore_horse
    - pt_spawnercore_llama
    - pt_spawnercore_panda
    - pt_spawnercore_parrot
    - pt_spawnercore_pig
    - pt_spawnercore_polarbear
    - pt_spawnercore_spider
    - pt_spawnercore_turtle
    - pt_spawnercore_zombie