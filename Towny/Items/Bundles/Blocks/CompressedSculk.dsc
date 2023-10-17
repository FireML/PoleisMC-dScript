CompressedSculk_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Sculk
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNWRlODUyZWFmZmZlMjdlOTU1ZDZkZjQ5NTNlMWM4MTJlMWJmMTljOThkOGU1OTJhZWY2MzM1NjIxNjI5YTk5ZSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Sculk|Sculk|Sculk
            - Sculk|Sculk|Sculk
            - Sculk|Sculk|Sculk


CompressedSculk_Uncraft:
    type: item
    debug: false
    material: Sculk
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedSculk_Item
            output_quantity: 9