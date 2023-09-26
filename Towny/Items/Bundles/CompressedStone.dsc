CompressedStone_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Compressed Stone
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDEyNjk1ODRmNjI5MjI3NzEzMTA3YjRlMGEwMmRkNjVkZGZlNzgwZTdjNzExOGNiMWVjMjI3NWM1MTRjYzk1ZCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Stone|Stone|Stone
            - Stone|Stone|Stone
            - Stone|Stone|Stone

CompressedStone_Uncraft:
    type: item
    debug: false
    material: Stone
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedStone_Item
            output_quantity: 9

DoubleCompressedStone_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Double Compressed Stone
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNTdmOTk5NzE2MDFlZTc3NjY2YzA1OTIzZjM0MWE4OWNlYmExMzU3NTMyMjc5ZTM5MjZhZWE3OWY1NWQyNjNhMCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - DoubleCompressedStone_Item|DoubleCompressedStone_Item|DoubleCompressedStone_Item
            - DoubleCompressedStone_Item|DoubleCompressedStone_Item|DoubleCompressedStone_Item
            - DoubleCompressedStone_Item|DoubleCompressedStone_Item|DoubleCompressedStone_Item

DoubleCompressedStone_Uncraft:
    type: item
    debug: false
    material: DoubleCompressedStone_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: DoubleCompressedStone_Item
            output_quantity: 9

TripleCompressedStone_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Tripple Compressed Stone
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOWUyYjA5MjRhYTJiNDI0ZTBmZjY2MTZhOTNjOGVmNDg3MDU3NzQ1YWYxYWE1Y2QyMjNjNTQxZWJkM2E2ODhhMyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - DoubleCompressedStone_Item|DoubleCompressedStone_Item|DoubleCompressedStone_Item
            - DoubleCompressedStone_Item|DoubleCompressedStone_Item|DoubleCompressedStone_Item
            - DoubleCompressedStone_Item|DoubleCompressedStone_Item|DoubleCompressedStone_Item

TripleCompressedStone_Uncraft:
    type: item
    debug: false
    material: DoubleCompressedStone_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: TripleCompressedStone_Item
            output_quantity: 9
