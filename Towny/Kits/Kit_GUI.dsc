Kit_GUI:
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
Kit_GUI_Handler:
    type: world
    debug: false
    events:
        on player drags in Kit_GUI:
        - determine passively cancelled
        on player clicks *Kit in Kit_GUI:
        - determine passively cancelled
        - if <player.has_flag[kitsclaimed.<context.item.script>].not>:
            - give <context.item.script.name>
            - inventory close
            - if <context.item.flag[cooldown].if_null[24h]> == infinite:
                - flag <player> kitsclaimed.<context.item.script>
            - else:
                - flag <player> kitsclaimed.<context.item.script> expire:24h
        - else:
            - inventory close
            - define timeLeft <player.flag_expiration[kitsclaimed.<context.item.script>].from_now.formatted.if_null[null]>
            - if <[timeLeft]> == null:
                - narrate "<&c>This kit is a one-time use."
            - else:
                - narrate "<&c>You must wait <player.flag_expiration[kitsclaimed.<context.item.script>].from_now.formatted> until you can claim this again!"