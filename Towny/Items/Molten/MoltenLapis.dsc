MoltenLapis_Item:
    type: item
    debug: false
    material: lava_bucket
    display name: <&9>Molten Lapis
    recipes:
        1:
            type: furnace
            cook_time: 180s
            input: Lapis_Block
        2:
            type: blast
            cook_time: 90s
            input: Lapis_Block
    flags:
      PreventUse: true
      PreventFuel: true
    mechanisms:
      custom_model_data: 4