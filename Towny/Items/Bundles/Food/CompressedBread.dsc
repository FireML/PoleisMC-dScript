CompressedBread_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Bread
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNjMxYjc0Nzk2OWY1YTM1NWE5ZDNhNDYxNmVjN2FjZDgzOTEyNWU4YWMxZWZkNGRmOGExOGY3ZWQ5MTRjNmYxMCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Bread|Bread|Bread
            - Bread|Bread|Bread
            - Bread|Bread|Bread

CompressedBread_Uncraft:
    type: item
    debug: false
    material: Bread
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedBread_Item
            output_quantity: 9