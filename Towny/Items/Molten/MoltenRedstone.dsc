MoltenRedstone_Item:
    type: item
    debug: false
    material: lava_bucket
    display name: <&c>Molten Redstone
    recipes:
        1:
            type: furnace
            cook_time: 180s
            input: Redstone_Block
        2:
            type: blast
            cook_time: 90s
            input: Redstone_Block
    flags:
      PreventUse: true
      PreventFuel: true
    mechanisms:
      custom_model_data: 5