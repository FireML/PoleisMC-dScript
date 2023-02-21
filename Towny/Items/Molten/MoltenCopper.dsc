MoltenCopper_Item:
    type: item
    debug: false
    material: lava_bucket
    display name: <&color[#B87333]>Molten Copper
    recipes:
        1:
            type: furnace
            cook_time: 180s
            input: Copper_Block
        2:
            type: blast
            cook_time: 90s
            input: Copper_Block
    flags:
      PreventUse: true
      PreventFuel: true
    mechanisms:
      custom_model_data: 1