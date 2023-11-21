HasFullArmorSet_Proc:
    type: procedure
    debug: false
    definitions: __player|set
    script:
    - determine false if:<player.exists.not>
    - determine false if:<[set].exists.not>
    - if <player.inventory.slot[helmet].flag[set].if_null[null].equals[<[set]>]> && <player.inventory.slot[chestplate].flag[set].if_null[null].equals[<[set]>]> && <player.inventory.slot[leggings].flag[set].if_null[null].equals[<[set]>]> && <player.inventory.slot[boots].flag[set].if_null[null].equals[<[set]>]>:
        - determine true
    - determine false

HasFullArmorTier_Proc:
    type: procedure
    debug: false
    definitions: __player|tier
    script:
    - determine false if:<player.exists.not>
    - determine false if:<[tier].exists.not>
    - if <player.inventory.slot[helmet].flag[tier].if_null[null].equals[<[tier]>]> && <player.inventory.slot[chestplate].flag[tier].if_null[null].equals[<[tier]>]> && <player.inventory.slot[leggings].flag[tier].if_null[null].equals[<[tier]>]> && <player.inventory.slot[boots].flag[tier].if_null[null].equals[<[tier]>]>:
        - determine true
    - determine false

HasArmorTierBonus_Proc:
    type: procedure
    debug: false
    definitions: __player|requiredTier
    script:
    - determine false if:<player.exists.not>
    - determine false if:<[requiredTier].exists.not>
    - define check 0
    - foreach <player.equipment_map.values> as:item:
        - define check:++ if:<proc[itemhastier_proc].context[<[item]>|<[requiredTier]>]>
    - if <[check]> >= 4:
        - determine true
    - else:
        - determine false

ItemHasTier_Proc:
    type: procedure
    debug: false
    definitions: item|tier
    script:
    - determine false if:<[item].exists.not>
    - determine false if:<[tier].exists.not>
    - define tierList <script[tiervalues_data].data_key[tiers]>
    # If tier list up to the required tier contains the flag, return true
    - define find <[tierList].find[<[item].flag[tier].if_null[]>]>
    - if <[find]> != -1 && <[tierList].first[<[find]>].contains[<[tier]>]>:
        - determine true
    # If not, return false
    - else:
        - determine false

## List of all Armor Tiers
## Write these in order!!!
## Lowest Tier first
TierValues_Data:
    type: data
    debug: false
    tiers:
    - Copper
    - Gold
    - Lapis
    - Redstone
    - Iron
    - Diamond
    - Emerald

## List of all Armor Sets
## Any order is fine
ArmorSets_Data:
    type: data
    sets:
    - Voting
    - Mortal
    - Philosopher
    - Seer
    - Deity
    - Ender
    - Beekeeper
