CrashPrevention_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:*minecart:
        - determine cancelled
        on block dispenses *minecart:
        - determine cancelled
        on player dies:
        - determine cancelled
        on player potion effects added:
        - stop if:<context.effect_type.equals[NIGHT_VISION]>
        - determine cancelled