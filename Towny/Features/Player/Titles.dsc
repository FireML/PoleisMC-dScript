Titles_Command:
    type: command
    name: titles
    debug: false
    description: Change the title displayed in your prefix
    usage: /titles [<&lt>player<&gt>]
    permission: poleis.user.titles
    tab completions:
        1: <server.online_players.filter[has_flag[Vanished].not].parse[name]>
    script:
    # Determine the targetted player
    - if <context.args.is_empty.not> && <player.has_permission[poleis.admin.titleothers]>:
        - define target_player <server.match_offline_player[<context.args.get[1]>].if_null[null]>
        - if <[target_player]> == null:
            - narrate "Specified player (<context.args.get[1]>) not found."
            - stop
        - flag player target_player:<[target_player]>
    - else:
        - flag player target_player:<player>
    - inventory open destination:Title_Menu

Title_Menu:
    type: inventory
    debug: false
    inventory: CHEST
    title: Title: <player.flag[target_player].as[player].name>
    size: 45
    procedural items:
        - define masteritems <list[Item_Builder_Title|Item_Content_Title|Item_Tester_Title]>
        - define allowedItems <list>
        - foreach <[masteritems]>:
            - if <player.flag[target_player].as[player].has_permission[<[value].as[item].flag[permission]>]>:
                - define allowedItems:->:<[value].as[item]>
        - determine <[allowedItems]>
    slots:
    - [Item_Title_Nothing] [Item_Title_Nothing] [Item_Title_Nothing] [Item_Title_Nothing] [Item_Title_Nametag] [Item_Title_Nothing] [Item_Title_Nothing] [Item_Title_Nothing] [Item_Title_Nothing]
    - [Item_Title_Nothing] [] [] [] [] [] [] [] [Item_Title_Nothing]
    - [Item_Title_Nothing] [] [] [] [] [] [] [] [Item_Title_Nothing]
    - [Item_Title_Nothing] [] [] [] [] [] [] [] [Item_Title_Nothing]
    - [Item_Title_Nothing] [Item_Title_Nothing] [Item_Title_Nothing] [Item_Title_Nothing] [Item_Title_Clear] [Item_Title_Nothing] [Item_Title_Nothing] [Item_Title_Nothing] [Item_Title_Nothing]

## Item Definitions
Item_Title_Nothing:
    type: item
    debug: false
    material: gray_stained_glass_pane

Item_Title_NextPage:
    type: item
    debug: false
    material: arrow
    display name: Next Page

Item_Title_PrevPage:
    type: item
    debug: false
    material: arrow
    display name: Previous Page

Item_Title_Nametag:
    type: item
    debug: false
    material: name_tag
    display name: Select a Title for <player.flag[target_player].as[player].name.if_null[<empty>]>

Item_Title_Clear:
    type: item
    debug: false
    material: barrier
    display name: <&f>Remove Title
    flags:
        clear: true

## Example Title Definition
#Item_Example_Title:
#    type: item
#    debug: false
#    material: stone
#    display name: <&b>Example
#    lore:
#    - <&a>This is Lore Line 1
#    - <empty> (empty line)
#    - <&f>Lore Line 3
#    - <&f>Lore Line 4
#    flags:
#        title: <&b>Example
#        permission: poleis.title.example

## Title definitions
Item_Builder_Title:
    type: item
    debug: false
    material: smithing_table
    display name: <&a>Builder
    lore:
    - <empty>
    - <&f>Received by official PoleisMC
    - <&f>Build Team members
    flags:
        title: <&a>Builder
        permission: poleis.title.builder

Item_Content_Title:
    type: item
    debug: false
    material: bell
    display name: <&3>Content
    lore:
    - <empty>
    - <&f>Received by official PoleisMC
    - <&f>Content Team Members
    flags:
        title: <&3>Content
        permission: poleis.title.content

Item_Tester_Title:
    type: item
    debug: false
    material: poppy
    display name: <&color[#e67e22]>Tester
    lore:
    - <empty>
    - <&f>Received by people who helped
    - <&f>test PoleisMC before launch
    flags:
        title: <&color[#e67e22]>Tester
        permission: poleis.title.tester

# Event Handling
Title_Menu_Handler:
    type: world
    debug: false
    events:
        on player clicks in Title_Menu:
        - determine passively cancelled
        - if <context.item.has_flag[title]>:
            - execute as_server "lp user <player.flag[target_player].as[player].name> meta setprefix <context.item.flag[title]>" silent
            - narrate "Set <player.flag[target_player].as[player].name>'s title to <context.item.flag[title]>"
            - inventory close destination:Title_Menu
            - flag player target_player:!
        - else if <context.item.has_flag[clear]>:
            - execute as_server "lp user <player.flag[target_player].as[player].name> meta clear prefixes" silent
            - narrate "Cleared <player.flag[target_player].as[player].name>'s title"
            - inventory close destination:Title_Menu
            - flag player target_player:!
        on player drags in Title_Menu:
        - determine passively cancelled
        on player closes Title_Menu:
        - flag player target_player:!