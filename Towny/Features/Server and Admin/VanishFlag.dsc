VanishFlag:
    type: world
    debug: false
    events:
        # Runs when a CMI Command is Executed
        on cmi command:
        - ratelimit <script> 5t
        # Stops if the command isn't /cmi vanish
        - stop if:<context.args.get[1].if_null[null].equals[vanish].not>
        - stop if:<context.source_type.equals[player].not>
        # Check for target name
        - define target <server.match_offline_player[<context.args.get[2].if_null[null]>].if_null[null]>
        # If none specified, use player's name
        - if <[target]> == null:
            - if <player.has_flag[Vanished]>:
                - bungee <bungee.list_servers>:
                    - execute as_server "cmi vanish <player.name> off"
                    - flag <player> Vanished:!
            - else:
                - bungee <bungee.list_servers>:
                    - execute as_server "cmi vanish <player.name> on"
                    - flag <player> Vanished
        - else:
            - stop if:<[target].name.equals[<context.args.get[2]>].not>
            - if <[target].has_flag[Vanished]>:
                - bungee <bungee.list_servers>:
                    - execute as_server "cmi vanish <[target].name> off"
                    - flag <[target]> Vanished:!
            - else:
                - bungee <bungee.list_servers>:
                    - execute as_server "cmi vanish <[target].name> on"
                    - flag <[target]> Vanished

        on tab complete:
        - stop if:<context.server>
        - stop if:<player.has_permission[cmi.seevanished]>
        - determine <context.completions.exclude[<server.online_players.filter[has_flag[Vanished]].parse[name]>]>

        on player completes advancement flagged:vanished:
        - determine NO_MESSAGE