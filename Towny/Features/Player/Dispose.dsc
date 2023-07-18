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
            - if <player.flag[DisposeFilter.items].contains[<[FilterCheck].with[quantity=1]>]>:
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

    # Toggle if not add/remove
    - if <context.args.get[1].if_null[null]> != add && <context.args.get[1].if_null[null]> != remove:
        - if <player.has_flag[DisposeFilter.enabled]>:
            - flag <player> DisposeFilter.enabled:!
            - narrate "<server.flag[ServerName]> <&7>» <&color[#87CEEB]>Disabled the Dispose Filter"
            - stop
        - else:
            - flag <player> DisposeFilter.enabled
            - narrate "<server.flag[ServerName]> <&7>» <&color[#87CEEB]>Enabled the Dispose Filter"
            - stop

    # Get the Item
    - define arg2 <context.args.get[2].if_null[null]>
    - define item <item[<[arg2]>]>
    - if <[item].exists.not>:
        - narrate "<server.flag[ServerName]> <&7>» <&c>Please specify a valid item"
        - stop

    # Add/Remove
    - if <context.args.get[1]> == add:
        - if <player.flag[DisposeFilter.items].if_null[null].contains[<[item]>]>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>This item is already part of the filter"
            - stop
        - flag <player> DisposeFilter.items:->:<[item]>
        - narrate "<server.flag[ServerName]> <&7>» <&color[#87CEEB]>Added <&6><[item].display.if_null[<[item].material.name>].hover_item[<[item]>]> <&color[#87CEEB]>to your filter"
    - if <context.args.get[1]> == remove:
        - if <player.flag[DisposeFilter.items].if_null[null].contains[<[item]>].not>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>This item is not part of the filter"
            - stop
        - flag <player> DisposeFilter.items:<-:<[item]>
        - narrate "<server.flag[ServerName]> <&7>» <&color[#87CEEB]>Removed <&6><[item].display.if_null[<[item].material.name>].hover_item[<[item]>]> <&color[#87CEEB]>from your filter"

DisposeFilter_TabComplete:
    type: procedure
    debug: false
    definitions: arg|player
    script:
    - determine <empty> if:<[player].exists.not>
    - determine <empty> if:<[arg].exists.not>
    - if <[arg]> == add:
        - determine <server.material_types.exclude[<player.flag[DisposeFilter.items].if_null[<list>].parse[material]>].parse[name]>
    - else if <[arg]> == remove:
        - determine <[player].flag[DisposeFilter.items].if_null[<empty>]>
    - else:
        - determine <empty>