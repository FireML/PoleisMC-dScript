EcoPets_PreventEdit:
    type: world
    debug: false
    events:
        on player right clicks armor_stand:
        - if <context.entity.equipment_map.get[helmet].skull_skin.exists> && <context.entity.equipment_map.get[helmet].skull_skin.after_last[|].equals[eco]>:
            - determine cancelled