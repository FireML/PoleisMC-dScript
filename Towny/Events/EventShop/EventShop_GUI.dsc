EventShop_GUI:
    type: inventory
    inventory: chest
    gui: true
    slots:
    - [EventShop_Filler] [EventShop_Filler] [EventShop_Filler] [EventShop_Filler] [EventShop_Filler] [EventShop_Filler] [EventShop_Filler] [EventShop_Filler] [EventShop_Filler]
    - [EventShop_Filler] [] [] [] [] [] [] [] [EventShop_Filler]
    - [EventShop_Filler] [EventShop_Filler] [EventShop_Filler] [EventShop_Filler] [EventShop_Filler] [EventShop_Filler] [EventShop_Filler] [EventShop_Filler] [EventShop_Filler]

EventShop_GUI_Handler:
    type: world
    events:
        on player opens EventShop_GUI:
        - define slot 9
        - repeat 7:
            - define slot:++
            - if <script.data_key[slots].contains[<[slot]>]>:
                - define data <script.data_key[slots.<[slot]>]>
                - define material <[data].get[material].if_null[barrier].as[material]>
                - define display <[data].get[display_name].if_null[<&f>Name is not in config]>
                - if <[data].contains[item]>:
                    - define action

EventShop_Filler:
    type: item
    debug: false
    material: purple_stained_glass_pane
    display name: <&nbsp>