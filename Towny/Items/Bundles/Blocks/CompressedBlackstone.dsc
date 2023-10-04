CompressedBlackstone_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Blackstone
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYjYzYTg0YjNiNDBiNWI1Mjk5NWRlMWIyOWYzOTA2YzQ0NzkwNzdjYjUxMjVhNGE0ZDQzYjRlYTkxNzg5MGE0NyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Blackstone|Blackstone|Blackstone
            - Blackstone|Blackstone|Blackstone
            - Blackstone|Blackstone|Blackstone

CompressedBlackstone_Uncraft:
    type: item
    debug: false
    material: Blackstone
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedBlackstone_Item
            output_quantity: 9