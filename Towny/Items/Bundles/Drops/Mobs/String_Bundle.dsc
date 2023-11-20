CompressedString_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed String
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNTI5YmRkNGMwM2FmOWMwY2YyYjFmOTQ4OTNiYTNjNTNlNzFlNDY4Mzg5ZmViMTQ3YzFiZjg2ODMyYjhmZWQyNiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - String|String|String
            - String|String|String
            - String|String|String

CompressedString_Uncraft:
    type: item
    debug: false
    material: String
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedString_Item
            output_quantity: 9