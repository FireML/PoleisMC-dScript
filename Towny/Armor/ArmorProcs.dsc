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
