Suffix_Command:
    type: command
    name: suffix
    debug: false
    description: Change your suffix
    usage: /suffix [<&lt>player<&gt>]
    permission: poleis.user.suffix
    tab completions:
        1: <server.online_players.filter[has_flag[Vanished].not].parse[name]>
    script:
    # Determine the targetted player
    - if <context.args.is_empty.not> && <player.has_permission[poleis.admin.suffixothers]>:
        - define target_player <server.match_offline_player[<context.args.get[1]>].if_null[null]>
        - if <[target_player]> == null:
            - narrate "Specified player (<context.args.get[1]>) not found."
            - stop
        - flag <player> target_player:<[target_player]>
    - else:
        - flag <player> target_player:<player>
    - inventory open destination:Suffix_Menu

Suffix_Menu:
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
    - [Item_Suffix_Nothing] [Item_Suffix_Nothing] [Item_Suffix_Nothing] [Item_Suffix_Nothing] [Item_Suffix_Clear] [Item_Suffix_Nothing] [Item_Suffix_Nothing] [Item_Suffix_Nothing] [Item_Suffix_Nothing]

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
    - <proc[Suffix_Menu_ItemProc].context[permission]>
    flags:
        Suffix: <&a>✵
        permission: poleis.suffix.legacydonator

# Event Handling
Suffix_Menu_Handler:
    type: world
    debug: false
    events:
        on player clicks in Suffix_Menu:
        - determine passively cancelled
        - define player <player.flag[target_player]>
        - define playername <[player].name>
        - if <context.item.has_flag[suffix]> && <[player].has_permission[<context.item.flag[permission]>]>:
            - execute as_server "lp user <[playername]> meta setsuffix <context.item.flag[suffix]>" silent
            - narrate "<&color[#87CEEB]>Set <[playername]>'s suffix to <context.item.flag[suffix].parse_color>"
            - inventory close
            - flag <player> target_player:!
        - else if <context.item.has_flag[clear]>:
            - execute as_server "lp user <[playername]> meta clear suffixes" silent
            - narrate "<&color[#87CEEB]>Reset <[playername]>'s suffix"
            - inventory close
            - flag <player> target_player:!
        on player drags in Suffix_Menu:
        - determine passively cancelled
        on player closes Suffix_Menu:
        - flag <player> target_player:!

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