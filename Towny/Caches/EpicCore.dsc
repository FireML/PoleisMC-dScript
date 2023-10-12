EpicCore_Cache:
    type: item
    debug: false
    material: player_head
    display name: <&d>Epic Core Cache
    lore:
    - <empty>
    - <&d>Right Click to Open
    flags:
      PreventPlace: true
      PreventEquip: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDUyNmMxOGFlODY0YWNlYzFmYTkwOWFmOGE5YTc0Nzg2OGVmMzU3MTJjZGE3MzExNmY5ZmJjMTY5ZjJjZTU5NSJ9fX0=

EpicCore_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:EpicCore_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[EpicCore_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

EpicCore_Cache_Items:
    type: data
    debug: false
    items:
    - pt_spawnercore_blaze
    - pt_spawnercore_creeper
    - pt_spawnercore_enderman
    - pt_spawnercore_guardian
    - pt_spawnercore_hoglin
    - pt_spawnercore_phantom
    - pt_spawnercore_piglin
    - pt_spawnercore_piglinbrute
    - pt_spawnercore_stray
    - pt_spawnercore_vindicator
    - pt_spawnercore_witch