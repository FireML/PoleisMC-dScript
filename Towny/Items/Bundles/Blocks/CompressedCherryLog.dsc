CompressedCherryLog_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Cherry Log
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZGZhODI4NTU1MWQxNmExOGQ2NzI2MGE4OWRiNjBkNTU0NGNjZDFkYzljOGVjZGQyOTdjMzFiNGY5NTQ2YmM0MyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Cherry_Log|Cherry_Log|Cherry_Log
            - Cherry_Log|Cherry_Log|Cherry_Log
            - Cherry_Log|Cherry_Log|Cherry_Log

CompressedCherryLog_Uncraft:
    type: item
    debug: false
    material: Cherry_Log
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedCherry_Log_Item
            output_quantity: 9