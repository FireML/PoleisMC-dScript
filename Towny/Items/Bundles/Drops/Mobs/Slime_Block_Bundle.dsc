CompressedSlimeBlock_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Slime Block
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOTBlNjVlNmU1MTEzYTUxODdkYWQ0NmRmYWQzZDNiZjg1ZThlZjgwN2Y4MmFhYzIyOGE1OWM0YTk1ZDZmNmEifX19
    recipes:
        1:
            type: shaped
            input:
            - Slime_Block|Slime_Block|Slime_Block
            - Slime_Block|Slime_Block|Slime_Block
            - Slime_Block|Slime_Block|Slime_Block

CompressedSlimeBlock_Uncraft:
    type: item
    debug: false
    material: Slime_Block
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedSlimeBlock_Item
            output_quantity: 9