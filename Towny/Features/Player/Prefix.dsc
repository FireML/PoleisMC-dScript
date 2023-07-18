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
        - flag <player> target_player:<[target_player]>
    - else:
        - flag <player> target_player:<player>
    - inventory open destination:Prefix_Menu

Prefix_Menu:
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
        prefix: &x&8&b&0&0&0&0Mo&x&a&7&2&0&1&2r&x&c&4&3&8&2&4t&x&e&1&4&d&3&5a&x&f&f&6&3&4&7l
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
        prefix: §x§f§f§6§3§4§7Sc§x§f§f§6§a§3§eh§x§f§f§7§2§3§4o§x§f§f§7§b§2§8l§x§f§f§8§3§1§aa§x§f§f§8§c§0§0r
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
        prefix: §x§f§f§8§c§0§0Ph§x§f§f§9§4§0§0i§x§f§f§9§d§0§0l§x§f§f§a§5§0§0o§x§f§f§a§e§0§0s§x§f§f§b§6§0§0o§x§f§f§b§e§0§0p§x§f§f§c§7§0§0h§x§f§f§c§f§0§0e§x§f§f§d§7§0§0r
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
        prefix: §x§f§f§d§7§0§0Sh§x§c§a§b§e§1§aa§x§9§d§a§3§2§7m§x§7§5§8§7§2§da§x§5§5§6§b§2§fn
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
        prefix: §x§5§5§6§b§2§fMu§x§5§8§9§a§2§bs§x§3§2§c§d§3§2e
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
        prefix: §x§3§2§c§d§3§2Se§x§0§0§b§5§f§5e§x§7§8§6§8§e§er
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
        prefix: §x§7§8§6§8§e§eOr§x§4§d§8§3§f§da§x§0§4§9§a§f§fc§x§0§0§a§e§f§fl§x§0§0§b§f§f§fe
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
        prefix: §x§0§0§b§f§f§fDe§x§0§0§b§2§f§fm§x§0§0§a§3§f§fi§x§0§0§9§3§f§fD§x§4§1§8§1§f§ce§x§6§4§6§c§f§1i§x§8§1§5§4§e§1t§x§9§9§3§2§c§cy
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
        prefix: §x§9§9§3§2§c§cDe§x§a§6§2§c§d§bi§x§b§4§2§2§e§9t§x§c§3§0§d§f§7y
        permission: poleis.prefix.deity

# Event Handling
Prefix_Menu_Handler:
    type: world
    debug: false
    events:
        on player clicks in Prefix_Menu:
        - determine passively cancelled
        - define player <player.flag[target_player]>
        - define playername <[player].name>
        - if <context.item.has_flag[prefix]> && <[player].has_permission[<context.item.flag[permission]>]>:
            - if <player.in_group[helper]>:
                - execute as_server "lp user <[playername]> meta setprefix <&b>*<context.item.flag[prefix]>" silent
                - narrate "<&color[#87CEEB]>Set <[playername]>'s prefix to <&b>*<context.item.flag[prefix].parse_color>"
            - else:
                - execute as_server "lp user <[playername]> meta setprefix <context.item.flag[prefix]>" silent
                - narrate "<&color[#87CEEB]>Set <[playername]>'s prefix to <context.item.flag[prefix].parse_color>"
            - inventory close
            - flag <player> target_player:!
        - else if <context.item.has_flag[clear]>:
            - execute as_server "lp user <[playername]> meta clear prefixes" silent
            - narrate "<&color[#87CEEB]>Reset <[playername]>'s prefix"
            - inventory close
            - flag <player> target_player:!
        on player drags in Prefix_Menu:
        - determine passively cancelled
        on player closes Prefix_Menu:
        - flag <player> target_player:!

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