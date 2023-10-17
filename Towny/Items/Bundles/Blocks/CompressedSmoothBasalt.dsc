CompressedSmooth_Basalt_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Smooth Basalt
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODRhZGRmYzcyMzgwNWFiMzYyOGJmYjU4MWRmYjkxZWJkYTAyNTY1YmRiMDZlNmY5YTFkNTFiMzg2NDU5M2I5YSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Smooth_Basalt|Smooth_Basalt|Smooth_Basalt
            - Smooth_Basalt|Smooth_Basalt|Smooth_Basalt
            - Smooth_Basalt|Smooth_Basalt|Smooth_Basalt

CompressedSmooth_Basalt_Uncraft:
    type: item
    debug: false
    material: Smooth_Basalt
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedSmooth_Basalt_Item
            output_quantity: 9