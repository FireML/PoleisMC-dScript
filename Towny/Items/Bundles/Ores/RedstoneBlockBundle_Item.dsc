RedstoneBlockBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#ff0000]>Redstone Block Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOTYxYTkxOGMwYzQ5YmE4ZDA1M2U1MjJjYjkxYWJjNzQ2ODkzNjdiNGQ4YWEwNmJmYzFiYTkxNTQ3MzA5ODVmZiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - redstone_block|redstone_block|redstone_block
            - redstone_block|redstone_block|redstone_block
            - redstone_block|redstone_block|redstone_block

RedstoneBlockBundle_Uncraft:
    type: item
    debug: false
    material: redstone_block
    no_id: true
    recipes:
        1:
            type: shapeless
            input: RedstoneBlockBundle_Item
            output_quantity: 9
