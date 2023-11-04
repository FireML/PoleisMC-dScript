CompressedPumpkinPie_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Pumpkin Pie
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNmFhMWEwMzdjMjc3OTZhOWI2OWYyMTRlMWJiZDhiNjQ2NDUwZWQxZWQ4ZTI5MzFjODg3MzJjNDE4NWRmMDczNyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Pumpkin_Pie|Pumpkin_Pie|Pumpkin_Pie
            - Pumpkin_Pie|Pumpkin_Pie|Pumpkin_Pie
            - Pumpkin_Pie|Pumpkin_Pie|Pumpkin_Pie

CompressedPumpkinPie_Uncraft:
    type: item
    debug: false
    material: Pumpkin_Pie
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedPumpkinPie_Item
            output_quantity: 9
