CompressedCookedPorkchop_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Cooked Porkchop
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvY2JiZGFjOTk1MjgzODUzZmM5ZWMyYTE1MmIzY2RjNTBkZTBjMDUyMmIzM2FhOTA4Zjk2MTY3NDg5MDc2YjdjNSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - cooked_porkchop|cooked_porkchop|cooked_porkchop
            - cooked_porkchop|cooked_porkchop|cooked_porkchop
            - cooked_porkchop|cooked_porkchop|cooked_porkchop

CompressedCookedPorkchop_Uncraft:
    type: item
    debug: false
    material: cooked_porkchop
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedCookedPorkchop_Item
            output_quantity: 9