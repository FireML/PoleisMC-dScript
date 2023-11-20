CompressedFeather_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Feather
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzZmMzNiMjk3YTk4MWI1MjdiZWMzOTMxNjg0MDFkOGEyZWNhZGViOWYxNjAzYmE1ZTI3NmY0MmQ2NDQ3NTExNiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Feather|Feather|Feather
            - Feather|Feather|Feather
            - Feather|Feather|Feather

CompressedFeather_Uncraft:
    type: item
    debug: false
    material: Feather
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedFeather_Item
            output_quantity: 9