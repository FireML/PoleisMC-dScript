BatWing:
    type: item
    material: phantom_membrane
    display name: <&8>Bat Wing

BatWing_Handler:
    type: world
    events:
        on player kills bat:
        - if <util.random.int[1].to[14]> == 1:
            - drop BatWing <context.entity.location>