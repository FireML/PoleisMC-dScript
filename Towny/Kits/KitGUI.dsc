KitsCommand:
    type: command
    debug: false
    name: kits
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
    debug: false
    material: black_stained_glass_pane
# Next Page
Item_KitGUI_NextPage:
    type: item
    debug: false
    material: arrow
    display name: Next Page
# Previous Page
Item_KitGUI_PrevPage:
    type: item
    debug: false
    material: arrow
    display name: Previous Page

# Event Handling
Drag_Handler:
    type: world
    debug: false
    events:
        on player drags in KitGUI:
        - determine passively cancelled

GUI_TestKit_Handler:
    type: world
    debug: false
    events:
        on player clicks GUI_*Kit in KitGUI:
        - determine passively cancelled
        - if <player.has_flag[kitsclaimed.<context.item.script>].not>:
            - give <context.item.flag[KitName]>
            - inventory close destination:KitGUI
            - flag <player> kitsclaimed.<context.item.script> expire:24h
        - else:
            - inventory close destination:KitGUI
            - narrate "<&c>You must wait <player.flag_expiration[kitsclaimed.<context.item.script>].from_now.formatted> until you can claim this again!"
        on player right clicks block with:*Kit using:hand:
        - determine passively cancelled
        - ratelimit <player> 1t
        - take item:<context.item>
        - stop if:<context.item.flag[Contains].exists.not>
        - give <context.item.flag[Contains]>
        on player right clicks block with:*Kit using:off_hand:
        - determine passively cancelled