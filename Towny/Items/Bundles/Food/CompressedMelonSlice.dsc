CompressedMelonSlice_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Melon Slice
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvM2E2YWE0MGRiNzQxYTZjYmVkYjExOWEzZTVjYmE4YTg3ZjdlYzhmNzRkMjY4YWQ4MjgyYTQ2ZTVlMDU0ZmNiOSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Melon_Slice|Melon_Slice
            - Melon_Slice|Melon_Slice

CompressedMelonSlice_Uncraft:
    type: item
    debug: false
    material: Melon_Slice
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedMelonSlice_Item
            output_quantity: 9