Dispose_Command:
    type: command
    debug: false
    name: dispose
    aliases:
    - trash
    description: Allows you to destroy items using a GUI
    usage: /dispose
    permission: poleis.user.dispose
    script:
    - inventory open d:Dispose_GUI

Dispose_Handler:
    type: world
    debug: false
    events:
        on player closes Dispose_GUI flagged:DisposeFilter.enabled:
        - define contents <context.inventory.list_contents>
        - foreach <[contents]> as:FilterCheck:
            - if <player.flag[DisposeFilter.items].contains[<[FilterCheck].material.name>]>:
                - give <[FilterCheck]> to:<player.inventory>

Dispose_GUI:
    type: inventory
    debug: false
    inventory: chest
    title: <&c>Place all items you don't need
    slots:
    - [] [] [] [] [] [] [] [] []
    - [] [] [] [] [] [] [] [] []
    - [] [] [] [] [] [] [] [] []
    - [] [] [] [] [] [] [] [] []
    - [] [] [] [] [] [] [] [] []
    - [] [] [] [] [] [] [] [] []

DisposeFilter_Command:
    type: command
    debug: false
    name: disposefilter
    aliases:
    - trashfilter
    description: Allows you to protect items when using /dispose
    usage: /disposefilter [add/remove/toggle] [item]
    tab completions:
      1: add|remove|toggle
      2: <proc[DisposeFilter_TabComplete].context[<context.args.first>|<player>]>
    permission: poleis.user.disposefilter
    script:
    - stop if:<context.source_type.equals[player].not>
    - if <context.args.size> == 0:
        - if <player.has_flag[DisposeFilter.enabled]>:
            - flag <player> DisposeFilter.enabled:!
            - narrate "<&color[#87CEEB]>Disabled the Dispose Filter"
            - stop
        - else:
            - flag <player> DisposeFilter.enabled
            - narrate "<&color[#87CEEB]>Enabled the Dispose Filter"
            - stop
    - if <context.args.get[1].if_null[null]> == null:
        - narrate "/<context.alias> add/remove/toggle" format:usage_format
        - stop
    - define item <context.args.get[2].if_null[null].to_lowercase>
    - if <[item]> == null && <context.args.get[1]> != toggle:
        - narrate "<&c>Please specify an item"
        - stop
    - choose <context.args.first>:
        - case add:
            - if <player.flag[DisposeFilter.items].if_null[null].contains[<[item]>]>:
                - narrate "<&c>This item is already part of the filter"
                - stop
            - flag <player> DisposeFilter.items:->:<[item]>
            - narrate "<&color[#87CEEB]>Added <&6><[item]> <&color[#87CEEB]>to your filter"

        - case remove:
            - if <player.flag[DisposeFilter.items].if_null[null].contains[<[item]>].not>:
                - narrate "<&c>This item is not part of the filter"
                - stop
            - flag <player> DisposeFilter.items:<-:<[item]>
            - narrate "<&color[#87CEEB]>Removed <&6><[item]> <&color[#87CEEB]>from your filter"

        - case toggle:
            - if <player.has_flag[DisposeFilter.enabled]>:
                - flag <player> DisposeFilter.enabled:!
                - narrate "<&color[#87CEEB]>Disabled the Dispose Filter"
            - else:
                - flag <player> DisposeFilter.enabled
                - narrate "<&color[#87CEEB]>Enabled the Dispose Filter"
        - default:
            - narrate "/<context.alias> add/remove/toggle" format:usage_format

DisposeFilter_TabComplete:
    type: procedure
    debug: false
    definitions: arg|player
    script:
    - determine <empty> if:<[player].exists.not>
    - determine <empty> if:<[arg].exists.not>
    - if <[arg]> == add:
        - determine <server.material_types.parse[name]>
    - else if <[arg]> == remove:
        - determine <[player].flag[DisposeFilter.items].if_null[<empty>]>
    - else:
        - determine <empty>