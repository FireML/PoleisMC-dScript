BrownMushroomBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Brown Mushroom Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzA1ZWNjYzFmYjc2ZjYwNGY5OTUxZWM4ODk1MzI2NmI3MGMyMDBjZjU3Nzk0OTk0ZGU4ZTVmMWVjYTg2MjY0MCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - brown_mushroom|brown_mushroom|brown_mushroom
            - brown_mushroom|brown_mushroom|brown_mushroom
            - brown_mushroom|brown_mushroom|brown_mushroom

BrownMushroomBundle_Uncraft:
    type: item
    debug: false
    material: brown_mushroom
    no_id: true
    recipes:
        1:
            type: shapeless
            input: BrownMushroomBundle_Item
            output_quantity: 9
