LegendaryCore_Cache:
    type: item
    debug: false
    material: player_head
    display name: <&6>Legendary Core Cache
    lore:
    - <empty>
    - <&6>Right Click to Open
    flags:
      PreventPlace: true
      PreventEquip: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvN2Q2MDUzNGUyMmUzNzE0NzVkNTQzNGQwZjQ5YWUwNThkMzk0MWIwM2E3YzUwYTZlZWYyOTYyMGM2OTI3NzhlMCJ9fX0=

LegendaryCore_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:LegendaryCore_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[LegendaryCore_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

LegendaryCore_Cache_Items:
    type: data
    debug: false
    items:
    - pt_spawnercore_evoker
    - pt_spawnercore_ghast
    - pt_spawnercore_ravager
    - pt_spawnercore_shulker
    - pt_spawnercore_witherskeleton
    - pt_spawnercore_zombifiedpiglin