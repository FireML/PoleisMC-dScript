CompressedStone_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Stone
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOTZkYTczNWM4OGUwOGI4MGJkZjgxNDBiMGFkZDhkMTg2OTBiODViNGY5MDI1YmI4ODFkN2ExOTEzNDBmM2IzMSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - stone|stone|stone
            - stone|stone|stone
            - stone|stone|stone

CompressedStone_Uncraft:
    type: item
    debug: false
    material: stone
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedStone_Item
            output_quantity: 9
