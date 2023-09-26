CompressedAndesite_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f> Compressed Andesite
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYWRiN2JmMDU5YTYyZDI3YjFlMWUyZjM0Mzk0ZjNmMzhlZDhjZGE0NTQ3MWY2ZjRkNWI0N2MzOTEyZDE4MTEzNSJ9fX0=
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvM2Q1MTJmMzI0ZDgzZTNmODU4YTVlMzk1MTBkMzdkZGE4ZWMzMWUzZmZkZjUxOTM2ZDFlMjNjYmYxMWZiNTY5ZCJ9fX0=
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
