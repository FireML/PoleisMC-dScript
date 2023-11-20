CompressedCookedBeef_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Cooked Beef
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZTFjZmM3YzUzYjdiNzBiNTI2ZmIxNWZkYjJiYjM1NzljZDk3YTg5NTRlNzEyODIwYmFiNmJkM2JjYmJhOWM0In19fQ==
    recipes:
        1:
            type: shaped
            input:
            - Cooked_Beef|Cooked_Beef|Cooked_Beef
            - Cooked_Beef|Cooked_Beef|Cooked_Beef
            - Cooked_Beef|Cooked_Beef|Cooked_Beef

CompressedCookedBeef_Uncraft:
    type: item
    debug: false
    material: Cooked_Beef
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedCookedBeef_Item
            output_quantity: 9