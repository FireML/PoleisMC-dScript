CompressedDarkOakLog_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Dark Oak Log
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYzI2NDE4ZjMwMDgxNjQxNzk4NDgzM2YyYjI3YjNhNzU2NTA5N2I2MmE1NmFlNjg3YzY0YTRmNTdhYWRiZWIyIn19fQ==
    recipes:
        1:
            type: shaped
            input:
            - Dark_Oak_Log|Dark_Oak_Log|Dark_Oak_Log
            - Dark_Oak_Log|Dark_Oak_Log|Dark_Oak_Log
            - Dark_Oak_Log|Dark_Oak_Log|Dark_Oak_Log

CompressedDarkOakLogBlock_Uncraft:
    type: item
    debug: false
    material: Dark_Oak_Log
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedDark_Oak_Log_Item
            output_quantity: 9