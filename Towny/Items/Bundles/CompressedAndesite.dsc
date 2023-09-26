CompressedAndesite_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Compressed Andesite
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: Blank
    recipes:
        1:
            type: shaped
            input:
            - Andesite|Andesite|Andesite
            - Andesite|Andesite|Andesite
            - Andesite|Andesite|Andesite

CompressedAndesite_Uncraft:
    type: item
    debug: false
    material: Andesite
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedAndesite_Item
            output_quantity: 9

DoubleCompressedAndesite_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Double Compressed Andesite
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: Blank
    recipes:
        1:
            type: shaped
            input:
            - CompressedAndesite_Item|CompressedAndesite_Item|CompressedAndesite_Item
            - CompressedAndesite_Item|CompressedAndesite_Item|CompressedAndesite_Item
            - CompressedAndesite_Item|CompressedAndesite_Item|CompressedAndesite_Item

DoubleCompressedAndesite_Uncraft:
    type: item
    debug: false
    material: CompressedAndesite_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: DoubleCompressedAndesite_Item
            output_quantity: 9
