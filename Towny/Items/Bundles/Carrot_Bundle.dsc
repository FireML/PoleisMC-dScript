CarrotBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Carrot Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNGEzODkwYWE4Yzc2ZjE3N2NiYWU3ZGMwOTY2MTQ5YTJlMGZiMWMxZWZlYjI4M2RlYjdkZWFhMDlmZDBmYjYifX19
    recipes:
        1:
            type: shaped
            input:
            - carrot|carrot|carrot
            - carrot|carrot|carrot
            - carrot|carrot|carrot

CarrotBundle_Uncraft:
    type: item
    debug: false
    material: carrot
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CarrotBundle_Item
            output_quantity: 9
