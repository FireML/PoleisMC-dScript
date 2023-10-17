CompressedSnowBlock_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Snow Block
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDgyZWQ1M2Q5N2U2MjhjYjMwYzlhNDIyZDU3ODU4NTdiNWZjZmJlNjg5NjFlMDdmY2I1MGY0ZTZjMTA1MjAxYiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Snow_block|Snow_block|Snow_block
            - Snow_block|Snow_block|Snow_block
            - Snow_block|Snow_block|Snow_block

CompressedSnowBlock_Uncraft:
    type: item
    debug: false
    material: Snow_block
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedSnowBlock_Item
            output_quantity: 9