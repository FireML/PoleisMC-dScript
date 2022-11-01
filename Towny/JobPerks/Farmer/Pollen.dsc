Farmer_PollenItem:
    type: item
    debug: false
    material: bone_meal
    display name: <&a>Pollen
    lore:
    - <&d>Can instantly grow a 3x3 area of crops

Farmer_PollenHandler:
    type: world
    debug: false
    events:
        on player right clicks vanilla_tagged:crops with:PollenItem:
        - ratelimit <player> 1t
        - take iteminhand
        - foreach <context.location.center.find_blocks.within[2].filter[material.advanced_matches[vanilla_tagged:crops]]> as:crop:
            - adjustblock <[crop]> age:<[crop].material.maximum_age>
            - playeffect effect:happy_villager at:<[crop].center>
