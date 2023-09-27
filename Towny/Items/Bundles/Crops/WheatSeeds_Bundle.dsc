WheatSeedsBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Wheat Seeds Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvN2FhZGIzN2RkNTU2ZjllZWZiYjhlYTU0OTQzZTFmNjU3ZmFjNDU0MDllMzRjZDk5YzgxMGQ0ZGQ0NjFiYzYzMyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Wheat_Seeds|Wheat_Seeds|Wheat_Seeds
            - Wheat_Seeds|Wheat_Seeds|Wheat_Seeds
            - Wheat_Seeds|Wheat_Seeds|Wheat_Seeds

WheatSeedsBundle_Uncraft:
    type: item
    debug: false
    material: Wheat_Seeds
    no_id: true
    recipes:
        1:
            type: shapeless
            input: WheatSeedsBundle_Item
            output_quantity: 9
