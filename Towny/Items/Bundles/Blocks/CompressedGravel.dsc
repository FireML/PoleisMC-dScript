CompressedGravel_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Compressed Gravel
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYzc1NDMxOGEzMzc2ZjQ3MGU0ODFkZmNkNmM4M2E1OWFhNjkwYWQ0YjRkZDc1NzdmZGFkMWMyZWYwOGQ4YWVlNiJ9fX0===
    recipes:
        1:
            type: shaped
            input:
            - Gravel|Gravel|Gravel
            - Gravel|Gravel|Gravel
            - Gravel|Gravel|Gravel

CompressedGravel_Uncraft:
    type: item
    debug: false
    material: Gravel
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedGravel_Item
            output_quantity: 9
