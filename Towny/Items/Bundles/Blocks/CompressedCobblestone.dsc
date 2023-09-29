CompressedCobblestone_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Cobblestone
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYzJlODg5Mzk2Y2ExYmNlNjlhNmM5MDk3YTljOGJkYjNkOTY3ODk4YmQzNDI4ZWMxOTk4ZTcwMzQ4NzliODgxYyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Cobblestone|Cobblestone|Cobblestone
            - Cobblestone|Cobblestone|Cobblestone
            - Cobblestone|Cobblestone|Cobblestone

CompressedCobblestone_Uncraft:
    type: item
    debug: false
    material: Cobblestone
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedCobblestone_Item
            output_quantity: 9

DoubleCompressedCobblestone_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Double Compressed Cobblestone
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODdhYTE1NGFkMzhjNzc1ZjZlZWVjNGJiN2UxNzA5OTA5NjY1ZWUyOThkNDFkYjkxMDRmYjBhNjBhZDFiNTc0NSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - CompressedCobblestone_Item|CompressedCobblestone_Item|CompressedCobblestone_Item
            - CompressedCobblestone_Item|CompressedCobblestone_Item|CompressedCobblestone_Item
            - CompressedCobblestone_Item|CompressedCobblestone_Item|CompressedCobblestone_Item

DoubleCompressedCobblestone_Uncraft:
    type: item
    debug: false
    material: CompressedCobblestone_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: DoubleCompressedCobblestone_Item
            output_quantity: 9

TripleCompressedCobblestone_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Triple Compressed Cobblestone
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMzdmYmE2YmEwZTE3MDA3YWUxN2NiMWI0OGY0OWMyNmEwMjU2YTdkMmU4ODg0YzNjZjA3YWFlZGUwMjVlYmI3MiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - DoubleCompressedCobblestone_Item|DoubleCompressedCobblestone_Item|DoubleCompressedCobblestone_Item
            - DoubleCompressedCobblestone_Item|DoubleCompressedCobblestone_Item|DoubleCompressedCobblestone_Item
            - DoubleCompressedCobblestone_Item|DoubleCompressedCobblestone_Item|DoubleCompressedCobblestone_Item

TripleCompressedCobblestone_Uncraft:
    type: item
    debug: false
    material: DoubleCompressedCobblestone_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: TripleCompressedCobblestone_Item
            output_quantity: 9
