Titles_Menu:
    type: inventory
    debug: false
    inventory: CHEST
    title: Title: <player.flag[target_player].as[player].name>
    size: 45
    procedural items:
    - define items <list[Item_Builder_Title|Item_CCEM_Title|Item_Tester_Title|Item_Daily1_Title|Item_Daily2_Title|Item_Voter_Title]>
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
    - [Item_Title_Nothing] [Item_Title_Nothing] [Item_Title_Nothing] [Prefix_MainMenu_ReturnTo] [Item_Prefix_Nothing] [Prefix_MainMenu_Reset] [Item_Title_Nothing] [Item_Title_Nothing] [Item_Title_Nothing]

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
#    - <proc[Title_Menu_ItemProc].context[poleis.title.example]>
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
    - <proc[Title_Menu_ItemProc].context[poleis.title.builder]>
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
    - <proc[Title_Menu_ItemProc].context[poleis.title.ccem]>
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
    - <proc[Title_Menu_ItemProc].context[poleis.title.tester]>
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
    - <&6>Unlocked after
    - <&6>169 Hours of Playtime.
    - <empty>
    - <proc[Title_Menu_ItemProc].context[poleis.title.daily1]>
    flags:
        title: <&3>Sisyphus
        permission: poleis.title.daily1

Item_Daily2_Title:
    type: item
    debug: false
    material: cobblestone
    display name: <&7>Boulder
    lore:
    - <&6><&o>The legendary boulder that will return to the start.
    - <empty>
    - <&f>Received from having over
    - <&f>13 days of playtime
    - <empty>
    - <proc[Title_Menu_ItemProc].context[poleis.title.daily2]>
    flags:
        title: <&7>Boulder
        permission: poleis.title.daily2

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
    - <proc[Title_Menu_ItemProc].context[poleis.title.trader]>
    flags:
        title: <&color[#55ff55]>T<&color[#44ee44]>r<&color[#33dd33]>a<&color[#22cc22]>d<&color[#11bb11]>e<&color[#00aa00]>r
        permission: poleis.title.trader

Item_Voter_Title:
    type: item
    debug: false
    material: diamond_block
    display name: <&gradient[from=#0ea4da;to=#6ec8e8]>Voter
    lore:
    - <empty>
    - <&b>Voter Title
    - <&f>Obtained from Voting
    - <empty>
    - <proc[Title_Menu_ItemProc].context[poleis.title.voter]>
    flags:
        title: <&color[#0ea4da]>V<&color[#26adde]>o<&color[#3eb6e1]>t<&color[#56bfe5]>e<&color[#6ec8e8]>r
        permission: poleis.title.voter

# Event Handling
Title_Menu_Handler:
    type: world
    debug: false
    events:
        on player clicks in Titles_Menu:
        - determine passively cancelled
        - define player <player.flag[target_player]>
        - define playername <[player].name>
        - if <context.item.has_flag[title]> && <[player].has_permission[<context.item.flag[permission]>]>:
            - if <player.has_permission[group.helper]>:
                - execute as_server "lp user <[playername]> meta setprefix <&b>*<context.item.flag[title]>" silent
                - narrate "<&color[#87CEEB]>Set <[playername]>'s title to <&b>*<context.item.flag[title]>"
            - else:
                - execute as_server "lp user <[playername]> meta setprefix <context.item.flag[title]>" silent
                - narrate "<&color[#87CEEB]>Set <[playername]>'s title to <context.item.flag[title]>"
            - inventory close destination:Title_Menu
            - flag <player> target_player:!
        on player drags in Titles_Menu:
        - determine passively cancelled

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
