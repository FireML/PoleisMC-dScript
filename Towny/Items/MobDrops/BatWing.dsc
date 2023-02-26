BatWing:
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
        on player kills bat:
        - if <util.random.int[1].to[14]> == 1:
            - drop BatWing <context.entity.location>
