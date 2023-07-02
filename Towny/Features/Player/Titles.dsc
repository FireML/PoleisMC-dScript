Titles_Command:
    type: command
    name: titles
    debug: false
    description: Change the title displayed in your prefix
    usage: /titles [<&lt>player<&gt>]
    aliases:
    - title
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
        - flag <player> target_player:<[target_player]>
    - else:
        - flag <player> target_player:<player>
    - inventory open destination:Title_Menu

Title_Menu:
    type: inventory
    debug: false
    inventory: CHEST
    title: Title: <player.flag[target_player].as[player].name>
    size: 45
    procedural items:
    - define items <list[Item_Builder_Title|Item_CCEM_Title|Item_Tester_Title|Item_Daily1_Title]>
    - define hiddenitems <list[Item_Trader_Title]>
    - foreach <[hiddenitems]>:
        - if <player.flag[target_player].as[player].has_permission[<[value].as[item].flag[permission]>]>:
            - define items:->:<[value]>
    - determine <[items]>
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
#    - <empty>
#    - <proc[Prefix_Menu_ItemProc].context[poleis.title.example]>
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
    - <&a>Builder Title<&co>
    - <&f>Received by official PoleisMC
    - <&f>Build Team members
    - <empty>
    - <proc[Prefix_Menu_ItemProc].context[poleis.title.builder]>
    flags:
        title: <&a>Builder
        permission: poleis.title.builder

Item_CCEM_Title:
    type: item
    debug: false
    material: bell
    display name: <&3>CCEM
    lore:
    - <empty>
    - <&3>CCEM Title<&co>
    - <&f>Received by official PoleisMC
    - <&f>CCEM Team Members
    - <empty>
    - <proc[Prefix_Menu_ItemProc].context[poleis.title.ccem]>
    flags:
        title: <&3>CCEM
        permission: poleis.title.ccem

Item_Tester_Title:
    type: item
    debug: false
    material: poppy
    display name: <&color[#e67e22]>Tester
    lore:
    - <empty>
    - <&color[#e67e22]>Tester Title<&co>
    - <&f>Received by people who helped
    - <&f>test PoleisMC before launch
    - <empty>
    - <proc[Prefix_Menu_ItemProc].context[poleis.title.tester]>
    flags:
        title: <&color[#e67e22]>Tester
        permission: poleis.title.tester

Item_Daily1_Title:
    type: item
    debug: false
    material: cyan_dye
    display name: <&3>Sisyphus
    lore:
    - <empty>
    - <&6>This title is
    - <&6>rewarded by
    - <&6>reaching day 30
    - <&6>during the launch
    - <empty>
    - <proc[Prefix_Menu_ItemProc].context[poleis.title.daily1]>
    flags:
        title: <&3>Sisyphus
        permission: poleis.title.daily1

Item_Trader_Title:
    type: item
    debug: false
    material: emerald_block
    display name: <&gradient[from=#55FF55;to=#00AA00]>Trader
    lore:
    - <empty>
    - <&a>Secret Title
    - <&b>Obtained by Trading with Villagers
    - <empty>
    - <proc[Prefix_Menu_ItemProc].context[poleis.title.trader]>
    flags:
        title: §x§5§5§f§f§5§5T§x§4§4§e§e§4§4r§x§3§3§d§d§3§3a§x§2§2§c§c§2§2d§x§1§1§b§b§1§1e§x§0§0§a§a§0§0r
        permission: poleis.title.trader

# Event Handling
Title_Menu_Handler:
    type: world
    debug: false
    events:
        on player clicks in Title_Menu:
        - determine passively cancelled
        - define player <player.flag[target_player]>
        - define playername <[player].name>
        - if <context.item.has_flag[title]> && <[player].has_permission[<context.item.flag[permission]>]>:
            - if <player.in_group[helper]>:
                - execute as_server "lp user <[playername]> meta setprefix <&b>*<context.item.flag[title]>" silent
                - narrate "<&color[#87CEEB]>Set <[playername]>'s title to <&b>*<context.item.flag[title]>"
            - else:
                - execute as_server "lp user <[playername]> meta setprefix <context.item.flag[title]>" silent
                - narrate "<&color[#87CEEB]>Set <[playername]>'s title to <context.item.flag[title]>"
            - inventory close destination:Title_Menu
            - flag <player> target_player:!
        - else if <context.item.has_flag[clear]>:
            - execute as_server "lp user <[playername]> meta clear prefixes" silent
            - narrate "<&color[#87CEEB]>Cleared <[playername]>'s title"
            - inventory close destination:Title_Menu
            - flag <player> target_player:!
        on player drags in Title_Menu:
        - determine passively cancelled
        on player closes Title_Menu:
        - flag <player> target_player:!

Title_Menu_ItemProc:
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