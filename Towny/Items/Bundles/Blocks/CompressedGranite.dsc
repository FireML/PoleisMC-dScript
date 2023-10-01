CompressedGranite_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Granite
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNjNiODhjNzg5YWIwYmMzOTAxZjRkZTM4ZGQ3MmQzMjU1M2JiMDg4MjhiNzNiODRmYThkNzMxNDZlMGU1OGIwYyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Granite|Granite|Granite
            - Granite|Granite|Granite
            - Granite|Granite|Granite

CompressedGranite_Uncraft:
    type: item
    debug: false
    material: Granite
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedGranite_Item
            output_quantity: 9