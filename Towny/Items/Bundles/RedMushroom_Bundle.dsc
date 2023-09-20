RedMushroomBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Red Mushroom Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZjhlNWEzYTg1ZjgyZjc3MmIxMGRkZGExZTIxNjU3NmZmMWI5YTk4MzQ0ZTA3NTNiNjhkZGUwNmY3ZjIxNTdmNCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Red_Mushroom|Red_Mushroom|Red_Mushroom
            - Red_Mushroom|Red_Mushroom|Red_Mushroom
            - Red_Mushroom|Red_Mushroom|Red_Mushroom

RedMushroomBundle_Uncraft:
    type: item
    debug: false
    material: Red_Mushroom
    no_id: true
    recipes:
        1:
            type: shapeless
            input: RedMushroomBundle_Item
            output_quantity: 9
