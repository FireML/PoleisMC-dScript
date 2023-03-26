DeepWater_Item:
    type: item
    material: bucket
    display name: <&d>Deep Water
    flags:
      WaterStored: 0

DeepWater_Handler:
    type: world
    events:
        on player fills DeepWater_Item:
        - determine passively cancelled
        - take item:<context.item>
        - give <context.item.with_flag[WaterStored:++]>
        on player empties DeepWater_Item:
        - determine passively cancelled
        - take item:<context.item>
        - give <context.item.with_flag[WaterStored:--]>
        - modifyblock <context.relative> water
        on player starts sneaking:
        - define item <player.item_in_hand>
        - if <[item].script_name> == DeepWater_Item:
            - if <[item].material.name> == bucket:
                - inventory adjust slot:hand material:water_bucket
            - else:
                - inventory adjust slot:hand material:bucket    
                
