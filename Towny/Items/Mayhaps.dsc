DeepWater:
    type: item
    material: bucket
    display name: <&d>Deep Water
    flags:
      WaterStored: 0

DeepWater_Handler:
    type: world
    events:
        on player fills deepwater:
        - determine passively cancelled
        - take item:<context.item>
        - give <context.item.with_flag[WaterStored:++]>