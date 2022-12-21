Prefix_Command:
    type: command
    name: prefix
    debug: false
    description: Change your prefix
    usage: /prefix [<&lt>player<&gt>]
    permission: poleis.user.prefix
    tab completions:
        1: <server.online_players.filter[has_flag[Vanished].not].parse[name]>
    script:
    # Determine the targetted player
    - if <context.args.is_empty.not> && <player.has_permission[poleis.admin.prefixothers]>:
        - define target_player <server.match_offline_player[<context.args.get[1]>].if_null[null]>
        - if <[target_player]> == null:
            - narrate "Specified player (<context.args.get[1]>) not found."
            - stop
        - flag player target_player:<[target_player]>
    - else:
        - flag player target_player:<player>
    - inventory open destination:Prefix_Menu

Prefix_Menu:
    type: inventory
    debug: false
    inventory: CHEST
    title: Prefix: <player.flag[target_player].as[player].name>
    size: 45
    procedural items:
        - define masteritems <list[Item_Mortal_Prefix|Item_Scholar_Prefix|Item_Philosopher_Prefix|Item_Shaman_Prefix|Item_Muze_Prefix|Item_Seer_Prefix|Item_Oracle_Prefix|Item_DemiDeity_Prefix|Item_Deity_Prefix]>
        - define allowedItems <list>
        - foreach <[masteritems]>:
            - if <player.flag[target_player].as[player].has_permission[<[value].as[item].flag[permission]>]>:
                - define allowedItems:->:<[value].as[item]>
        - determine <[allowedItems]>
    slots:
    - [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nametag] [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nothing]
    - [Item_Prefix_Nothing] [] [] [] [] [] [] [] [Item_Prefix_Nothing]
    - [Item_Prefix_Nothing] [] [] [] [] [] [] [] [Item_Prefix_Nothing]
    - [Item_Prefix_Nothing] [] [] [] [] [] [] [] [Item_Prefix_Nothing]
    - [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Clear] [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nothing]

## Item Definitions
Item_Prefix_Nothing:
    type: item
    debug: false
    material: gray_stained_glass_pane

Item_Prefix_NextPage:
    type: item
    debug: false
    material: arrow
    display name: Next Page

Item_Prefix_PrevPage:
    type: item
    debug: false
    material: arrow
    display name: Previous Page

Item_Prefix_Nametag:
    type: item
    debug: false
    material: name_tag
    display name: Select a Prefix for <player.flag[target_player].as[player].name.if_null[<empty>]>

Item_Prefix_Clear:
    type: item
    debug: false
    material: barrier
    display name: <&f>Reset Prefix
    flags:
        clear: true

## Example Prefix Definition
#Item_Example_Prefix:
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
#        Prefix: <&b>Example
#        permission: poleis.prefix.example

## Prefix definitions
Item_Mortal_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&color[#c70014]>Mortal
    lore:
    - <empty>
    - <&f>Prefix for the Mortal Rank
    flags:
        prefix: <&color[#c70014]>Mortal
        permission: poleis.prefix.mortal

Item_Scholar_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&color[#323bf0]>Scholar
    lore:
    - <empty>
    - <&f>Prefix for the Scholar Rank
    flags:
        prefix: <&color[#323bf0]>Scholar
        permission: poleis.prefix.scholar

Item_Philosopher_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&color[#ff002f]>Philosopher
    lore:
    - <empty>
    - <&f>Prefix for the Philosopher Rank
    flags:
        prefix: <&color[#ff002f]>Philosopher
        permission: poleis.prefix.philosopher

Item_Shaman_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&color[#ff5900]>Shaman
    lore:
    - <empty>
    - <&f>Prefix for the Shaman Rank
    flags:
        prefix: <&color[#ff5900]>Shaman
        permission: poleis.prefix.shaman

Item_Muze_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&color[#337d02]>Muze
    lore:
    - <empty>
    - <&f>Prefix for the Muze Rank
    flags:
        prefix: <&color[#337d02]>Muze
        permission: poleis.prefix.muze

Item_Seer_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&color[#000ed6]>Seer
    lore:
    - <empty>
    - <&f>Prefix for the Seer Rank
    flags:
        prefix: <&color[#000ed6]>Seer
        permission: poleis.prefix.seer

Item_Oracle_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&color[#fce14c]>Oracle
    lore:
    - <empty>
    - <&f>Prefix for the Oracle Rank
    flags:
        prefix: <&color[#fce14c]>Oracle
        permission: poleis.prefix.oracle

Item_DemiDeity_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&color[#abf5da]>DemiDeity
    lore:
    - <empty>
    - <&f>Prefix for the DemiDeity Rank
    flags:
        prefix: <&color[#abf5da]>DemiDeity
        permission: poleis.prefix.demideity

Item_Deity_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&color[#09eb7e]>D<&color[#2fee91]>e<&color[#54f0a5]>i<&color[#7af3b8]>t<&color[#9ff5cb]>y
    lore:
    - <empty>
    - <&f>Prefix for the Deity Rank
    flags:
        prefix: <&color[#09eb7e]>D<&color[#2fee91]>e<&color[#54f0a5]>i<&color[#7af3b8]>t<&color[#9ff5cb]>y
        permission: poleis.prefix.deity

# Event Handling
Prefix_Menu_Handler:
    type: world
    debug: false
    events:
        on player clicks in Prefix_Menu:
        - determine passively cancelled
        - if <context.item.has_flag[prefix]>:
            - execute as_server "lp user <player.flag[target_player].as[player].name> meta setprefix <context.item.flag[prefix]>" silent
            - narrate "Set <player.flag[target_player].as[player].name>'s prefix to <context.item.flag[prefix]>"
            - inventory close destination:Prefix_Menu
            - flag player target_player:!
        - else if <context.item.has_flag[clear]>:
            - execute as_server "lp user <player.flag[target_player].as[player].name> meta clear prefixes" silent
            - narrate "Reset <player.flag[target_player].as[player].name>'s prefix"
            - inventory close destination:Prefix_Menu
            - flag player target_player:!
        on player drags in Prefix_Menu:
        - determine passively cancelled
        on player closes Prefix_Menu:
        - flag player target_player:!