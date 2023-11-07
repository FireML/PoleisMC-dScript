CompressedSpruceLog_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Spruce Log
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNjFiMDM0MGE1NTBmNTYwNjJiYzk3MmI3OWVkODU0NjY1MmE2Mjg3Y2Q1NzUxMGVmOGIzYWU0OTc3MWQ2ZTQwOCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Spruce_Log|Spruce_Log|Spruce_Log
            - Spruce_Log|Spruce_Log|Spruce_Log
            - Spruce_Log|Spruce_Log|Spruce_Log

CompressedSpruceLogBlock_Uncraft:
    type: item
    debug: false
    material: Spruce_Log
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedSpruce_Log_Item
            output_quantity: 9