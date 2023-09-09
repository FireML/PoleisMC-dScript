Icons_Menu:
    type: inventory
    debug: false
    inventory: CHEST
    title: Suffix: <player.flag[target_player].name>
    size: 45
    procedural items:
        - define items <list[Item_LegacyDonator_Suffix]>
        - determine <[items]>
    slots:
    - [Item_Suffix_Nothing] [Item_Suffix_Nothing] [Item_Suffix_Nothing] [Item_Suffix_Nothing] [Item_Suffix_Nametag] [Item_Suffix_Nothing] [Item_Suffix_Nothing] [Item_Suffix_Nothing] [Item_Suffix_Nothing]
    - [Item_Suffix_Nothing] [] [] [] [] [] [] [] [Item_Suffix_Nothing]
    - [Item_Suffix_Nothing] [] [] [] [] [] [] [] [Item_Suffix_Nothing]
    - [Item_Suffix_Nothing] [] [] [] [] [] [] [] [Item_Suffix_Nothing]
    - [Item_Suffix_Nothing] [Item_Suffix_Nothing] [Item_Suffix_Nothing] [Prefix_MainMenu_ReturnTo] [Item_Prefix_Nothing] [Prefix_MainMenu_Reset] [Item_Suffix_Nothing] [Item_Suffix_Nothing] [Item_Suffix_Nothing]

## Item Definitions
Item_Suffix_Nothing:
    type: item
    debug: false
    material: gray_stained_glass_pane

Item_Suffix_NextPage:
    type: item
    debug: false
    material: arrow
    display name: Next Page

Item_Suffix_PrevPage:
    type: item
    debug: false
    material: arrow
    display name: Previous Page

Item_Suffix_Nametag:
    type: item
    debug: false
    material: name_tag
    display name: Select a Suffix for <player.flag[target_player].as[player].name.if_null[<empty>]>

Item_Suffix_Clear:
    type: item
    debug: false
    material: barrier
    display name: <&f>Reset Suffix
    flags:
        clear: true

## Example Suffix Definition
#Item_Example_Suffix:
#    type: item
#    debug: false
#    material: stone
#    display name: <&b>Example
#    lore:
#    - <&a>This is Lore Line 1
#    - <empty> (empty line)
#    - <&f>Lore Line 3
#    - <&f>Lore Line 4
#    - <empty>
#    - <proc[Suffix_Menu_ItemProc].context[permission]>
#    flags:
#        Suffix: <&b>Example
#        permission: poleis.suffix.example

## Suffix definitions
Item_LegacyDonator_Suffix:
    type: item
    debug: false
    material: emerald
    display name: <&6>Legacy Donator Suffix
    lore:
    - <empty>
    - <&a>✵
    - <&f>Received by Legacy Donators
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.legacydonator]>
    flags:
        Suffix: <&a>✵
        permission: poleis.suffix.legacydonator

# Event Handling
Suffix_Menu_Handler:
    type: world
    debug: false
    events:
        on player clicks in Icons_Menu:
        - determine passively cancelled
        - define player <player.flag[target_player]>
        - define playername <[player].name>
        - if <context.item.has_flag[suffix]> && <[player].has_permission[<context.item.flag[permission]>]>:
            - execute as_server "lp user <[playername]> meta setsuffix <context.item.flag[suffix]>" silent
            - narrate "<&color[#87CEEB]>Set <[playername]>'s suffix to <context.item.flag[suffix].parse_color>"
            - inventory close
            - flag <player> target_player:!
        on player drags in Icons_Menu:
        - determine passively cancelled

Suffix_Menu_ItemProc:
    type: procedure
    debug: false
    definitions: permission
    script:
    - define target <player.flag[target_player].if_null[null]>
    - determine <&e>Unknown if:<[permission].exists.not>
    - determine <&e>Unknown if:<[target].equals[null]>
    - if <[target].has_permission[<[permission]>]>:
        - determine <&a>Unlocked
    - else:
        - determine <&c>Locked