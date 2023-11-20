CompressedCookedCod_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Cooked Cod
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYzVjYzc3ODE5Yzk5M2MxOTZjM2E1NzhkZGNlMGVmNmIyMGVhMTc1ZDk5ZTYxNTRmNmI1NTRjMTFiODRmZDU0MiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Cooked_Cod|Cooked_Cod|Cooked_Cod
            - Cooked_Cod|Cooked_Cod|Cooked_Cod
            - Cooked_Cod|Cooked_Cod|Cooked_Cod

CompressedCookedCod_Uncraft:
    type: item
    debug: false
    material: Cooked_Cod
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedCookedCod_Item
            output_quantity: 9