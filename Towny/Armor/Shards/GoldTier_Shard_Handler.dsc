GoldTier_Shard_Handler:
    type: world
    debug: false
    events:
        on player right clicks item in inventory with:GoldTier_Shard_Item:
        - determine passively cancelled
        - define TriggerItem <context.item>
        - define InventorySlot <context.slot>
        - if <[TriggerItem].flag[tier].if_null[]> != Copper:
          - narrate "<proc[servername]> <&c>The <&color[#FFA500]>Gold Shard <&c>can only be used on <&color[#B87333]>Tier: Copper<&c> armor!"
          - stop
        - take cursoritem quantity:1
        - if <[TriggerItem].material> matches chainmail_*:
          - inventory adjust slot:<[InventorySlot]> material:diamond_<[TriggerItem].flag[armorpiece].if_null[UnknownPiece]>
        - inventory flag slot:<[InventorySlot]> tier:Gold
        - if <[TriggerItem].flag[set].if_null[]> == Voting || <[TriggerItem].flag[set].if_null[]> == Philosopher:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#FFA500]>Tier: Gold].at[8]>
        - if <[TriggerItem].flag[set].if_null[]> == Mortal:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#FFA500]>Tier: Gold].at[7]>
        - if <[TriggerItem].flag[set].if_null[]> == Seer:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#FFA500]>Tier: Gold].at[9]>
        - if <[TriggerItem].flag[set].if_null[]> == Deity || <[TriggerItem].flag[set].if_null[]> == Beekeeper || <[TriggerItem].flag[set].if_null[]> == Ender:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#FFA500]>Tier: Gold].at[10]>
        - inventory adjust slot:<[InventorySlot]> remove_attribute_modifiers:generic_attack_speed
        - narrate "<proc[servername]> <&color[#87CEEB]>Your <[TriggerItem].flag[set].if_null[UnknownSet]> <[TriggerItem].flag[armorpiece].if_null[UnknownPiece]> has been upgraded to <&color[#FFA500]>Gold<&color[#87CEEB]>!"
    ## Head ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Helmet:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_knockback_resistance=<list[<map[operation=ADD_NUMBER;amount=0.0425;slot=head]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_speed=<list[<map[operation=ADD_NUMBER;amount=0.25;slot=head]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_damage=<list[<map[operation=ADD_NUMBER;amount=0.08;slot=head]>]>]
    ## Chest ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Chestplate || <[TriggerItem].flag[armorpiece].if_null[]> == Elytra:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_knockback_resistance=<list[<map[operation=ADD_NUMBER;amount=0.0425;slot=chest]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_speed=<list[<map[operation=ADD_NUMBER;amount=0.25;slot=chest]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_damage=<list[<map[operation=ADD_NUMBER;amount=0.08;slot=chest]>]>]
    ## Legs ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Leggings:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_knockback_resistance=<list[<map[operation=ADD_NUMBER;amount=0.0425;slot=legs]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_speed=<list[<map[operation=ADD_NUMBER;amount=0.25;slot=legs]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_damage=<list[<map[operation=ADD_NUMBER;amount=0.08;slot=legs]>]>]
    ## Feet ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Boots:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_knockback_resistance=<list[<map[operation=ADD_NUMBER;amount=0.0425;slot=feet]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_speed=<list[<map[operation=ADD_NUMBER;amount=0.25;slot=feet]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_damage=<list[<map[operation=ADD_NUMBER;amount=0.08;slot=feet]>]>]