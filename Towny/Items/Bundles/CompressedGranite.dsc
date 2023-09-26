CompressedGranite_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Compressed Granite
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYWViM2IxMmI4MzkwYjg0YmU0YWI5MDhiNTE0YmVhYjdlMGU3ZTQ2MWE3M2EyY2U0ZDRhNjU1YzYyNWJkOTRjIn19fQ==
    recipes:
        1:
            type: shaped
            input:
            - Granite|Granite|Granite
            - Granite|Granite|Granite
            - Granite|Granite|Granite

CompressedGranite_Uncraft:
    type: item
    debug: false
    material: Granite
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedGranite_Item
            output_quantity: 9

DoubleCompressedGranite_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Double Compressed Granite
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzU5NjFjNThjMTg4ZmU2NzQzNTZlNWQ1NmEzNTY2MzU2ZThlZTBlM2YxMDMzNjA2M2MwOGQ4NjVmYjk2ZWYyNiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - CompressedGranite_Item|CompressedGranite_Item|CompressedGranite_Item
            - CompressedGranite_Item|CompressedGranite_Item|CompressedGranite_Item
            - CompressedGranite_Item|CompressedGranite_Item|CompressedGranite_Item

DoubleCompressedGranite_Uncraft:
    type: item
    debug: false
    material: CompressedGranite_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: DoubleCompressedGranite_Item
            output_quantity: 9
