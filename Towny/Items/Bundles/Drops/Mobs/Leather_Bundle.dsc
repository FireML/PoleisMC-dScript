CompressedLeather_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Leather
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZDBkZDU5NzA3NWYzMmZhMzQyYzFiODA3OTE3MTI5NTEyZDljNzZjMzI4YzY2N2JlOTQwZmUxM2ZhYTJiNTMxMSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Leather|Leather|Leather
            - Leather|Leather|Leather
            - Leather|Leather|Leather

CompressedLeather_Uncraft:
    type: item
    debug: false
    material: Leather
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedLeather_Item
            output_quantity: 9