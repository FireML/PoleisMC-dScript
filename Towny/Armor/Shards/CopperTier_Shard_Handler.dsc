CopperTier_Shard_Handler:
    type: world
    debug: false
    events:
        on player right clicks item in inventory with:CopperTier_Shard_Item:
        - determine passively cancelled
        - define TriggerItem <context.item>
        - define InventorySlot <context.slot>
        - if <[TriggerItem].flag[tier].if_null[]> != None || <[TriggerItem].flag[toolweapon].if_null[]>:
          - narrate "<proc[servername]> <&c>The <&color[#B87333]>Copper Shard <&c>can only be used on <&color[#FFA500]>Tier: None<&c> armor!"
          - stop
        - take cursoritem quantity:1
        - if <[TriggerItem].material> matches leather_*:
          - inventory adjust slot:<[InventorySlot]> material:chainmail_<[TriggerItem].flag[armorpiece].if_null[UnknownPiece]>
        - inventory flag slot:<[InventorySlot]> tier:Copper
        - if <[TriggerItem].flag[set].if_null[]> == Voting || <[TriggerItem].flag[set].if_null[]> == Philosopher:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[8]>
        - if <[TriggerItem].flag[set].if_null[]> == Mortal:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[7]>
        - if <[TriggerItem].flag[set].if_null[]> == Seer:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[9]>
        - if <[TriggerItem].flag[set].if_null[]> == Deity || <[TriggerItem].flag[set].if_null[]> == Beekeeper || <[TriggerItem].flag[set].if_null[]> == Ender:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[10]>
        - narrate "<proc[servername]> <&color[#87CEEB]>Your <[TriggerItem].flag[set].if_null[UnknownSet]> <[TriggerItem].flag[armorpiece].if_null[UnknownPiece]> has been upgraded to <&color[#B87333]>Copper<&color[#87CEEB]>!"
        - foreach <[TriggerItem].enchantment_map> key:Enchant as:val:
          - if <[Enchant]> == aqua_affinity && <[val].if_null[0]> < 1:
            - flag <[TriggerItem]> aqua_affinity expire:5s
          - if <[Enchant]> == blast_protection && <[val].if_null[0]> < 1:
            - flag <[TriggerItem]> blast_protection expire:5s
          - if <[Enchant]> == depth_strider && <[val].if_null[0]> < 1:
            - flag <[TriggerItem]> depth_strider expire:5s
          - if <[Enchant]> == fire_protection && <[val].if_null[0]> < 1:
            - flag <[TriggerItem]> fire_protection expire:5s
          - if <[Enchant]> == projectile_protection && <[val].if_null[0]> < 1:
            - flag <[TriggerItem]> projectile_protection expire:5s
          - if <[Enchant]> == protection && <[val].if_null[0]> < 1:
            - flag <[TriggerItem]> protection expire:5s
          - if <[Enchant]> == respiration && <[val].if_null[0]> < 1:
            - flag <[TriggerItem]> respiration expire:5s
          - if <[Enchant]> == soul_speed && <[val].if_null[0]> < 1:
            - flag <[TriggerItem]> soul_speed expire:5s
          - if <[Enchant]> == swift_sneak && <[val].if_null[0]> < 1:
            - flag <[TriggerItem]> swift_sneak expire:5s
          - if <[Enchant]> == thorns && <[val].if_null[0]> < 1:
            - flag <[TriggerItem]> thorns expire:5s
          - if <[Enchant]> == unbreaking && <[val].if_null[0]> < 1:
            - flag <[TriggerItem]> unbreaking expire:5s
        - if <[TriggerItem].has_flag[blast_protection].if_null[]> || <[TriggerItem].enchantment_map.contains[blast_protection].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:blast_protection=1
        - if <[TriggerItem].has_flag[fire_protection].if_null[]> || <[TriggerItem].enchantment_map.contains[fire_protection].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:fire_protection=1
        - if <[TriggerItem].has_flag[projectile_protection].if_null[]> || <[TriggerItem].enchantment_map.contains[projectile_protection].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:projectile_protection=1
        - if <[TriggerItem].has_flag[protection].if_null[]> || <[TriggerItem].enchantment_map.contains[protection].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:protection=1
        - if <[TriggerItem].has_flag[thorns].if_null[]> || <[TriggerItem].enchantment_map.contains[thorns].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:thorns=1
        - if <[TriggerItem].has_flag[unbreaking].if_null[]> || <[TriggerItem].enchantment_map.contains[unbreaking].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:unbreaking=1
    ## Head ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Helmet:
          - if <[TriggerItem].has_flag[aqua_affinity].if_null[]> || <[TriggerItem].enchantment_map.contains[aqua_affinity].if_null[].not>:
            - inventory adjust slot:<[InventorySlot]> enchantments:aqua_affinity=1
          - if <[TriggerItem].has_flag[respiration].if_null[]> || <[TriggerItem].enchantment_map.contains[respiration].if_null[].not>:
            - inventory adjust slot:<[InventorySlot]> enchantments:respiration=1
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_knockback_resistance=<list[<map[operation=ADD_NUMBER;amount=0.0425;slot=head]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_speed=<list[<map[operation=ADD_NUMBER;amount=0.17;slot=head]>]>]
    ## Chest ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Chestplate || <[TriggerItem].flag[armorpiece].if_null[]> == Elytra:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_knockback_resistance=<list[<map[operation=ADD_NUMBER;amount=0.0425;slot=chest]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_speed=<list[<map[operation=ADD_NUMBER;amount=0.17;slot=chest]>]>]
    ## Legs ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Leggings:
          - if <[TriggerItem].has_flag[swift_sneak].if_null[]> || <[TriggerItem].enchantment_map.contains[swift_sneak].if_null[].not>:
            - inventory adjust slot:<[InventorySlot]> enchantments:swift_sneak=1
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_knockback_resistance=<list[<map[operation=ADD_NUMBER;amount=0.0425;slot=legs]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_speed=<list[<map[operation=ADD_NUMBER;amount=0.17;slot=legs]>]>]
    ## Feet ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Boots:
          - if <[TriggerItem].has_flag[depth_strider].if_null[]> || <[TriggerItem].enchantment_map.contains[depth_strider].if_null[].not>:
            - inventory adjust slot:<[InventorySlot]> enchantments:depth_strider=1
          - if <[TriggerItem].has_flag[soul_speed].if_null[]> || <[TriggerItem].enchantment_map.contains[soul_speed].if_null[].not>:
            - inventory adjust slot:<[InventorySlot]> enchantments:soul_speed=1
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_knockback_resistance=<list[<map[operation=ADD_NUMBER;amount=0.0425;slot=feet]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_speed=<list[<map[operation=ADD_NUMBER;amount=0.17;slot=feet]>]>]