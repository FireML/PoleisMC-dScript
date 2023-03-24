Kits_Command:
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
        - define kititems <list[TestKit|Starter_Kit]>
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
KitGUI_Handler:
    type: world
    debug: false
    events:
        on player drags in KitGUI:
        - determine passively cancelled
        on player clicks *Kit in KitGUI:
        - determine passively cancelled
        - if <player.has_flag[kitsclaimed.<context.item.script>].not>:
            - give <context.item.script.name>
            - inventory close destination:KitGUI
            - flag <player> kitsclaimed.<context.item.script> expire:24h
        - else:
            - inventory close destination:KitGUI
            - narrate "<&c>You must wait <player.flag_expiration[kitsclaimed.<context.item.script>].from_now.formatted> until you can claim this again!"