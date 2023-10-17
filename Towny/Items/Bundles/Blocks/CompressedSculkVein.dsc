CompressedSculkVein_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Sculk Vein
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMTZkY2UyMzliYjQwMTNiMmI3ZGVlMDU0MGEwNDcyZTAyNzg3YmQyZTUwMDJiZTY5MzNmNGEwNTY2Zjc3MTNiNSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Sculk_Vein|Sculk_Vein|Sculk_Vein
            - Sculk_Vein|Sculk_Vein|Sculk_Vein
            - Sculk_Vein|Sculk_Vein|Sculk_Vein

CompressedSculkVein_Uncraft:
    type: item
    debug: false
    material: Sculk_Vein
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedSculkVein_Item
            output_quantity: 9