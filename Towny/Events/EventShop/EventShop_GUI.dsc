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
    slots:
      1:
        material: stone
        display_name: <&f>filleritem
        # Use one or the other. Item is checked first if both are filled.
        item: stone
        command: give <player.name> stone 1
      2:
        material: stone
        display_name: <&f>filleritem
        # Use one or the other. Item is checked first if both are filled.
        item: stone
        command: give <player.name> stone 1
      3:
        material: stone
        display_name: <&f>filleritem
        # Use one or the other. Item is checked first if both are filled.
        item: stone
        command: give <player.name> stone 1
      4:
        material: stone
        display_name: <&f>filleritem
        # Use one or the other. Item is checked first if both are filled.
        item: stone
        command: give <player.name> stone 1
      5:
        material: stone
        display_name: <&f>filleritem
        # Use one or the other. Item is checked first if both are filled.
        item: stone
        command: give <player.name> stone 1
      6:
        material: stone
        display_name: <&f>filleritem
        # Use one or the other. Item is checked first if both are filled.
        item: stone
        command: give <player.name> stone 1
      7:
        material: stone
        display_name: <&f>filleritem
        # Use one or the other. Item is checked first if both are filled.
        item: stone
        command: give <player.name> stone 1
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