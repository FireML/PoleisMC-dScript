RedstoneTier_Shard_Handler:
    type: world
    debug: false
    events:
        on player right clicks item in inventory with:RedstoneTier_Shard_Item:
        - determine passively cancelled
        - define TriggerItem <context.item>
        - define InventorySlot <context.slot>
        - if <[TriggerItem].flag[tier].if_null[]> != Lapis:
          - narrate "<proc[servername]> <&c>The <&color[#FF5555]>Redstone Shard <&c>can only be used on <&color[#5555FF]>Tier: Lapis<&c> armor!"
          - stop
        - take cursoritem quantity:1
        - inventory flag slot:<[InventorySlot]> tier:Redstone
        - if <[TriggerItem].flag[set].if_null[]> == Voting || <[TriggerItem].flag[set].if_null[]> == Philosopher:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#FF5555]>Tier: Redstone].at[8]>
        - if <[TriggerItem].flag[set].if_null[]> == Mortal:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#FF5555]>Tier: Redstone].at[7]>
        - if <[TriggerItem].flag[set].if_null[]> == Seer:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#FF5555]>Tier: Redstone].at[9]>
        - if <[TriggerItem].flag[set].if_null[]> == Deity || <[TriggerItem].flag[set].if_null[]> == Beekeeper || <[TriggerItem].flag[set].if_null[]> == Ender:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#FF5555]>Tier: Redstone].at[10]>
        - narrate "<proc[servername]> <&color[#87CEEB]>Your <[TriggerItem].flag[set].if_null[UnknownSet]> <[TriggerItem].flag[armorpiece].if_null[UnknownPiece]> has been upgraded to <&color[#FF5555]>Redstone<&color[#87CEEB]>!"
        - foreach <[TriggerItem].enchantment_map> key:Enchant as:val:
          - if <[Enchant]> == aqua_affinity && <[val].if_null[0]> < 3:
            - flag <[TriggerItem]> aqua_affinity expire:5s
          - if <[Enchant]> == blast_protection && <[val].if_null[0]> < 3:
            - flag <[TriggerItem]> blast_protection expire:5s
          - if <[Enchant]> == fire_protection && <[val].if_null[0]> < 3:
            - flag <[TriggerItem]> fire_protection expire:5s
          - if <[Enchant]> == projectile_protection && <[val].if_null[0]> < 3:
            - flag <[TriggerItem]> projectile_protection expire:5s
          - if <[Enchant]> == protection && <[val].if_null[0]> < 3:
            - flag <[TriggerItem]> protection expire:5s
        - if <[TriggerItem].has_flag[blast_protection].if_null[]> || <[TriggerItem].enchantment_map.contains[blast_protection].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:blast_protection=3
        - if <[TriggerItem].has_flag[fire_protection].if_null[]> || <[TriggerItem].enchantment_map.contains[fire_protection].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:fire_protection=3
        - if <[TriggerItem].has_flag[projectile_protection].if_null[]> || <[TriggerItem].enchantment_map.contains[projectile_protection].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:projectile_protection=3
        - if <[TriggerItem].has_flag[protection].if_null[]> || <[TriggerItem].enchantment_map.contains[protection].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:protection=3
        - if <[TriggerItem].has_flag[thorns].if_null[]> || <[TriggerItem].enchantment_map.contains[thorns].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:thorns=3
        - if <[TriggerItem].has_flag[unbreaking].if_null[]> || <[TriggerItem].enchantment_map.contains[unbreaking].if_null[].not>:
          - inventory adjust slot:<[InventorySlot]> enchantments:unbreaking=3
    ## Head ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Helmet:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_armor=<list[<map[operation=ADD_NUMBER;amount=1;slot=head]>]>].
          - adjust <[TriggerItem]> max_uses:514
    ## Chest ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Chestplate || <[TriggerItem].flag[armorpiece].if_null[]> == Elytra:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_armor=<list[<map[operation=ADD_NUMBER;amount=1;slot=chest]>]>]
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Chestplate:
          - adjust <[TriggerItem]> max_uses:748
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Elytra:
          - adjust <[TriggerItem]> max_uses:504
    ## Legs ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Leggings:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_armor=<list[<map[operation=ADD_NUMBER;amount=1;slot=legs]>]>]
          - adjust <[TriggerItem]> max_uses:701
    ## Feet ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Boots:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_armor=<list[<map[operation=ADD_NUMBER;amount=1;slot=feet]>]>]
          - adjust <[TriggerItem]> max_uses:608