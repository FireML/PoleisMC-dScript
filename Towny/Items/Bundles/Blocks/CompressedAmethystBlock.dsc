CompressedAmethyst_Block_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Amethyst Block
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvM2Y0ODc2YjZhNWQ2ZGQ3ODVlMDkxZmQxMzRhMjFjOTFkMGE5Y2FjNWE2MjJlNDQ4YjVmZmNiNjVlZjQ1Mjc4In19fQ==
    recipes:
        1:
            type: shaped
            input:
            - Amethyst_Block|Amethyst_Block|Amethyst_Block
            - Amethyst_Block|Amethyst_Block|Amethyst_Block
            - Amethyst_Block|Amethyst_Block|Amethyst_Block

CompressedAmethyst_Block_Uncraft:
    type: item
    debug: false
    material: Amethyst_Block
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedAmethyst_Block_Item
            output_quantity: 9