CopperTier_Shard_Handler:
    type: world
    debug: false
    events:
        on player equips item_flagged:tier=Copper:
        - if <proc[HasFullArmorSet_Proc].flag[set=Voting].not> || <proc[HasFullArmorSet_Proc].flag[set=Mortal].not>  || <proc[HasFullArmorSet_Proc].flag[set=Philosopher].not> || <proc[HasFullArmorSet_Proc].flag[set=Seer].not> || <proc[HasFullArmorSet_Proc].flag[set=Deity].not>:
          - narrate "<proc[servername]> <&c>You must wear a full <&color[#B87333]>Copper Tier <&c>Set to gain the <&color[#87CEEB]>Regen Faster <&c>bonus!"
          - stop
        - cast regeneration duration:infinite hide_particles no_clear
        on player unequips item_flagged:tier=Copper:
        - if <proc[HasFullArmorSet_Proc].flag[set=Voting].not> || <proc[HasFullArmorSet_Proc].flag[set=Mortal].not>  || <proc[HasFullArmorSet_Proc].flag[set=Philosopher].not> || <proc[HasFullArmorSet_Proc].flag[set=Seer].not> || <proc[HasFullArmorSet_Proc].flag[set=Deity].not>:
          - narrate "<proc[servername]> <&c>Your <&color[#87CEEB]>Regen Faster <&c>effect has been removed!"
          - cast regeneration remove
        on player right clicks item in inventory with:CopperTier_Shard_Item:
        - determine passively cancelled
        - define TriggerItem <context.item>
        - define InventorySlot <context.slot>
        - if <[TriggerItem].flag[tier].if_null[]> != None:
          - narrate "<proc[servername]> <&c>The <&color[#B87333]>Copper Shard <&c>can only be used on <&color[#FFA500]>Tier: None<&c> armor!"
          - stop
        - take cursoritem quantity:1
        - if <[TriggerItem].material> matches leather_*:
          - inventory adjust slot:<[InventorySlot]> material:chainmail_<[TriggerItem].flag[armorpiece].if_null[UnknownPiece]>
        - inventory flag slot:<[InventorySlot]> tier:Copper
        - narrate "<proc[servername]> <&color[#87CEEB]>Your <[TriggerItem].flag[set].if_null[UnknownSet]> <[TriggerItem].flag[armorpiece].if_null[UnknownPiece]> is now <&color[#B87333]>Copper"
    ## Helmet ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Helmet:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_knockback_resistance=<list[<map[operation=ADD_NUMBER;amount=0.0425;slot=head]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_speed=<list[<map[operation=ADD_NUMBER;amount=0.17;slot=head]>]>]
          - if <[TriggerItem].flag[set].if_null[]> == Voting:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[8]>
          - if <[TriggerItem].flag[set].if_null[]> == Mortal:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[7]>
          - if <[TriggerItem].flag[set].if_null[]> == Philosopher:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[8]>
          - if <[TriggerItem].flag[set].if_null[]> == Seer:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[9]>
          - if <[TriggerItem].flag[set].if_null[]> == Deity:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[10]>
          - if <[TriggerItem].flag[set].if_null[]> == Beekeeper:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[10]>
          - if <[TriggerItem].flag[set].if_null[]> == Ender:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[10]>
    ## Chestplate ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Chestplate:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_knockback_resistance=<list[<map[operation=ADD_NUMBER;amount=0.0425;slot=chest]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_speed=<list[<map[operation=ADD_NUMBER;amount=0.17;slot=chest]>]>]
          - if <[TriggerItem].flag[set].if_null[]> == Voting:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[8]>
          - if <[TriggerItem].flag[set].if_null[]> == Mortal:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[7]>
          - if <[TriggerItem].flag[set].if_null[]> == Philosopher:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[8]>
          - if <[TriggerItem].flag[set].if_null[]> == Seer:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[9]>
          - if <[TriggerItem].flag[set].if_null[]> == Deity:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[10]>
          - if <[TriggerItem].flag[set].if_null[]> == Beekeeper:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[10]>
          - if <[TriggerItem].flag[set].if_null[]> == Ender:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[10]>
    ## Leggings ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Leggings:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_knockback_resistance=<list[<map[operation=ADD_NUMBER;amount=0.0425;slot=legs]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_speed=<list[<map[operation=ADD_NUMBER;amount=0.17;slot=legs]>]>]
          - if <[TriggerItem].flag[set].if_null[]> == Voting:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[8]>
          - if <[TriggerItem].flag[set].if_null[]> == Mortal:
            - inventory flag slot:<[InventorySlot]> tier:Copper
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[7]>
          - if <[TriggerItem].flag[set].if_null[]> == Philosopher:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[8]>
          - if <[TriggerItem].flag[set].if_null[]> == Seer:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[9]>
          - if <[TriggerItem].flag[set].if_null[]> == Deity:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[10]>
          - if <[TriggerItem].flag[set].if_null[]> == Beekeeper:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[10]>
          - if <[TriggerItem].flag[set].if_null[]> == Ender:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[10]>
    ## Boots ##
        - if <[TriggerItem].flag[armorpiece].if_null[]> == Boots:
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_knockback_resistance=<list[<map[operation=ADD_NUMBER;amount=0.0425;slot=feet]>]>]
          - inventory adjust slot:<[InventorySlot]> add_attribute_modifiers:[generic_attack_speed=<list[<map[operation=ADD_NUMBER;amount=0.17;slot=feet]>]>]
          - if <[TriggerItem].flag[set].if_null[]> == Voting:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[8]>
          - if <[TriggerItem].flag[set].if_null[]> == Mortal:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[7]>
          - if <[TriggerItem].flag[set].if_null[]> == Philosopher:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[8]>
          - if <[TriggerItem].flag[set].if_null[]> == Seer:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[9]>
          - if <[TriggerItem].flag[set].if_null[]> == Deity:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[10]>
          - if <[TriggerItem].flag[set].if_null[]> == Beekeeper:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[10]>
          - if <[TriggerItem].flag[set].if_null[]> == Ender:
            - inventory adjust slot:<[InventorySlot]> lore:<[TriggerItem].lore.set[<&color[#B87333]>Tier: Copper].at[10]>