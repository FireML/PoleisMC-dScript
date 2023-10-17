CompressedBakedPotato_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Baked Potato
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvY2Y0NjI0ZWJmN2Q0MTlhMTFlNDNlZDBjMjAzOGQzMmNkMDlhZDFkN2E2YzZlMjBmNjMzOWNiY2ZlMzg2ZmQxYyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Baked_Potato|Baked_Potato|Baked_Potato
            - Baked_Potato|Baked_Potato|Baked_Potato
            - Baked_Potato|Baked_Potato|Baked_Potato

CompressedBakedPotato_Uncraft:
    type: item
    debug: false
    material: Baked_Potato
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedBakedPotato_Item
            output_quantity: 9