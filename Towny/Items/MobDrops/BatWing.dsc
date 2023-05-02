BatWing_Item:
    type: item
    debug: false
    material: phantom_membrane
    display name: <&8>Bat Wing
    mechanisms:
      custom_model_data: 1
      
BatWing_Handler:
    type: world
    debug: false
    events:
        on player kills bat chance:7.143:
        - drop BatWing_Item <context.entity.location>
