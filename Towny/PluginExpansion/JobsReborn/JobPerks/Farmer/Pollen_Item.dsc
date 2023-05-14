Farmer_Pollen_Item:
    type: item
    debug: false
    material: bone_meal
    display name: <&a>Pollen
    lore:
    - <&d>Can instantly grow a 3x3 area of crops
    flags:
      permission: poleis.jobperk.farmer.0
    recipes:
        1:
            type: shaped
            output_quantity: 3
            input:
            - bone_block|bone_meal|bone_block
            - bone_meal|bone_block|bone_meal
            - bone_block|bone_meal|bone_block

Farmer_Pollen_Handler:
    type: world
    debug: false
    events:
        on player right clicks vanilla_tagged:crops with:Farmer_Pollen_Item using:hand:
        - ratelimit <player> 1t
        - stop if:<context.location.material.age.equals[<context.location.material.maximum_age>]>
        - take slot:hand quantity:1
        - foreach <context.location.center.find_blocks.within[2].filter[material.advanced_matches[vanilla_tagged:crops]]> as:crop:
            - adjustblock <[crop]> age:<[crop].material.maximum_age>
            - playeffect effect:happy_villager at:<[crop].center>
        on player right clicks vanilla_tagged:crops with:Farmer_Pollen_Item using:off_hand:
        - ratelimit <player> 1t
        - stop if:<context.location.material.age.equals[<context.location.material.maximum_age>]>
        - take slot:offhand quantity:1
        - foreach <context.location.center.find_blocks.within[2].filter[material.advanced_matches[vanilla_tagged:crops]]> as:crop:
            - adjustblock <[crop]> age:<[crop].material.maximum_age>
            - playeffect effect:happy_villager at:<[crop].center>