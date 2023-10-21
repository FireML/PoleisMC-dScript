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