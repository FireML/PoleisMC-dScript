RareCore_Cache:
    type: item
    debug: false
    material: player_head
    display name: <&9>Rare Core Cache
    lore:
    - <empty>
    - <&9>Right Click to Open
    flags:
      PreventPlace: true
      PreventEquip: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMzQyNmExZGVlNWEzMDE0NjliMTY0MWE0NTM3ZjRkMmVkNWEwMmFhODc4YWQ0MTc4MzMyYjk5ZTFmYWE4Mjc0OSJ9fX0=

RareCore_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:RareCore_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[RareCore_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

RareCore_Cache_Items:
    type: data
    debug: false
    items:
    - pt_spawnercore_chicken
    - pt_spawnercore_cod
    - pt_spawnercore_cow
    - pt_spawnercore_drowned
    - pt_spawnercore_glowsquid
    - pt_spawnercore_magmacube
    - pt_spawnercore_mushroomcow
    - pt_spawnercore_pillager
    - pt_spawnercore_pufferfish
    - pt_spawnercore_rabbit
    - pt_spawnercore_salmon
    - pt_spawnercore_sheep
    - pt_spawnercore_skeleton
    - pt_spawnercore_slime
    - pt_spawnercore_squid
    - pt_spawnercore_tropicalfish