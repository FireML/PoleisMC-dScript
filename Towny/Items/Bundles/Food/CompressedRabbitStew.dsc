CompressedRabbitStew_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Rabbit Stew
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZGJiOGMzNTk3MmNmNTBiMmExZDgxMDhlZDdhYTg4MzFkNDcyNzc4MDhiY2FhODRlNTI3ZjgxYzkyODRiOTEyOCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Rabbit_Stew|Rabbit_Stew|Rabbit_Stew
            - Rabbit_Stew|Rabbit_Stew|Rabbit_Stew
            - Rabbit_Stew|Rabbit_Stew|Rabbit_Stew

CompressedRabbitStew_Uncraft:
    type: item
    debug: false
    material: Rabbit_Stew
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedRabbitStew_Item
            output_quantity: 9
