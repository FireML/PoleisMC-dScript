BuriedTreasure_Handler:
    type: world
    debug: false
    events:
        on player breaks vanilla_tagged:MINEABLE/SHOVEL:
        - stop if:<context.location.is_player_placed>
        - define level <placeholder[mcmmo_level_excavation].player[<player>]>
        - define chance <[level].mul[0.0005]>
        - if <[level]> < 50:
            - stop
        - if <[level]> >= 1000:
            - define chance 0.5
        - if <util.random_chance[<[chance]>]>:
            - give BuriedTreasure_Item to:<player.inventory>
        on player right clicks block with:BuriedTreasure_Item using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[BuriedTreasure_Data].data_key[data.drops].if_null[<list>].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - give to:<player.inventory> <[reward]>
        on player right clicks block with:BuriedTreasure_Item using:off_hand:
        - determine cancelled

SurpriseCake_Item:
    type: item
    debug: false
    material: cake
    lore:
    - <empty>
    - <&color[#E67700]>Rotorz Surprise Cake

BuriedTreasure_Item:
    type: item
    debug: false
    material: player_head
    display name: <&6>Treasure Chest Cache
    lore:
    - <empty>
    - <&d>Right Click to Open
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNTM1YzE2NTUxYWYzOTI4MWQ4MzA3ODAwZjg1NGMxOGRiNTg3NDdhMWNiYjAxMTYyODY1OGZjYzI1NWExM2M3YyJ9fX0=

BuriedTreasure_Data:
    type: data
    debug: false
    data:
      drops:
      - netherite_ingot
      - RarePet_Cache
      - BannerPattern_Cache
      - dragon_egg
      - host_armor_trim_smithing_template
      - SurpriseCake_Item
      - ResetToken_Item
      - PlayerHead_Item
      - CommonPet_Cache
      - CommonPet_Cache
      - RepairToken_Item
      - RepairToken_Item
      - nether_star
      - nether_star
      - sniffer_egg
      - sniffer_egg
      - totem_of_undying
      - totem_of_undying
      - enchanted_golden_apple
      - enchanted_golden_apple
      - ghast_tear
      - ghast_tear
      - command:"cc give p RareCrate 1 {player}"
      - command:"cc give p RareCrate 1 {player}"
      - command:"cc give p CommonCrate 1 {player}"
      - command:"cc give p CommonCrate 1 {player}"
      - command:"cc give p CommonCrate 1 {player}"
      - HorseArmor_Cache
      - HorseArmor_Cache
      - HorseArmor_Cache
      - chorus_flower
      - chorus_flower
      - chorus_flower
      - name_tag
      - name_tag
      - name_tag
      - blaze_rod
      - blaze_rod
      - blaze_rod
      - carrot
      - carrot
      - carrot
      - potato
      - potato
      - potato
      - glowstone_dust
      - glowstone_dust
      - glowstone_dust
      - ender_pearl
      - ender_pearl
      - ender_pearl
      - string
      - string
      - string
      - gunpowder
      - gunpowder
      - gunpowder
      - angler_pottery_sherd
      - angler_pottery_sherd
      - angler_pottery_sherd
      - angler_pottery_sherd
      - archer_pottery_sherd
      - archer_pottery_sherd
      - archer_pottery_sherd
      - archer_pottery_sherd
      - arms_up_pottery_sherd
      - arms_up_pottery_sherd
      - arms_up_pottery_sherd
      - arms_up_pottery_sherd
      - blade_pottery_sherd
      - blade_pottery_sherd
      - blade_pottery_sherd
      - blade_pottery_sherd
      - brewer_pottery_sherd
      - brewer_pottery_sherd
      - brewer_pottery_sherd
      - brewer_pottery_sherd
      - burn_pottery_sherd
      - burn_pottery_sherd
      - burn_pottery_sherd
      - burn_pottery_sherd
      - danger_pottery_sherd
      - danger_pottery_sherd
      - danger_pottery_sherd
      - danger_pottery_sherd
      - explorer_pottery_sherd
      - explorer_pottery_sherd
      - explorer_pottery_sherd
      - explorer_pottery_sherd
      - friend_pottery_sherd
      - friend_pottery_sherd
      - friend_pottery_sherd
      - friend_pottery_sherd
      - heart_pottery_sherd
      - heart_pottery_sherd
      - heart_pottery_sherd
      - heart_pottery_sherd
      - heartbreak_pottery_sherd
      - heartbreak_pottery_sherd
      - heartbreak_pottery_sherd
      - heartbreak_pottery_sherd
      - howl_pottery_sherd
      - howl_pottery_sherd
      - howl_pottery_sherd
      - howl_pottery_sherd
      - miner_pottery_sherd
      - miner_pottery_sherd
      - miner_pottery_sherd
      - miner_pottery_sherd
      - mourner_pottery_sherd
      - mourner_pottery_sherd
      - mourner_pottery_sherd
      - mourner_pottery_sherd
      - plenty_pottery_sherd
      - plenty_pottery_sherd
      - plenty_pottery_sherd
      - plenty_pottery_sherd
      - prize_pottery_sherd
      - prize_pottery_sherd
      - prize_pottery_sherd
      - prize_pottery_sherd
      - sheaf_pottery_sherd
      - sheaf_pottery_sherd
      - sheaf_pottery_sherd
      - sheaf_pottery_sherd
      - skull_pottery_sherd
      - skull_pottery_sherd
      - skull_pottery_sherd
      - skull_pottery_sherd
      - snort_pottery_sherd
      - snort_pottery_sherd
      - snort_pottery_sherd
      - snort_pottery_sherd

