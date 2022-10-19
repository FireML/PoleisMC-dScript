VanishFlag:
    type: world
    debug: false
    events:
        on cmi command:
        - stop if:<context.args.get[1].equals[vanish].not>
        - define arg <context.args.get[2].if_null[null]>
        - if <[arg]> == null:
            - if <player.has_flag[Vanished]>:
                - flag <player> Vanished:!
            - else:
                - flag <player> Vanished
        - else:
            - define target <server.match_offline_player[<context.args.get[2]>].if_null[null]>
            - stop if:<[target].equals[null]>
            - stop if:<[target].name.equals[<context.args.get[2]>].not>
            - if <[target].has_flag[Vanished]>:
                - flag <[target]> Vanished:!
            - else:
                - flag <[target]> Vanished
        on tab complete:
        - if <context.completions.contains[<server.players_flagged[Vanished].parse[name].random.if_null[null]>]>:
            - determine <server.online_players.filter[has_flag[Vanished].not]>