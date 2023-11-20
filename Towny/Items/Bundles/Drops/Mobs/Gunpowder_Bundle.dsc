CompressedGunpowder_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Gunpowder
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODIyYTQ4YTU3NTllZGRlZjllMjkxOGZjODU5OTZmODQ5MWNjOTI1NzhkNTRkY2Q2MmUyYjZkOTEzYmZiNDIxZSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Gunpowder|Gunpowder|Gunpowder
            - Gunpowder|Gunpowder|Gunpowder
            - Gunpowder|Gunpowder|Gunpowder

CompressedGunpowder_Uncraft:
    type: item
    debug: false
    material: Gunpowder
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedGunpowder_Item
            output_quantity: 9