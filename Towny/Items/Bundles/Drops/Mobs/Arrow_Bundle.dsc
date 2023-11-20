CompressedArrow_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Arrow
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNjgzOTI2NTFhMWE0Y2JiNTk4MmIxM2FjZTA4MjlhNzViOThjMTFlMTNiNjg4NjhmZTM0OWFlYTI0MDE0ZmZiZCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Arrow|Arrow|Arrow
            - Arrow|Arrow|Arrow
            - Arrow|Arrow|Arrow

CompressedArrow_Uncraft:
    type: item
    debug: false
    material: Arrow
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedArrow_Item
            output_quantity: 9