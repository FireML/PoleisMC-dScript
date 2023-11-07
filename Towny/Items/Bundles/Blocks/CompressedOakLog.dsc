CompressedOakLog_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Oak Log
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDIyZGU5YWFkMDY2MmFjNDNmZjIwOWJiODZhMzBmMDRmYzIyZWJhYjNmOTNlNjcxOWNhYTdhODBiYjM4YThhYiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Oak_Log|Oak_Log|Oak_Log
            - Oak_Log|Oak_Log|Oak_Log
            - Oak_Log|Oak_Log|Oak_Log

CompressedOakLogBlock_Uncraft:
    type: item
    debug: false
    material: Oak_Log
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedOak_Log_Item
            output_quantity: 9