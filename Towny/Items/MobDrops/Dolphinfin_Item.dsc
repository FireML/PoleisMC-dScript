DolphinFin_Item:
    type: item
    debug: false
    material: flint
    display name: <&9>Dolphin Fin
    lore:
    - <empty>
    - <&color[#87ceeb]>The magestic Dolphin
    - <&color[#87ceeb]>has graced you with one
    - <&color[#87ceeb]>of its fins!
    - <empty>
    - <&8>Brew Ingredient
    mechanisms:
      custom_model_data: 101
    flags:
      permission: poleis.jobperk.Seafarer.0
      
DolphinFin_Handler:
    type: world
    debug: false
    events:
        on player kills dolphin chance:7.143:
        - if <player.has_permission[poleis.jobperk.Seafarer.0].not>
            - stop
        - drop DolphinFin_Item <context.entity.location>
