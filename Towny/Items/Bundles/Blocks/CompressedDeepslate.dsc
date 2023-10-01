CompressedDeepslate_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Deepslate
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYWE1ZTIxOWQ3OGRjNzI4OWVlZjg4OGVlMWM1Zjc4NGQxZjczNGVmOTlkNDBkZGM1YjdiOWI3NTZmYjI3MjRmZiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - deepslate|deepslate|deepslate
            - deepslate|deepslate|deepslate
            - deepslate|deepslate|deepslate

CompressedDeepslate_Uncraft:
    type: item
    debug: false
    material: deepslate
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedDeepslate_Item
            output_quantity: 9