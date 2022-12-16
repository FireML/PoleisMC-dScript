Narrate_Command:
    type: command
    debug: false
    name: narrate
    description: Does something
    usage: /narrate
    tab completions:
      1: <server.online_players.filter[has_flag[Vanished].not].parse[name]>
      2: <&lb>message<&rb>
    permission: poleis.admin.narrate
    script:
    - if <context.args.is_empty>:
        - narrate "<&c>Command is invalid"
        - stop
    - define target <server.match_player[<context.args.get[1]>].if_null[null]>
    - if <[target]> == null:
        - narrate "<&c>Target is invalid or no target was specified"
        - stop
    - define message <context.args.get[2].to[last].separated_by[<&nbsp>].if_null[null]>
    - if <[message]> == null:
        - narrate "<&c>Message is Invalid"
        - stop
    - define finalmessage <proc[TranslateCMIHex].context[<[message]>].parse_color>
    - narrate <[finalmessage]> targets:<[target]>