CompressedGranite_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Compressed Granite
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: Blank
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
      skull_skin: Blank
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
