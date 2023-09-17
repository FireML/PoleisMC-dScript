DolphinFin_Item:
    type: item
    debug: false
    material: flint
    display name: <&9>Dolphin Fin
    lore:
    - <empty>
    - <&8>Brew Ingredient
    mechanisms:
      custom_model_data: 101
      
DolphinFin_Handler:
    type: world
    debug: false
    events:
        on player kills dolphin chance:7.143:
        - drop DolphinFin_Item <context.entity.location>
