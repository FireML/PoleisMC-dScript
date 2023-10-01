CompressedEndstone_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Endstone
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDI4MTNjZjhjNGZkMDEzYmFmNWJmNTVhOGM5MzEyMWM0ODJkYTFjZjZlMTA1NGMxODBmZjNlODE3MjdiNjVkZCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - End_stone|End_stone|End_stone
            - End_stone|End_stone|End_stone
            - End_stone|End_stone|End_stone

CompressedEndstone_Uncraft:
    type: item
    debug: false
    material: End_stone
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedEndstone_Item
            output_quantity: 9
