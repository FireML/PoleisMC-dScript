VanishFlag:
    type: world
    debug: false
    events:
        # Runs when a CMI Command is Executed
        on cmi command:
        # Stops if the command isn't /cmi vanish
        - stop if:<context.args.get[1].if_null[null].equals[vanish].not>
        # Check if the command should not be auto flagged
        - if <server.has_flag[noautoflag]>:
            - flag server noautoflag:!
            - stop
        # Check for target name
        - define arg <context.args.get[2].if_null[null]>
        # If none specified, use player's name
        - if <[arg]> == null:
            - if <player.has_flag[Vanished]>:
                - flag <player> Vanished:!
                - bungee <bungee.list_servers>:
                    - execute as_server "cmi vanish <player.name> off"
                    - flag server noautoflag
                    - flag <player> Vanished:!
            - else:
                - flag <player> Vanished
                - bungee <bungee.list_servers>:
                    - execute as_server "cmi vanish <player.name> on"
                    - flag server noautoflag
                    - flag <player> Vanished
        - else:
            - define target <server.match_offline_player[<context.args.get[2]>].if_null[null]>
            - stop if:<[target].equals[null]>
            - stop if:<[target].name.equals[<context.args.get[2]>].not>
            - if <[target].has_flag[Vanished]>:
                - flag <[target]> Vanished:!
                - bungee <bungee.list_servers>:
                    - execute as_server "cmi vanish <[target].name> off"
                    - flag server noautoflag
                    - flag <[target]> Vanished:!
            - else:
                - flag <[target]> Vanished
                - bungee <bungee.list_servers>:
                    - execute as_server "cmi vanish <[target].name> on"
                    - flag server noautoflag
                    - flag <[target]> Vanished

        on tab complete:
        - stop if:<context.server>
        - stop if:<player.has_permission[cmi.seevanished]>
        - determine <context.completions.exclude[<server.online_players.filter[has_flag[Vanished]].parse[name]>]>