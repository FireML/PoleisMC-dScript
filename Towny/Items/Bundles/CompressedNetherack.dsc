CompressedNetherrack_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Compressed Netherrack
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMWRkMzBlMmZjNWNiMDQ0NjFiYWJjMzk0MjMzODAxODdkMzUyNjUwOWNkNmQ0YzM1YzA0ZjYxNmYzMWIxYjkxZiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Netherrack|Netherrack|Netherrack
            - Netherrack|Netherrack|Netherrack
            - Netherrack|Netherrack|Netherrack

CompressedNetherrack_Uncraft:
    type: item
    debug: false
    material: Netherrack
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedNetherrack_Item
            output_quantity: 9

DoubleCompressedNetherrack_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Double Compressed Netherrack
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOTI5YTliMzQ1YmNjYWIxNzJiYjIxNjMzY2ZjN2MyOGExOTZiMDg5Njk5YzY2YTMzODNjYTY4NjE2OTY2MGNiZiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - CompressedNetherrack_Item|CompressedNetherrack_Item|CompressedNetherrack_Item
            - CompressedNetherrack_Item|CompressedNetherrack_Item|CompressedNetherrack_Item
            - CompressedNetherrack_Item|CompressedNetherrack_Item|CompressedNetherrack_Item

DoubleCompressedNetherrack_Uncraft:
    type: item
    debug: false
    material: CompressedNetherrack_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: DoubleCompressedNetherrack_Item
            output_quantity: 9

TripleCompressedNetherrack_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Triple Compressed Netherrack
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNmY3ZGZmNTM5ZGE3NGMxMmI3ZTFiOGQyYzA3MzQ5OGM0ZThmNzc2ZWEyYzBkM2Y2ZDEyZmUwMmNmNDc1ZTUxMiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - DoubleCompressedNetherrack_Item|DoubleCompressedNetherrack_Item|DoubleCompressedNetherrack_Item|
            - DoubleCompressedNetherrack_Item|DoubleCompressedNetherrack_Item|DoubleCompressedNetherrack_Item|
            - DoubleCompressedNetherrack_Item|DoubleCompressedNetherrack_Item|DoubleCompressedNetherrack_Item|

TripleCompressedNetherrack_Uncraft:
    type: item
    debug: false
    material: TripleCompressedNetherrack_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: TrippleCompressedNetherrack_Item
            output_quantity: 9
