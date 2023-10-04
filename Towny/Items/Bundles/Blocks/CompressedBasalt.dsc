CompressedBasalt_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Basalt
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYWI4MDAwNDVhOWY1M2MxMjY5M2FiYzkwZDY1YmU1MTY3NGI3YjZiYTRjMDNjNmU3ZGI3NTI0OTg0ODQ0MmE4YyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Basalt|Basalt|Basalt
            - Basalt|Basalt|Basalt
            - Basalt|Basalt|Basalt

CompressedBasalt_Uncraft:
    type: item
    debug: false
    material: Basalt
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedBasalt_Item
            output_quantity: 9