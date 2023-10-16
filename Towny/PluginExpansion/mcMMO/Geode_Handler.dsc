Geode_Handler:
    type: world
    debug: false
    events:
        on player breaks vanilla_tagged:MINEABLE/PICKAXE:
        - stop if:<context.location.is_player_placed>
        - define level <placeholder[mcmmo_level_Mining].player[<player>]>
        - define chance <[level].mul[0.0006910]>
        - if <[level]> < 50:
            - stop
        - if <[level]> >= 1000:
            - define chance 0.6910
        - if <util.random_chance[<[chance]>]>:
            - give Geode_Item to:<player.inventory>
        on player right clicks block with:Geode_Item using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[Geode_Data].data_key[data.drops].if_null[<list>].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - give to:<player.inventory> <[reward]>
        on player right clicks block with:Geode_Item using:off_hand:
        - determine cancelled

Geode_Item:
    type: item
    debug: false
    material: player_head
    display name: <&gradient[from=#51414F;to=#3A5081]>Geode
    lore:
    - <empty>
    - <&d>Right Click to Open
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMjE0NmQ3YjJjZjlhMjE3ODRmMzZmNDU5MjE1MWRmYzU1YWE3YzZlZjlhZjRhNDMwYWJkODZkZTBmMDhiMjI0ZCJ9fX0=

Geode_Data:
    type: data
    debug: false
    data:
      drops:
      - coal[quantity=9]
      - coal[quantity=9]
      - coal[quantity=9]
      - coal[quantity=9]
      - copper_ingot[quantity=9]
      - copper_ingot[quantity=9]
      - copper_ingot[quantity=9]
      - copper_ingot[quantity=9]
      - iron_ingot[quantity=8]
      - iron_ingot[quantity=8]
      - iron_ingot[quantity=8]
      - iron_ingot[quantity=8]
      - gold_ingot[quantity=8]
      - gold_ingot[quantity=8]
      - gold_ingot[quantity=8]
      - gold_ingot[quantity=8]
      - quartz[quantity=6]
      - quartz[quantity=6]
      - quartz[quantity=6]
      - lapis_lazuli[quantity=6]
      - lapis_lazuli[quantity=6]
      - lapis_lazuli[quantity=6]
      - redstone[quantity=6]
      - redstone[quantity=6]
      - redstone[quantity=6]
      - emerald[quantity=3]
      - emerald[quantity=3]
      - diamond[quantity=2]
      - diamond[quantity=2]
      - amethyst_shard[quantity=4]
      - amethyst_shard[quantity=4]
      - echo_shard[quantity=4]
      - echo_shard[quantity=4]
      - netherite_scrap[quantity=2]
      - slime_ball[quantity=2]
