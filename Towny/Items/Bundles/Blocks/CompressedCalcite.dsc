CompressedCalcite_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Calcite
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTRhZDBkZGQ1M2ZlMmQzMDk1YmUyMDg1NWFhYTU1M2U5ZWViMGY5ODAxMzRjZjVlMDEyOGRjZjI5MDM3ZmY1NiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Calcite|Calcite|Calcite
            - Calcite|Calcite|Calcite
            - Calcite|Calcite|Calcite

CompressedCalcite_Uncraft:
    type: item
    debug: false
    material: Calcite
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedCalcite_Item
            output_quantity: 9