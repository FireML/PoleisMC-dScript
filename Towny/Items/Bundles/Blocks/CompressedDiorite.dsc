CompressedDiorite_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Diorite
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTE0YzZlNDFhNzYyZDM3ODYzYTlmZmY2ODg4YzczODkwNWI5MmNjNmMzODk4ODkyYTM4ZGZkZmUyYWM0YmYifX19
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