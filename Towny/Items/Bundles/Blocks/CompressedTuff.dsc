CompressedTuff_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Tuff
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZmY5YmY1MzgzZmNlNTQzZTRhYTg4MzVhZjhlY2FlZDY3MDI5ZmQwYWFiYjAzYWMwZmY1YTJlZGVjZWUyY2U0ZCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Tuff|Tuff|Tuff
            - Tuff|Tuff|Tuff
            - Tuff|Tuff|Tuff

CompressedTuff_Uncraft:
    type: item
    debug: false
    material: Tuff
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedTuff_Item
            output_quantity: 9