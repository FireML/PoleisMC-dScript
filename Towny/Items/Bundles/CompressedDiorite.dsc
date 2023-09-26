CompressedDiorite_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Compressed Diorite
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: Blank
    recipes:
        1:
            type: shaped
            input:
            - Diorite|Diorite|Diorite
            - Diorite|Diorite|Diorite
            - Diorite|Diorite|Diorite

CompressedDiorite_Uncraft:
    type: item
    debug: false
    material: Diorite
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedDiorite_Item
            output_quantity: 9

DoubleCompressedDiorite_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Double Compressed Diorite
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: Blank
    recipes:
        1:
            type: shaped
            input:
            - CompressedDiorite_Item|CompressedDiorite_Item|CompressedDiorite_Item
            - CompressedDiorite_Item|CompressedDiorite_Item|CompressedDiorite_Item
            - CompressedDiorite_Item|CompressedDiorite_Item|CompressedDiorite_Item

DoubleCompressedDiorite_Uncraft:
    type: item
    debug: false
    material: CompressedDiorite_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: DoubleCompressedDiorite_Item
            output_quantity: 9
