MoltenIron_Item:
    type: item
    debug: false
    material: lava_bucket
    display name: <&color[#A19D94]>Molten Iron
    recipes:
        1:
            type: furnace
            cook_time: 180s
            input: Iron_Block
        2:
            type: blast
            cook_time: 90s
            input: Iron_Block
    flags:
      PreventUse: true
      PreventFuel: true
    mechanisms:
      custom_model_data: 3