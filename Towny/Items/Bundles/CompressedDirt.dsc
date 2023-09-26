CompressedDirt_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Compressed Dirt
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZDQ5YzJhODE5ZmRkZTQwMWQ4YWFiMjhkM2FlOGRhZWI3NzNjNDdmZGM2NTEyZGY0YWMzOWI5NTM1ZTliZGMwOCJ9fX0==
    recipes:
        1:
            type: shaped
            input:
            - Dirt|Dirt|Dirt
            - Dirt|Dirt|Dirt
            - Dirt|Dirt|Dirt

CompressedDirt_Uncraft:
    type: item
    debug: false
    material: Dirt
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedDirt_Item
            output_quantity: 9
