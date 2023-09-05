Prefix_MainMenu_Command:
    type: command
    name: prefix
    debug: false
    description: Change your prefix
    usage: /prefix [<&lt>player<&gt>]
    aliases:
    - suffix
    - titles
    permission: poleis.user.prefix
    tab completions:
        1: <player.has_permission[poleis.user.prefix.others].if_true[<server.online_players.parse[name]>].if_false[<empty>]>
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
    - inventory open destination:Prefix_MainMenu

Prefix_MainMenu:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    definitions:
      name: item
    title: Manage Prefix for <player.flag[target_player].name>
    slots:
    - [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Nothing]
    - [Prefix_MainMenu_Nothing] [] [Prefix_MainMenu_Titles] [] [Prefix_MainMenu_Icons] [] [Prefix_MainMenu_Ranks] [] [Prefix_MainMenu_Nothing]
    - [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Reset] [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Nothing] [Prefix_MainMenu_Nothing]

Prefix_MainMenu_Handler:
    type: world
    debug: false
    events:
        on player joins flagged:target_player:
        - flag <player> target_player:!
        on player clicks Prefix_MainMenu_Icons in Prefix_MainMenu:
        - inventory open d:Icons_Menu
        on player clicks Prefix_MainMenu_Titles in Prefix_MainMenu:
        - inventory open d:Titles_Menu
        on player clicks Prefix_MainMenu_Ranks in Prefix_MainMenu:
        - inventory open d:Ranks_Menu
        on player clicks Prefix_MainMenu_Reset in Prefix_MainMenu:
        - define player <player.flag[target_player]>
        - define playername <[player].name>
        - execute as_server "lp user <[playername]> meta clear prefixes" silent
        - execute as_server "lp user <[playername]> meta clear suffixes" silent
        - narrate "<&color[#87CEEB]>Reset <[playername]>'s Prefix"
        - inventory close
        - flag <player> target_player:!
        on player clicks Prefix_MainMenu_ReturnTo in inventory:
        - inventory open d:Prefix_MainMenu

## Item Definitions
Prefix_MainMenu_Nothing:
    type: item
    debug: false
    material: gray_stained_glass_pane

Prefix_MainMenu_Icons:
    type: item
    debug: false
    material: emerald_block
    display name: <&d>Icons
    lore:
    - <empty>
    - <&color[#87ceeb]>Click to equip icons!

Prefix_MainMenu_Titles:
    type: item
    debug: false
    material: writable_book
    display name: <&d>Titles
    lore:
    - <empty>
    - <&color[#87ceeb]>Click to equip titles!

Prefix_MainMenu_Ranks:
    type: item
    debug: false
    material: name_tag
    display name: <&d>Ranks
    lore:
    - <empty>
    - <&color[#87ceeb]>Click to equip rank titles!

Prefix_MainMenu_Reset:
    type: item
    debug: false
    material: barrier
    display name: <&f>Reset Prefix

Prefix_MainMenu_ReturnTo:
    type: item
    debug: false
    material: structure_void
    display name: <&f>Return to Main Menu