CompressedDiorite_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Compressed Diorite
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYjZlZmY2YjExMDNkNjYyNjM4ZTEwMzBkNDk5Y2MxMDIwNDA5NjAyMzMwM2FkM2FlYmUzNjQ0MTQyYWZmNTBmMCJ9fX0=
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOGM4NjM3YmMwNjI4ZjU3MTBmODViOGQwNjc5Y2MyYzE5YWZlMGUxMDg5YjI0OGI2ZmRiNjdmNjg3YWU4MWRjMiJ9fX0=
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
