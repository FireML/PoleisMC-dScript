EmeraldTier_Shard_Handler:
    type: world
    debug: false
    events:
        on player right clicks item in inventory with:EmeraldTier_Shard_Item:
        - determine passively cancelled
        - define TriggerItem <context.item>
        - define InventorySlot <context.slot>
        - if <[TriggerItem].flag[tier].if_null[]> != Diamond:
          - narrate "<proc[servername]> <&c>The <&color[#50C878]>Emerald Shard <&c>can only be used on <&color[#B9F2FF]>Tier: Diamond<&c> armor!"
          - stop
        - take cursoritem quantity:1
        - inventory flag slot:<[InventorySlot]> tier:Emerald
        - if <[TriggerItem].flag[set].if_null[]> == Voting || <[TriggerItem].flag[set].if_null[]> == Philosopher:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#50C878]>Tier: Emerald].at[8]>
        - if <[TriggerItem].flag[set].if_null[]> == Mortal:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#50C878]>Tier: Emerald].at[7]>
        - if <[TriggerItem].flag[set].if_null[]> == Seer:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#50C878]>Tier: Emerald].at[9]>
        - if <[TriggerItem].flag[set].if_null[]> == Deity || <[TriggerItem].flag[set].if_null[]> == Beekeeper || <[TriggerItem].flag[set].if_null[]> == Ender:
          - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#50C878]>Tier: Emerald].at[10]>
        - inventory adjust slot:<[InventorySlot]> remove_attribute_modifiers:generic_max_health
        - narrate "<proc[servername]> <&color[#87CEEB]>Your <[TriggerItem].flag[set].if_null[UnknownSet]> <[TriggerItem].flag[armorpiece].if_null[UnknownPiece]> has been upgraded to <&color[#50C878]>Emerald<&color[#87CEEB]>!"
    ## Head ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Helmet:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_max_health=<list[<map[operation=ADD_NUMBER;amount=3;slot=head]>]>]
    ## Chest ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Chestplate || <[TriggerItem].flag[armorpiece].if_null[]> == Elytra:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_max_health=<list[<map[operation=ADD_NUMBER;amount=3;slot=chest]>]>]
    ## Legs ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Leggings:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_max_health=<list[<map[operation=ADD_NUMBER;amount=3;slot=legs]>]>]
    ## Feet ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Boots:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_max_health=<list[<map[operation=ADD_NUMBER;amount=3;slot=feet]>]>]