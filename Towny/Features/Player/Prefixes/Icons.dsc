Icons_Menu:
    type: inventory
    debug: false
    inventory: CHEST
    title: Suffix: <player.flag[target_player].name>
    size: 45
    procedural items:
        - define items <list[Item_LegacyDonator_Suffix|Item_Agesander_Suffix|Item_Archaeologist_Suffix|Item_Architect_Suffix|Item_Aristos_Suffix|Item_Blacksmith_Suffix|Item_Chef_Suffix|Item_Chemist_Suffix|Item_Explorer_Suffix|Item_Farmer_Suffix|Item_Miner_Suffix|Item_Seafarer_Suffix|Item_Tekton_Suffix|Item_Voidkhaos_Suffix]>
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
    mechanisms:
        hides: all
    display name: <&6>Legacy Donator Icon
    lore:
    - <empty>
    - <&a>✵
    - <&f>Received by Legacy Donators
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.legacydonator]>
    flags:
        Suffix: <&a>✵
        permission: poleis.suffix.legacydonator

Item_Agesander_Suffix:
    type: item
    debug: false
    material: glowstone
    mechanisms:
        hides: all
    display name: <&6>Agesander Level 100 Icon
    lore:
    - <empty>
    - <&color[#f0551a]>🔥
    - <&f>Received by reaching Agesander Level 100
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.agesander100]>
    flags:
        Suffix: <&color[#f0551a]>🔥
        permission: poleis.suffix.agesander100

Item_Archaeologist_Suffix:
    type: item
    debug: false
    material: diamond_shovel
    mechanisms:
        hides: all
    display name: <&6>Archaeologist Level 100 Icon
    lore:
    - <empty>
    - <&color[#b56e28]>⛰
    - <&f>Received by reaching Archaeologist Level 100
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.archaeologist100]>
    flags:
        Suffix: <&color[#b56e28]>⛰
        permission: poleis.suffix.archaeologist100

Item_Architect_Suffix:
    type: item
    debug: false
    material: brick_stairs
    mechanisms:
        hides: all
    display name: <&6>Architect Level 100 Icon
    lore:
    - <empty>
    - <&color[#9c17a6]>🏗
    - <&f>Received by reaching Architect Level 100
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.architect100]>
    flags:
        Suffix: <&color[#9c17a6]>🏗
        permission: poleis.suffix.architect100

Item_Aristos_Suffix:
    type: item
    debug: false
    material: beehive
    mechanisms:
        hides: all
    display name: <&6>Aristos Level 100 Icon
    lore:
    - <empty>
    - <&color[#eba937]>🐝
    - <&f>Received by reaching Aristos Level 100
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.aristos100]>
    flags:
        Suffix: <&color[#eba937]>🐝
        permission: poleis.suffix.aristos100

Item_Blacksmith_Suffix:
    type: item
    debug: false
    material: furnace
    mechanisms:
        hides: all
    display name: <&6>Blacksmith Level 100 Icon
    lore:
    - <empty>
    - <&color[#c4a602]>🛠
    - <&f>Received by reaching Blacksmith Level 100
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.blacksmith100]>
    flags:
        Suffix: <&color[#c4a602]>🛠
        permission: poleis.suffix.blacksmith100

Item_Chef_Suffix:
    type: item
    debug: false
    material: cooked_beef
    mechanisms:
        hides: all
    display name: <&6>Chef Level 100 Icon
    lore:
    - <empty>
    - <&color[#b09f71]>🍴
    - <&f>Received by reaching Chef Level 100
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.chef100]>
    flags:
        Suffix: <&color[#b09f71]>🍴
        permission: poleis.suffix.chef100

Item_Chemist_Suffix:
    type: item
    debug: false
    material: brewing_stand
    mechanisms:
        hides: all
    display name: <&6>Chemist Level 100 Icon
    lore:
    - <empty>
    - <&color[#de5273]>🧪
    - <&f>Received by reaching Chemist Level 100
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.chemist100]>
    flags:
        Suffix: <&color[#de5273]>🧪
        permission: poleis.suffix.chemist100

Item_Explorer_Suffix:
    type: item
    debug: false
    material: leather_boots
    mechanisms:
        hides: all
    display name: <&6>Explorer Level 100 Icon
    lore:
    - <empty>
    - <&color[#1e8005]>🏹
    - <&f>Received by reaching Explorer Level 100
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.explorer100]>
    flags:
        Suffix: <&color[#1e8005]>🏹
        permission: poleis.suffix.explorer100

Item_Farmer_Suffix:
    type: item
    debug: false
    material: composter
    mechanisms:
        hides: all
    display name: <&6>Farmer Level 100 Icon
    lore:
    - <empty>
    - <&color[#07ab80]>🐔
    - <&f>Received by reaching Farmer Level 100
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.farmer100]>
    flags:
        Suffix: <&color[#07ab80]>🐔
        permission: poleis.suffix.farmer100


Item_Miner_Suffix:
    type: item
    debug: false
    material: diamond_pickaxe
    mechanisms:
        hides: all
    display name: <&6>Miner Level 100 Icon
    lore:
    - <empty>
    - <&color[#858177]>⛏
    - <&f>Received by reaching Miner Level 100
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.miner100]>
    flags:
        Suffix: <&color[#858177]>⛏
        permission: poleis.suffix.miner100

Item_Seafarer_Suffix:
    type: item
    debug: false
    material: fishing_rod
    mechanisms:
        hides: all
    display name: <&6>Seafarer Level 100 Icon
    lore:
    - <empty>
    - <&color[#0cfafa]>🎣
    - <&f>Received by reaching Seafarer Level 100
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.seafarer100]>
    flags:
        Suffix: <&color[#0cfafa]>🎣
        permission: poleis.suffix.seafarer100

Item_Tekton_Suffix:
    type: item
    debug: false
    material: birch_log
    mechanisms:
        hides: all
    display name: <&6>Tekton Level 100 Icon
    lore:
    - <empty>
    - <&color[#69522c]>🪓
    - <&f>Received by reaching Tekton Level 100
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.tekton100]>
    flags:
        Suffix: <&color[#69522c]>🪓
        permission: poleis.suffix.tekton100

Item_Voidkhaos_Suffix:
    type: item
    debug: false
    material: dragon_breath
    mechanisms:
        hides: all
    display name: <&6>VoidKhaos Level 100 Icon
    lore:
    - <empty>
    - <&color[#72017a]>✨
    - <&f>Received by reaching VoidKhaos Level 100
    - <empty>
    - <proc[Suffix_Menu_ItemProc].context[poleis.suffix.voidkhaos100]>
    flags:
        Suffix: <&color[#72017a]>✨
        permission: poleis.suffix.voidkhaos100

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
