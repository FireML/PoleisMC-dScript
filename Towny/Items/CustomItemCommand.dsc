CustomItemCommand:
    type: command
    debug: false
    name: customitem
    description: Gives you or a target player custom items
    usage: /customitem [item] [quantity] [target] -s
    tab completions:
      1: <util.scripts.filter[container_type.equals[item]].parse[name].include[<util.scripts.filter[container_type.equals[book]].parse[name]>]>
      2: <&lb>quantity<&rb>
      3: <server.online_players.filter[has_flag[Vanished].not].parse[name]>
    permission: poleis.admin.customitem
    script:
    - if <context.args.size> == 0:
        - narrate "/customitem [item] [quantity] [target]" format:usage_format
        - stop
    - define possibleitems <util.scripts.filter[container_type.equals[item]].parse[name].include[<util.scripts.filter[container_type.equals[book]].parse[name]>]>
    - define item <context.args.get[1].if_null[null]>
    - if <[possibleitems].contains[<[item]>].not>:
        - narrate "<proc[ServerName]> <&c>You must specify an item"
        - stop
    - define quantity <context.args.get[2].if_null[1]>
    - define quantity 1 if:<[quantity].is_integer.not>
    - if <[quantity]> < 1:
        - narrate "<proc[ServerName]> <&c>Quantity must be 1 or more"
        - stop
    - if <[quantity]> > 64:
        - narrate "<proc[ServerName]> <&c>Quantity must be 64 or less"
        - stop
    - define target <server.match_offline_player[<context.args.get[3].if_null[<player.name>]>]>
    - stop if:<[target].exists.not>
    - stop if:<[target].name.equals[<context.args.get[3].if_null[<player.name>]>].not>
    - repeat <[quantity]>:
        - if <[target].inventory.can_fit[<[item]>]>:
            - give <[item]> to:<[target].inventory>
        - else:
            - drop <[item]> <[target].location>
    - if <context.args.get[4].if_null[null]> != -s:
        - define newitem <item[<[item]>]>
        - narrate "<proc[ServerName]> <&color[#87CEEB]>Given <&6><[target].name> <&b><[quantity]>x <[newitem].display.if_null[<[newitem].material.name>].hover_item[<[newitem]>]>"
        - narrate "<proc[ServerName]> <&color[#87CEEB]>You have been given <&b><[quantity]>x <[newitem].display.if_null[<[newitem].material.name>].hover_item[<[newitem]>]>" targets:<[target]> if:<[target].equals[<player.if_null[null]>].not>