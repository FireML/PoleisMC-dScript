CompressedGlass_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Glass
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZDUyZWZhZDFiZTg0ZTA4ODliYjJhNTgxYTVlNjY1YWEwNzA2MjIyNjBmYmY2YzFlYjhkOTMxYTEyNjdhNTRiYSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Glass|Glass|Glass
            - Glass|Glass|Glass
            - Glass|Glass|Glass

CompressedGlass_Uncraft:
    type: item
    debug: false
    material: Glass
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedGlass_Item
            output_quantity: 9