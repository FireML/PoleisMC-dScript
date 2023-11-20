CompressedCookedMutton_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Cooked Mutton
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNTEzZmRjZjdhNmUyNTU4MGQxYTA0NGI1N2U4NDNlMzE3NGEwY2E1YTlmYmRlMzYxMDU4YzhkMGY0ZmRmNjQ3NCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Cooked_Mutton|Cooked_Mutton|Cooked_Mutton
            - Cooked_Mutton|Cooked_Mutton|Cooked_Mutton
            - Cooked_Mutton|Cooked_Mutton|Cooked_Mutton

CompressedCookedMutton_Uncraft:
    type: item
    debug: false
    material: Cooked_Mutton
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedCookedMutton_Item
            output_quantity: 9
