KitsCommand:
    type: command
    name: kits
    debug: false
    description: Allows the player to redeem kits
    usage: /kits
    aliases:
    - kit
    - kitopen
    permission: poleis.user.kits
    script:
    - inventory open destination:KitGUI

KitGUI:
    type: inventory
    debug: false
    gui: true
    inventory: CHEST
    title: <&8>Kits
    size: 45
    procedural items:
        - define kititems <list[GUI_TestKit]>
        - define allowedItems <list>
        - foreach <[kititems]>:
            - if <player.has_permission[<[value].as[item].flag[permission]>]>:
                - define allowedItems:->:<[value].as[item]>
        - determine <[allowedItems]>
    slots:
    - [Item_KitGUI_Nothing] [Item_KitGUI_Nothing] [Item_KitGUI_Nothing] [Item_KitGUI_Nothing] [Item_KitGUI_Nothing] [Item_KitGUI_Nothing] [Item_KitGUI_Nothing] [Item_KitGUI_Nothing] [Item_KitGUI_Nothing]
    - [Item_KitGUI_Nothing] [] [] [] [] [] [] [] [Item_KitGUI_Nothing]
    - [Item_KitGUI_Nothing] [] [] [] [] [] [] [] [Item_KitGUI_Nothing]
    - [Item_KitGUI_Nothing] [] [] [] [] [] [] [] [Item_KitGUI_Nothing]
    - [Item_KitGUI_Nothing] [Item_KitGUI_Nothing] [Item_KitGUI_Nothing] [Item_KitGUI_Nothing] [Item_KitGUI_Nothing] [Item_KitGUI_Nothing] [Item_KitGUI_Nothing] [Item_KitGUI_Nothing] [Item_KitGUI_Nothing]

# Item Definitions
# Empty Item
Item_KitGUI_Nothing:
    type: item
    material: black_stained_glass_pane
# Next Page
Item_KitGUI_NextPage:
    type: item
    material: arrow
    display name: Next Page
# Previous Page
Item_KitGUI_PrevPage:
    type: item
    material: arrow
    display name: Previous Page

# Event Handling
Drag_Handler:
    type: world
    events:
        on player drags in KitGUI:
        - determine passively cancelled

GUI_TestKit_Handler:
    type: world
    debug: false
    events:
        on player clicks GUI_TestKit in KitGUI:
        - determine passively cancelled
        - if <script.cooled_down[<player>]>:
            - give <context.item.flag[KitName]>
            - inventory close destination:KitGUI
            - cooldown 24h script:TestKit_Handler
        - else:
            - inventory close destination:KitGUI
            - narrate "<&c>You must wait <script.cooldown[<player>].formatted> until you can claim this again!"