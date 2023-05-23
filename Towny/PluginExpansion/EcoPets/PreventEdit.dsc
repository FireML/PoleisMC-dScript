EcoPets_PreventEdit:
    type: world
    debug: false
    events:
        on player right clicks armor_stand:
        - determine cancelled if:<context.entity.equipment_map.get[head].skull_skin.contains[eco].if_null[false]>