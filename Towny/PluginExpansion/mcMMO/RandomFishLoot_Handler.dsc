RandomFishLoot_Handler:
    type: world
    debug: false
    events:
        on player fishes while CAUGHT_FISH:
        - define level <placeholder[mcmmo_level_Fishing].player[<player>]>
        - define chance <[level].mul[0.005]>
        - if <[level]> < 50:
            - stop
        - if <[level]> >= 1000:
            - define chance 5
        - if <util.random_chance[<[chance]>]>:
            - determine CAUGHT:RandomFishLoot_Item 
        on player right clicks block with:RandomFishLoot_Item using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[RandomFishLoot_Data].data_key[data.drops].if_null[<list>].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - give to:<player.inventory> <[reward]>
        on player right clicks block with:RandomFishLoot_Item using:off_hand:
        - determine cancelled

RandomFishLoot_Item:
    type: item
    debug: false
    material: player_head
    display name: <&d>Halieus' Catch
    lore:
    - <empty>
    - <&d>Right Click to Open
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYjg3YjM1ZDE5ZTcxMjNhMzMzMzg0YmNmMmY2NGZhMTM2ZTY0ZDE2OGIwNGE5YmRkZmZlZThmM2IzNTQ5NzJiMSJ9fX0=

RandomFishLoot_Data:
    type: data
    debug: false
    data:
      drops:
      - netherite_ingot
      - tide_armor_trim_smithing_template
      - RarePet_Cache
      - musicdisc_cache
      - ResetToken_Item
      - PlayerHead_Item
      - CommonPet_Cache
      - CommonPet_Cache
      - trident
      - trident
      - heart_of_the_sea
      - heart_of_the_sea
      - nautilus_shell
      - nautilus_shell
      - seagrass
      - seagrass
      - sea_pickle
      - sea_pickle
      - kelp
      - kelp
      - command:"cc give p RareCrate 1 {player}"
      - command:"cc give p RareCrate 1 {player}"
      - command:"cc give p CommonCrate 1 {player}"
      - command:"cc give p CommonCrate 1 {player}"
      - command:"cc give p CommonCrate 1 {player}"
      - brain_coral
      - brain_coral
      - brain_coral
      - brain_coral_block
      - brain_coral_block
      - brain_coral_block
      - brain_coral_wall_fan
      - brain_coral_wall_fan
      - brain_coral_wall_fan
      - brain_coral_fan
      - brain_coral_fan
      - brain_coral_fan
      - bubble_coral
      - bubble_coral
      - bubble_coral
      - bubble_coral_block
      - bubble_coral_block
      - bubble_coral_block
      - bubble_coral_wall_fan
      - bubble_coral_wall_fan
      - bubble_coral_wall_fan
      - bubble_coral_fan
      - bubble_coral_fan
      - bubble_coral_fan
      - fire_coral
      - fire_coral
      - fire_coral
      - fire_coral_block
      - fire_coral_block
      - fire_coral_block
      - fire_coral_wall_fan
      - fire_coral_wall_fan
      - fire_coral_wall_fan
      - fire_coral_fan
      - fire_coral_fan
      - fire_coral_fan
      - horn_coral
      - horn_coral
      - horn_coral
      - horn_coral_block
      - horn_coral_block
      - horn_coral_block
      - horn_coral_wall_fan
      - horn_coral_wall_fan
      - horn_coral_wall_fan
      - horn_coral_fan
      - horn_coral_fan
      - horn_coral_fan
      - dead_horn_coral
      - dead_horn_coral
      - dead_horn_coral
      - dead_horn_coral
      - dead_horn_coral_block
      - dead_horn_coral_block
      - dead_horn_coral_block
      - dead_horn_coral_block
      - dead_horn_coral_wall_fan
      - dead_horn_coral_wall_fan
      - dead_horn_coral_wall_fan
      - dead_horn_coral_wall_fan
      - dead_horn_coral_fan
      - dead_horn_coral_fan
      - dead_horn_coral_fan
      - dead_horn_coral_fan
      - dead_brain_coral
      - dead_brain_coral
      - dead_brain_coral
      - dead_brain_coral
      - dead_brain_coral_block
      - dead_brain_coral_block
      - dead_brain_coral_block
      - dead_brain_coral_block
      - dead_brain_coral_wall_fan
      - dead_brain_coral_wall_fan
      - dead_brain_coral_wall_fan
      - dead_brain_coral_wall_fan
      - dead_brain_coral_fan
      - dead_brain_coral_fan
      - dead_brain_coral_fan
      - dead_brain_coral_fan
      - dead_bubble_coral
      - dead_bubble_coral
      - dead_bubble_coral
      - dead_bubble_coral
      - dead_bubble_coral_block
      - dead_bubble_coral_block
      - dead_bubble_coral_block
      - dead_bubble_coral_block
      - dead_bubble_coral_wall_fan
      - dead_bubble_coral_wall_fan
      - dead_bubble_coral_wall_fan
      - dead_bubble_coral_wall_fan
      - dead_bubble_coral_fan
      - dead_bubble_coral_fan
      - dead_bubble_coral_fan
      - dead_bubble_coral_fan
      - dead_fire_coral
      - dead_fire_coral
      - dead_fire_coral
      - dead_fire_coral
      - dead_fire_coral_block
      - dead_fire_coral_block
      - dead_fire_coral_block
      - dead_fire_coral_block
      - dead_fire_coral_wall_fan
      - dead_fire_coral_wall_fan
      - dead_fire_coral_wall_fan
      - dead_fire_coral_wall_fan
      - dead_fire_coral_fan
      - dead_fire_coral_fan
      - dead_fire_coral_fan
      - dead_fire_coral_fan
