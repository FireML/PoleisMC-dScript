CompressedBirchLog_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Birch Log
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMmNhMGFkOGY0MTFhYTMxYTY3YmI2ODU1NjliNTZjMzY3NmQ5YjRjMmEzYThjYWQzYWNhM2FhNWViYzU1YmJiZiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Birch_Log|Birch_Log|Birch_Log
            - Birch_Log|Birch_Log|Birch_Log
            - Birch_Log|Birch_Log|Birch_Log

CompressedBirchLogBlock_Uncraft:
    type: item
    debug: false
    material: Birch_Log
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedBirch_Log_Item
            output_quantity: 9