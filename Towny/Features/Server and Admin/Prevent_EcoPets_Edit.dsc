Prevent_EcoPets_Edit:
    type: world
    debug: false
    events:
        on player right clicks armor_stand:
        - determine cancelled if:<context.entity.equipment.head.skull_skin.contains[eco]>