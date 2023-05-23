EcoPets_PreventEdit:
    type: world
    debug: false
    events:
        on player right clicks armor_stand:
        - determine cancelled if:<context.entity.equipment_map.get[helmet].skull_skin.after_last[<&pipe>].equals[eco]>