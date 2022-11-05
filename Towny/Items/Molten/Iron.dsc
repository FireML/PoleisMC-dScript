MoltenIron:
    type: item
    material: lava_bucket
    display name: <&c>Molten Iron
    flags:
      PreventUse: true
      PreventFuel: true
    mechanisms:
      custom_model_data: 1
    recipes:
        1:
           type: furnace
           cook_time: 60s
           experience: 0
           input: iron_ingot
        2:
           type: blast
           cook_time: 30s
           experience: 0
           input: iron_ingot