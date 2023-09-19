SweetBerriesBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Sweet Berries Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOTJiMmMyNjdkMTEzZTFkMmRlNDZlODAzZWJmYzMwYzk5YTcyZDI2ZDhmYTZiZTJhODdkY2E5YTBmMmZkZTEzZiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Sweet_Berries|Sweet_Berries|Sweet_Berries
            - Sweet_Berries|Sweet_Berries|Sweet_Berries
            - Sweet_Berries|Sweet_Berries|Sweet_Berries

SweetBerriesBundle_Uncraft:
    type: item
    debug: false
    material: Sweet_Berries
    no_id: true
    recipes:
        1:
            type: shapeless
            input: SweetBerriesBundle_Item
            output_quantity: 9
