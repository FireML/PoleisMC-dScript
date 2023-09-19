MelonSeedsBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Melon Seeds Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZmI0OWEyY2I5MDczNzk5MzIwMWZlNzJhMWYxYWI3NWM1YzkzYzI4ZjA0N2Y2ODVmZmFkNWFiMjBjN2IwY2FmMCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - melon_seeds|melon_seeds|melon_seeds
            - melon_seeds|melon_seeds|melon_seeds
            - melon_seeds|melon_seeds|melon_seeds

MelonSeedBundle_Uncraft:
    type: item
    debug: false
    material: melon_seeds
    no_id: true
    recipes:
        1:
            type: shapeless
            input: MelonSeedsBundle_Item
            output_quantity: 9
