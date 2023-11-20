CompressedSpiderEye_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Spider Eye
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNTI5YmRkNGMwM2FmOWMwY2YyYjFmOTQ4OTNiYTNjNTNlNzFlNDY4Mzg5ZmViMTQ3YzFiZjg2ODMyYjhmZWQyNiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Spider_Eye|Spider_Eye|Spider_Eye
            - Spider_Eye|Spider_Eye|Spider_Eye
            - Spider_Eye|Spider_Eye|Spider_Eye

CompressedSpiderEye_Uncraft:
    type: item
    debug: false
    material: Spider_Eye
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedSpiderEye_Item
            output_quantity: 9