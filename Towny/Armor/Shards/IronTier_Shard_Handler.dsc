IronTier_Shard_Handler:
    type: world
    debug: false
    events:
        on player right clicks item in inventory with:IronTier_Shard_Item:
        - determine passively cancelled
        - define TriggerItem <context.item>
        - define InventorySlot <context.slot>
        - if <[TriggerItem].flag[tier].if_null[]> != Redstone:
          - narrate "<proc[servername]> <&c>The <&color[#A19D94]>Iron Shard <&c>can only be used on <&color[#FF5555]>Tier: Redstone<&c> armor!"
          - stop
        - take cursoritem quantity:1
        - inventory flag slot:<[InventorySlot]> tier:Iron
        - if <[TriggerItem].flag[set].if_null[]> == Voting || <[TriggerItem].flag[set].if_null[]> == Philosopher:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#A19D94]>Tier: Iron].at[8]>
        - if <[TriggerItem].flag[set].if_null[]> == Mortal:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#A19D94]>Tier: Iron].at[7]>
        - if <[TriggerItem].flag[set].if_null[]> == Seer:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#A19D94]>Tier: Iron].at[9]>
        - if <[TriggerItem].flag[set].if_null[]> == Deity || <[TriggerItem].flag[set].if_null[]> == Beekeeper || <[TriggerItem].flag[set].if_null[]> == Ender:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#A19D94]>Tier: Iron].at[10]>
        - inventory adjust slot:<[InventorySlot]> remove_attribute_modifiers:generic_armor_toughness
        - inventory adjust slot:<[InventorySlot]> remove_attribute_modifiers:generic_max_health
        - narrate "<proc[servername]> <&color[#87CEEB]>Your <[TriggerItem].flag[set].if_null[UnknownSet]> <[TriggerItem].flag[armorpiece].if_null[UnknownPiece]> has been upgraded to <&color[#A19D94]>Iron<&color[#87CEEB]>!"
        - foreach <[TriggerItem].enchantment_map> key:Enchant as:val:
          - if <[Enchant]> == blast_protection && <[val].if_null[0]> < 4:
            - flag <[TriggerItem]> blast_protection expire:5s
          - if <[Enchant]> == depth_strider && <[val].if_null[0]> < 3:
            - flag <[TriggerItem]> depth_strider expire:5s
          - if <[Enchant]> == fire_protection && <[val].if_null[0]> < 4:
            - flag <[TriggerItem]> fire_protection expire:5s
          - if <[Enchant]> == projectile_protection && <[val].if_null[0]> < 4:
            - flag <[TriggerItem]> projectile_protection expire:5s
          - if <[Enchant]> == protection && <[val].if_null[0]> < 4:
            - flag <[TriggerItem]> protection expire:5s
          - if <[Enchant]> == respiration && <[val].if_null[0]> < 3:
            - flag <[TriggerItem]> respiration expire:5s
          - if <[Enchant]> == soul_speed && <[val].if_null[0]> < 3:
            - flag <[TriggerItem]> soul_speed expire:5s
          - if <[Enchant]> == swift_sneak && <[val].if_null[0]> < 3:
            - flag <[TriggerItem]> swift_sneak expire:5s
          - if <[Enchant]> == thorns && <[val].if_null[0]> < 3:
            - flag <[TriggerItem]> thorns expire:5s
          - if <[Enchant]> == unbreaking && <[val].if_null[0]> < 3:
            - flag <[TriggerItem]> unbreaking expire:5s
        - if <[TriggerItem].has_flag[blast_protection].if_null[]> || <[TriggerItem].enchantment_map.contains[blast_protection].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:blast_protection=4
        - if <[TriggerItem].has_flag[fire_protection].if_null[]> || <[TriggerItem].enchantment_map.contains[fire_protection].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:fire_protection=4
        - if <[TriggerItem].has_flag[projectile_protection].if_null[]> || <[TriggerItem].enchantment_map.contains[projectile_protection].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:projectile_protection=4
        - if <[TriggerItem].has_flag[protection].if_null[]> || <[TriggerItem].enchantment_map.contains[protection].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:protection=4
        - if <[TriggerItem].has_flag[thorns].if_null[]> || <[TriggerItem].enchantment_map.contains[thorns].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:thorns=3
        - if <[TriggerItem].has_flag[unbreaking].if_null[]> || <[TriggerItem].enchantment_map.contains[unbreaking].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:unbreaking=3
    ## Head ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Helmet:
          - if <[TriggerItem].has_flag[respiration].if_null[]> || <[TriggerItem].enchantment_map.contains[respiration].if_null[].not>:
            - inventory adjust slot:<[InventorySlot]> enchantments:respiration=3
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_max_health=<list[<map[operation=ADD_NUMBER;amount=2;slot=head]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=3;slot=head]>]>]
    ## Chest ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Chestplate || <[TriggerItem].flag[armorpiece].if_null[]> == Elytra:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_max_health=<list[<map[operation=ADD_NUMBER;amount=2;slot=chest]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=3;slot=chest]>]>]
    ## Legs ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Leggings:
          - if <[TriggerItem].has_flag[swift_sneak].if_null[]> || <[TriggerItem].enchantment_map.contains[swift_sneak].if_null[].not>:
            - inventory adjust slot:<[InventorySlot]> enchantments:swift_sneak=3
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_max_health=<list[<map[operation=ADD_NUMBER;amount=2;slot=legs]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=3;slot=legs]>]>]
    ## Feet ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Boots:
          - if <[TriggerItem].has_flag[depth_strider].if_null[]> || <[TriggerItem].enchantment_map.contains[depth_strider].if_null[].not>:
            - inventory adjust slot:<[InventorySlot]> enchantments:depth_strider=3
          - if <[TriggerItem].has_flag[soul_speed].if_null[]> || <[TriggerItem].enchantment_map.contains[soul_speed].if_null[].not>:
            - inventory adjust slot:<[InventorySlot]> enchantments:soul_speed=3
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_max_health=<list[<map[operation=ADD_NUMBER;amount=2;slot=feet]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=3;slot=feet]>]>]