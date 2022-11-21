DisposeFilterCMD:
    type: command
    debug: false
    name: disposefilter
    aliases:
    - trashfilter
    description: Allows you to protect items when using /dispose
    usage: /disposefilter [add/remove/toggle] [item]
    tab completions:
      1: add|remove|toggle
      2: <context.args.get[1].equals[add].if_true[<server.material_types.parse[name]>].if_false[<context.args.get[1].equals[remove].if_true[<player.flag[DisposeFilter].if_null[<empty>]>].if_false[<empty>]>]>
    permission: poleis.user.disposefilter
    script:
    - if <context.args.size> == 0:
        - if <player.has_flag[DisposeFilterEnabled]>:
            - flag <player> DisposeFilterEnabled:!
            - narrate "<&b>Disabled the Dispose Filter"
            - stop
        - else:
            - flag <player> DisposeFilterEnabled
            - narrate "<&b>Enabled the Dispose Filter"
            - stop
    - if <context.args.get[1].if_null[null]> == null:
        - narrate "<&b>Usage<&co> <&a>/<context.alias> add/remove/toggle"
        - stop
    - define item <context.args.get[2].if_null[null].to_lowercase>
    - if <[item]> == null && <context.args.get[1]> != toggle:
        - narrate "<&c>Please specify an item"
        - stop
    - choose <context.args.first>:
        - case add:
            - if <player.flag[DisposeFilter].if_null[null].contains[<[item]>]>:
                - narrate "<&c>This item is already part of the filter"
                - stop
            - flag <player> DisposeFilter:->:<[item]>
            - narrate "<&b>Added <&6><[item]> <&b>to your filter"

        - case remove:
            - if <player.flag[DisposeFilter].if_null[null].contains[<[item]>].not>:
                - narrate "<&c>This item is not part of the filter"
                - stop
            - flag <player> DisposeFilter:<-:<[item]>
            - narrate "<&b>Removed <&6><[item]> <&b>from your filter"

        - case toggle:
            - if <player.has_flag[DisposeFilterEnabled]>:
                - flag <player> DisposeFilterEnabled:!
                - narrate "<&b>Disabled the Dispose Filter"
            - else:
                - flag <player> DisposeFilterEnabled
                - narrate "<&b>Enabled the Dispose Filter"
        - default:
            - narrate "<&b>Usage<&co> <&a>/<context.alias> add/remove/toggle"

DisposeCommand:
    type: command
    debug: false
    name: dispose
    aliases:
    - trash
    description: Allows you to destroy items using a GUI
    usage: /dispose
    permission: poleis.user.dispose
    script:
    - inventory open d:DisposeGUI

DisposeHandler:
    type: world
    debug: false
    events:
        on player closes DisposeGUI flagged:DisposeFilterEnabled:
        - define contents <context.inventory.list_contents>
        - foreach <[contents]> as:FilterCheck:
            - if <player.flag[DisposeFilter].contains[<[FilterCheck].material.name>]>:
                - give <[FilterCheck]> to:<player.inventory>

DisposeGUI:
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
