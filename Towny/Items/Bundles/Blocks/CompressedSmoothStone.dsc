CompressedSmoothStone_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Smooth Stone
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOGRkMGNkMTU4YzJiYjY2MTg2NTBlMzk1NGIyZDI5MjM3ZjViNGMwZGRjN2QyNThlMTczODBhYjY5NzlmMDcxIn19fQ==
    recipes:
        1:
            type: shaped
            input:
            - Smooth_Stone|Smooth_Stone|Smooth_Stone
            - Smooth_Stone|Smooth_Stone|Smooth_Stone
            - Smooth_Stone|Smooth_Stone|Smooth_Stone

CompressedSmoothStone_Item_Uncraft:
    type: item
    debug: false
    material: Smooth_Stone
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedSmoothStone_Item
            output_quantity: 9
