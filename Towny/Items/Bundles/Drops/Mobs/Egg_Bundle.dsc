CompressedEgg_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Egg
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZjEyNGY0NTg2ZjJhMzQxODE5MTViZTU4NDQxMWY3M2ZjYzYyY2RhMzliNTdkNGU5MzFlNDJlZWIyMTNmNTkifX19
    recipes:
        1:
            type: shaped
            input:
            - Egg|Egg|Egg
            - Egg|Egg|Egg
            - Egg|Egg|Egg

CompressedEgg_Uncraft:
    type: item
    debug: false
    material: Egg
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedEgg_Item
            output_quantity: 9