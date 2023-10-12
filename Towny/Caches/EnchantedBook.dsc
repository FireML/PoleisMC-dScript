EnchantedBook_Cache:
    type: item
    debug: false
    material: player_head
    display name: <&d>Enchanted Book Cache
    flags:
      PreventPlace: true
      PreventEquip: true
    mechanisms:
        skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOGJlMmJhZjQwZmQ4NWViNTczZmU1YjJlNWI2Yzg4MTdjZjUwZjg4M2Q5NTc2OTQxNTgwN2FiMDcyODhhNDdjZCJ9fX0=
    lore:
    - <empty>
    - <&b>A Cache that will give you
    - <&b>a random enchanted book with
    - <&b>one enchantment on it.
    - <empty>
    - <&a>Right Click to Open

EnchantedBook_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:EnchantedBook_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[EnchantedBook_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

EnchantedBook_Cache_Items:
    type: data
    debug: false
    items:
    - enchanted_book[enchantments=mending=1]
    - enchanted_book[enchantments=unbreaking=1]
    - enchanted_book[enchantments=unbreaking=2]
    - enchanted_book[enchantments=unbreaking=3]
    - enchanted_book[enchantments=curse_of_vanishing=1]
    - enchanted_book[enchantments=aqua_affinity=1]
    - enchanted_book[enchantments=blast_protection=1]
    - enchanted_book[enchantments=blast_protection=2]
    - enchanted_book[enchantments=blast_protection=3]
    - enchanted_book[enchantments=blast_protection=4]
    - enchanted_book[enchantments=curse_of_binding=1]
    - enchanted_book[enchantments=depth_strider=1]
    - enchanted_book[enchantments=depth_strider=2]
    - enchanted_book[enchantments=depth_strider=3]
    - enchanted_book[enchantments=feather_falling=1]
    - enchanted_book[enchantments=feather_falling=2]
    - enchanted_book[enchantments=feather_falling=3]
    - enchanted_book[enchantments=feather_falling=4]
    - enchanted_book[enchantments=protection_fire=1]
    - enchanted_book[enchantments=protection_fire=2]
    - enchanted_book[enchantments=protection_fire=3]
    - enchanted_book[enchantments=protection_fire=4]
    - enchanted_book[enchantments=frost_walker=1]
    - enchanted_book[enchantments=frost_walker=2]
    - enchanted_book[enchantments=projectile_protection=1]
    - enchanted_book[enchantments=projectile_protection=2]
    - enchanted_book[enchantments=projectile_protection=3]
    - enchanted_book[enchantments=projectile_protection=4]
    - enchanted_book[enchantments=protection=1]
    - enchanted_book[enchantments=protection=2]
    - enchanted_book[enchantments=protection=3]
    - enchanted_book[enchantments=protection=4]
    - enchanted_book[enchantments=respiration=1]
    - enchanted_book[enchantments=respiration=2]
    - enchanted_book[enchantments=respiration=3]
    - enchanted_book[enchantments=soul_speed=1]
    - enchanted_book[enchantments=soul_speed=2]
    - enchanted_book[enchantments=soul_speed=3]
    - enchanted_book[enchantments=thorns=1]
    - enchanted_book[enchantments=thorns=2]
    - enchanted_book[enchantments=thorns=3]
    - enchanted_book[enchantments=bane_of_arthropods=1]
    - enchanted_book[enchantments=bane_of_arthropods=2]
    - enchanted_book[enchantments=bane_of_arthropods=3]
    - enchanted_book[enchantments=bane_of_arthropods=4]
    - enchanted_book[enchantments=bane_of_arthropods=5]
    - enchanted_book[enchantments=efficiency=1]
    - enchanted_book[enchantments=efficiency=2]
    - enchanted_book[enchantments=efficiency=3]
    - enchanted_book[enchantments=efficiency=4]
    - enchanted_book[enchantments=efficiency=5]
    - enchanted_book[enchantments=fire_aspect=1]
    - enchanted_book[enchantments=fire_aspect=2]
    - enchanted_book[enchantments=looting=1]
    - enchanted_book[enchantments=looting=2]
    - enchanted_book[enchantments=looting=3]
    - enchanted_book[enchantments=impaling=1]
    - enchanted_book[enchantments=impaling=2]
    - enchanted_book[enchantments=impaling=3]
    - enchanted_book[enchantments=impaling=4]
    - enchanted_book[enchantments=impaling=5]
    - enchanted_book[enchantments=knockback=1]
    - enchanted_book[enchantments=knockback=2]
    - enchanted_book[enchantments=knockback=3]
    - enchanted_book[enchantments=sharpness=1]
    - enchanted_book[enchantments=sharpness=2]
    - enchanted_book[enchantments=sharpness=3]
    - enchanted_book[enchantments=sharpness=4]
    - enchanted_book[enchantments=sharpness=5]
    - enchanted_book[enchantments=smite=1]
    - enchanted_book[enchantments=smite=2]
    - enchanted_book[enchantments=smite=3]
    - enchanted_book[enchantments=smite=4]
    - enchanted_book[enchantments=smite=5]
    - enchanted_book[enchantments=sweeping_edge=1]
    - enchanted_book[enchantments=sweeping_edge=2]
    - enchanted_book[enchantments=sweeping_edge=3]
    - enchanted_book[enchantments=channeling=1]
    - enchanted_book[enchantments=flame=1]
    - enchanted_book[enchantments=impaling=1]
    - enchanted_book[enchantments=impaling=2]
    - enchanted_book[enchantments=impaling=3]
    - enchanted_book[enchantments=impaling=4]
    - enchanted_book[enchantments=impaling=5]
    - enchanted_book[enchantments=infinity=1]
    - enchanted_book[enchantments=loyalty=1]
    - enchanted_book[enchantments=loyalty=2]
    - enchanted_book[enchantments=loyalty=3]
    - enchanted_book[enchantments=riptide=1]
    - enchanted_book[enchantments=riptide=2]
    - enchanted_book[enchantments=riptide=3]
    - enchanted_book[enchantments=multishot=1]
    - enchanted_book[enchantments=piercing=1]
    - enchanted_book[enchantments=piercing=2]
    - enchanted_book[enchantments=piercing=3]
    - enchanted_book[enchantments=piercing=4]
    - enchanted_book[enchantments=power=1]
    - enchanted_book[enchantments=power=2]
    - enchanted_book[enchantments=power=3]
    - enchanted_book[enchantments=power=4]
    - enchanted_book[enchantments=power=5]
    - enchanted_book[enchantments=punch=1]
    - enchanted_book[enchantments=punch=2]
    - enchanted_book[enchantments=quick_charge=1]
    - enchanted_book[enchantments=quick_charge=2]
    - enchanted_book[enchantments=quick_charge=3]
    - enchanted_book[enchantments=fortune=1]
    - enchanted_book[enchantments=fortune=2]
    - enchanted_book[enchantments=fortune=3]
    - enchanted_book[enchantments=luck_of_the_sea=1]
    - enchanted_book[enchantments=luck_of_the_sea=2]
    - enchanted_book[enchantments=luck_of_the_sea=3]
    - enchanted_book[enchantments=lure=1]
    - enchanted_book[enchantments=lure=2]
    - enchanted_book[enchantments=lure=3]
    - enchanted_book[enchantments=lure=4]
    - enchanted_book[enchantments=silk_touch=1]
    - enchanted_book[enchantments=replenish=1]
    - enchanted_book[enchantments=ultimate_tree_feller=1]
    - enchanted_book[enchantments=ultimate_tree_feller=2]
    - enchanted_book[enchantments=ultimate_tree_feller=3]
    - enchanted_book[enchantments=ultimate_tree_feller=4]
    - enchanted_book[enchantments=ultimate_tree_feller=5]
    - enchanted_book[enchantments=small_tree_feller=1]
    - enchanted_book[enchantments=small_tree_feller=2]
    - enchanted_book[enchantments=small_tree_feller=3]
    - enchanted_book[enchantments=small_tree_feller=4]
    - enchanted_book[enchantments=small_tree_feller=5]
    - enchanted_book[enchantments=high_tier_vein=1]
    - enchanted_book[enchantments=high_tier_vein=2]
    - enchanted_book[enchantments=high_tier_vein=3]
    - enchanted_book[enchantments=high_tier_vein=4]
    - enchanted_book[enchantments=high_tier_vein=5]
    - enchanted_book[enchantments=low_tier_vein=1]
    - enchanted_book[enchantments=low_tier_vein=2]
    - enchanted_book[enchantments=low_tier_vein=3]
    - enchanted_book[enchantments=low_tier_vein=4]
    - enchanted_book[enchantments=low_tier_vein=5]
    - enchanted_book[enchantments=ultimate_vein=1]
    - enchanted_book[enchantments=ultimate_vein=2]
    - enchanted_book[enchantments=ultimate_vein=3]
    - enchanted_book[enchantments=ultimate_vein=4]
    - enchanted_book[enchantments=ultimate_vein=5]
    - enchanted_book[enchantments=medium_tree_feller=1]
    - enchanted_book[enchantments=medium_tree_feller=2]
    - enchanted_book[enchantments=medium_tree_feller=3]
    - enchanted_book[enchantments=medium_tree_feller=4]
    - enchanted_book[enchantments=medium_tree_feller=5]
    - enchanted_book[enchantments=big_tree_feller=1]
    - enchanted_book[enchantments=big_tree_feller=2]
    - enchanted_book[enchantments=big_tree_feller=3]
    - enchanted_book[enchantments=big_tree_feller=4]
    - enchanted_book[enchantments=big_tree_feller=5]