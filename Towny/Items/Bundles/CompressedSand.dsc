CompressedSand_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Compressed Sand
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNGY0OTNkZDgwNjUzM2Q5ZDIwZTg0OTUzOTU0MzY1ZjRkMzY5NzA5Y2ViYzlkZGVmMDIyZDFmZDQwZDg2YTY4ZiJ9fX0====
    recipes:
        1:
            type: shaped
            input:
            - Sand|Sand|Sand
            - Sand|Sand|Sand
            - Sand|Sand|Sand

CompressedSand_Uncraft:
    type: item
    debug: false
    material: Sand
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedSand_Item
            output_quantity: 9
