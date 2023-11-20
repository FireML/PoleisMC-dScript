CompressedCookedRabbit_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Cooked Rabbit
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYWJhZTllZGM2YThjYjBjYTI4ZGZmZjQzNWZlNWFjNDRjY2QwNjgxMGQ1Njg1Yzk5Mzg0MDhiMTI0ZjM3ODgxOSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Cooked_Rabbit|Cooked_Rabbit|Cooked_Rabbit
            - Cooked_Rabbit|Cooked_Rabbit|Cooked_Rabbit
            - Cooked_Rabbit|Cooked_Rabbit|Cooked_Rabbit

CompressedCookedRabbit_Uncraft:
    type: item
    debug: false
    material: Cooked_Rabbit
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedCookedRabbit_Item
            output_quantity: 9