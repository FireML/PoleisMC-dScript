CrashPrevention_Handler:
    type: world
    debug: false
    events:
        on item spawns:
        - if <context.item.material> != <material[armor_stand]> && <context.item.material> != <material[item_frame]> && <context.item.material> != <material[glow_item_frame]>:
            - determine cancelled
        on entity spawns:
        - if <context.entity.entity_type> != armor_stand && <context.entity.entity_type> != item_frame && <context.entity.entity_type> != glow_item_frame:
            - determine cancelled
        on player right clicks block with:*minecart:
        - determine cancelled
        on block dispenses *minecart:
        - determine cancelled
        on player dies:
        - determine cancelled
        on player potion effects added:
        - stop if:<context.effect_type.equals[NIGHT_VISION]>
        - determine cancelled