CompressedMangroveLog_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Mangrove Log
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZjU5ZDAzNjBlMjYyNjBkOGNkNmRhYjAwOGY0ZDE3ODg5NmZiY2FjMjI3MjZkNDBlNWEyMjhkNDQ0YWE4Y2QwMSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Mangrove_Log|Mangrove_Log|Mangrove_Log
            - Mangrove_Log|Mangrove_Log|Mangrove_Log
            - Mangrove_Log|Mangrove_Log|Mangrove_Log

CompressedMangroveLog_Uncraft:
    type: item
    debug: false
    material: Mangrove_Log
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedMangrove_Log_Item
            output_quantity: 9