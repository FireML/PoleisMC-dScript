CompressedTerracotta_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Terracotta
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYWYyMDFkZDc1MzkxODM3NzY2NzE1ZjFkMWY0MDFhZjFkMzU3MDAwMjJlNjk4OGE2MDFiMGVlZWIzNGY0ZjFmYiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Terracotta|Terracotta|Terracotta
            - Terracotta|Terracotta|Terracotta
            - Terracotta|Terracotta|Terracotta

CompressedTerracotta_Uncraft:
    type: item
    debug: false
    material: Terracotta
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedTerracotta_Item
            output_quantity: 9