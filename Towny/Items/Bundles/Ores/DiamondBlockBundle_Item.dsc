DiamondBlockBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#77e7d1]>Diamond Block Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMjZhNjg4NmU4NGVhZTViYTJiMmI2MDI0MzI0MjljNmZiMjg2OTFmYzAyZTlmOWNjYjVjNTdmMmNkZDBmMWQ4In19fQ==
    recipes:
        1:
            type: shaped
            input:
            - diamond_block|diamond_block|diamond_block
            - diamond_block|diamond_block|diamond_block
            - diamond_block|diamond_block|diamond_block

DiamondBlockBundle_Uncraft:
    type: item
    debug: false
    material: diamond_block
    no_id: true
    recipes:
        1:
            type: shapeless
            input: DiamondBlockBundle_Item
            output_quantity: 9
