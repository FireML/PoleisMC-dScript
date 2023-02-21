MoltenGold_Item:
    type: item
    debug: false
    material: lava_bucket
    display name: <&color[#FFD700]>Molten Gold
    recipes:
        1:
            type: furnace
            cook_time: 180s
            input: Gold_Block
        2:
            type: blast
            cook_time: 90s
            input: Gold_Block
    flags:
      PreventUse: true
      PreventFuel: true
    mechanisms:
      custom_model_data: 2