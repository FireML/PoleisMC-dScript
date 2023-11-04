Ranks_Menu:
    type: inventory
    debug: false
    inventory: CHEST
    title: Prefix: <player.flag[target_player].name>
    size: 45
    procedural items:
    - define items <list[Item_Mortal_Prefix|Item_Scholar_Prefix|Item_Philosopher_Prefix|Item_Shaman_Prefix|Item_Muse_Prefix|Item_Seer_Prefix|Item_Oracle_Prefix|Item_DemiDeity_Prefix|Item_Deity_Prefix]>
    - determine <[items]>
    slots:
    - [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nametag] [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nothing]
    - [Item_Prefix_Nothing] [] [] [] [] [] [] [] [Item_Prefix_Nothing]
    - [Item_Prefix_Nothing] [] [] [] [] [] [] [] [Item_Prefix_Nothing]
    - [Item_Prefix_Nothing] [] [] [] [] [] [] [] [Item_Prefix_Nothing]
    - [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Prefix_MainMenu_ReturnTo] [Item_Prefix_Nothing] [Prefix_MainMenu_Reset] [Item_Prefix_Nothing] [Item_Prefix_Nothing] [Item_Prefix_Nothing]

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
#    - <empty>
#    - <proc[Prefix_Menu_ItemProc].context[permission]>
#    flags:
#        Prefix: <&b>Example
#        permission: poleis.prefix.example

## Prefix definitions
Item_Mortal_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&gradient[from=#8b0000;to=#ff6347]>Mortal
    lore:
    - <empty>
    - <&f>Prefix for the Mortal Rank
    - <empty>
    - <proc[Prefix_Menu_ItemProc].context[poleis.prefix.mortal]>
    flags:
        prefix: <&color[#8b0000]>Mo<&color[#a72012]>r<&color[#c43824]>t<&color[#e14d35]>a<&color[#ff6347]>l
        permission: poleis.prefix.mortal

Item_Scholar_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&gradient[from=#ff6347;to=#ff8c00]>Scholar
    lore:
    - <empty>
    - <&f>Prefix for the Scholar Rank
    - <empty>
    - <proc[Prefix_Menu_ItemProc].context[poleis.prefix.scholar]>
    flags:
        prefix: <&color[#ff6347]>Sc<&color[#ff6a3e]>h<&color[#ff7234]>o<&color[#ff7b28]>l<&color[#ff831a]>a<&color[#ff8c00]>r
        permission: poleis.prefix.scholar

Item_Philosopher_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&gradient[from=#ff8c00;to=#ffd700]>Philosopher
    lore:
    - <empty>
    - <&f>Prefix for the Philosopher Rank
    - <empty>
    - <proc[Prefix_Menu_ItemProc].context[poleis.prefix.philosopher]>
    flags:
        prefix: <&color[#ff8c00]>Ph<&color[#ff9400]>i<&color[#ff9d00]>l<&color[#ffa500]>o<&color[#ffae00]>s<&color[#ffb600]>o<&color[#ffbe00]>p<&color[#ffc700]>h<&color[#ffcf00]>e<&color[#ffd700]>r
        permission: poleis.prefix.philosopher

Item_Shaman_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&gradient[from=#ffd700;to=#556b2f]>Shaman
    lore:
    - <empty>
    - <&f>Prefix for the Shaman Rank
    - <empty>
    - <proc[Prefix_Menu_ItemProc].context[poleis.prefix.shaman]>
    flags:
        prefix: <&color[#ffd700]>Sh<&color[#cabe1a]>a<&color[#9da327]>m<&color[#75872d]>a<&color[#556b2f]>n
        permission: poleis.prefix.shaman

Item_Muse_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&gradient[from=#556b2f;to=#32cd32]>Muse
    lore:
    - <empty>
    - <&f>Prefix for the Muse Rank
    - <empty>
    - <proc[Prefix_Menu_ItemProc].context[poleis.prefix.muse]>
    flags:
        prefix: <&color[#556b2f]>Mu<&color[#589a2b]>s<&color[#32cd32]>e
        permission: poleis.prefix.muse

Item_Seer_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&gradient[from=#32cd32;to=#7868ee]>Seer
    lore:
    - <empty>
    - <&f>Prefix for the Seer Rank
    - <empty>
    - <proc[Prefix_Menu_ItemProc].context[poleis.prefix.seer]>
    flags:
        prefix: <&color[#31ca31]>S<&color[#49b683]>e<&color[#5ba0ad]>e<&color[#6a88cf]>r
        permission: poleis.prefix.seer

Item_Oracle_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&gradient[from=#7868ee;to=#00bfff]>Oracle
    lore:
    - <empty>
    - <&f>Prefix for the Oracle Rank
    - <empty>
    - <proc[Prefix_Menu_ItemProc].context[poleis.prefix.oracle]>
    flags:
        prefix: <&color[#7868ee]>Or<&color[#4d83fd]>a<&color[#049aff]>c<&color[#00aeff]>l<&color[#00bfff]>e
        permission: poleis.prefix.oracle

Item_DemiDeity_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&gradient[from=#00bfff;to=#9932cc]>DemiDeity
    lore:
    - <empty>
    - <&f>Prefix for the DemiDeity Rank
    - <empty>
    - <proc[Prefix_Menu_ItemProc].context[poleis.prefix.demideity]>
    flags:
        prefix: <&color[#00bfff]>De<&color[#00b2ff]>m<&color[#00a3ff]>i<&color[#0093ff]>D<&color[#4181fc]>e<&color[#646cf1]>i<&color[#8154e1]>t<&color[#9932cc]>y
        permission: poleis.prefix.demideity

Item_Deity_Prefix:
    type: item
    debug: false
    material: name_tag
    display name: <&gradient[from=#9932cc;to=#c30df7]>Deity
    lore:
    - <empty>
    - <&f>Prefix for the Deity Rank
    - <empty>
    - <proc[Prefix_Menu_ItemProc].context[poleis.prefix.deity]>
    flags:
        prefix: <&color[#9932cc]>De<&color[#a62cdb]>i<&color[#b422e9]>t<&color[#c30df7]>y
        permission: poleis.prefix.deity

# Event Handling
Prefix_Menu_Handler:
    type: world
    debug: false
    events:
        on player clicks in Ranks_Menu:
        - determine passively cancelled
        - define player <player.flag[target_player]>
        - define playername <[player].name>
        - if <context.item.has_flag[prefix]> && <[player].has_permission[<context.item.flag[permission]>]>:
            - if <player.has_permission[poleis.staff]>:
                - execute as_server "lp user <[playername]> meta setprefix <&b>*<context.item.flag[prefix]>" silent
                - narrate "<&color[#87CEEB]>Set <[playername]>'s prefix to <&b>*<context.item.flag[prefix].parse_color>"
            - else:
                - execute as_server "lp user <[playername]> meta setprefix <context.item.flag[prefix]>" silent
                - narrate "<&color[#87CEEB]>Set <[playername]>'s prefix to <context.item.flag[prefix].parse_color>"
            - inventory close
            - flag <player> target_player:!
        on player drags in Ranks_Menu:
        - determine passively cancelled

Prefix_Menu_ItemProc:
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