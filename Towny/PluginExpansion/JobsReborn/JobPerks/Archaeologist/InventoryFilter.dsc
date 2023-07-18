Archaeologist_InventoryFilter_Command:
    type: command
    debug: false
    name: inventoryfilter
    aliases:
    - invfilter
    - filter
    description: Filters items entering your inventory
    usage: /inventoryfilter [add/remove/toggle] [item]
    tab completions:
      1: add|remove|toggle
      2: <context.args.get[1].equals[add].if_true[<server.material_types.parse[name]>].if_false[<context.args.get[1].equals[remove].if_true[<player.flag[InventoryFilter].if_null[<empty>]>].if_false[<empty>]>]>
    permission: poleis.jobperk.archaeologist.1
    permission message: <&c>Sorry, you can't use this command until you are <&e>Archaeologist Level 50.
    script:
    - if <context.args.size> == 0:
        - if <player.has_flag[InventoryFilterEnabled]>:
            - flag <player> InventoryFilterEnabled:!
            - narrate "<&color[#87CEEB]>Disabled the Inventory Filter"
            - stop
        - else:
            - flag <player> InventoryFilterEnabled
            - narrate "<&color[#87CEEB]>Enabled the Inventory Filter"
            - stop
    - if <context.args.get[1].if_null[null]> == null:
        - narrate "/<context.alias> add|remove|toggle" format:usage_format
        - stop
    - define item <context.args.get[2].if_null[null].to_lowercase>
    - if <[item]> == null && <context.args.get[1]> != toggle:
        - narrate "<&c>Please specify an item"
        - stop
    - choose <context.args.first>:
        - case add:
            - if <player.flag[InventoryFilter].if_null[null].contains[<[item]>]>:
                - narrate "<&c>This item is already part of the filter"
                - stop
            - flag <player> InventoryFilter:->:<[item]>
            - narrate "<&color[#87CEEB]>Added <&6><[item]> <&color[#87CEEB]>to your filter"

        - case remove:
            - if <player.flag[InventoryFilter].if_null[<list>].contains[<[item]>].not>:
                - narrate "<&c>This item is not part of the filter"
                - stop
            - flag <player> InventoryFilter:<-:<[item]>
            - narrate "<&color[#87CEEB]>Removed <&6><[item]> <&color[#87CEEB]>from your filter"

        - case toggle:
            - if <player.has_flag[InventoryFilterEnabled]>:
                - flag <player> InventoryFilterEnabled:!
                - narrate "<&color[#87CEEB]>Disabled the Inventory Filter"
            - else:
                - flag <player> InventoryFilterEnabled
                - narrate "<&color[#87CEEB]>Enabled the Inventory Filter"
        - default:
            - narrate "/<context.alias> add|remove|toggle" format:usage_format

Archaeologist_InventoryFilter_Handler:
    type: world
    debug: false
    events:
        on player picks up item flagged:InventoryFilterEnabled:
        - if <player.flag[InventoryFilter].if_null[<list>].contains[<context.item.material.name>]>:
            - determine cancelled