CompressedRedSand_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Red Sand
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDMxYmU3ZmY5OGVlYmJkZmQ5ZWQ4MDcyZWY4ODMyMGQ2ODE1ODc2OWYzYWExOGQ2YzRhNjRkMDQ3NDYxOGU1MiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Red_sand|Red_sand|Red_sand
            - Red_sand|Red_sand|Red_sand
            - Red_sand|Red_sand|Red_sand

CompressedRedSand_Uncraft:
    type: item
    debug: false
    material: Red_sand
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedRedSand_Item
            output_quantity: 9