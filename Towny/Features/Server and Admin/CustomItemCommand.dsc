CustomItemCommand:
    type: command
    debug: false
    name: customitem
    description: Gives the player a custom item
    usage: /customitem
    tab completions:
      1: <util.scripts.filter[container_type.equals[item]].parse[name]>
    permission: poleis.admin.customitem
    script:
    - if <context.args.size> == 0:
        - narrate "<&c>Please specify an item"
        - stop
    - define item <context.args.get[1]>
    - define quantity <context.args.get[2].if_null[null]>
    - if <util.scripts.filter[container_type.equals[item]].parse[name].contains[<[item]>].if_null[false]>:
        - if <[quantity]> == null:
            - give <[item]>
            - narrate "<&a>You have been given <&b>1x <[item]>"
            - stop
        - if <[quantity]> > 64:
            - narrate "<&c>You must specify 64 or below!"
            - stop
        - if <[quantity].is_integer>:
            - give <[item]> quantity:<[quantity]>
            - narrate "<&a>You have been given <&b><[quantity]>x <[item]>"
            - stop
        - else:
            - narrate "<&c><context.args.get[2]> is not valid!"
            - stop
    - else:
        - narrate "<&c>This is not a custom item!"