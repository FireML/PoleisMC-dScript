TempFlight_Command:
    type: command
    name: tempflight
    description: Does something
    usage: /tempflight
    aliases:
    - tflight
    - tfly
    permission: dscript.mycmd
    script:
    - narrate Hello!

TempFlight_Handler:
    type: world
    events:
        on cmi command:
        # Stops if a player didn't execute the command
        - stop if:<context.source_type.equals[player].not>
        # Stops if the command isn't /cmi fly
        - stop if:<context.args.get[1].if_null[null].equals[fly].not>
        # Checks for permission or flight time
        - if <player.has_permission[cmi.command.fly].not> || <player.flag[FlightTime]> <= 0:
            - narrate "<&c>You don't have permission, or you have no flight time!"
            - determine fulfilled
        on delta time secondly:
        - foreach <server.online_players.filter[is_flying].filter[has_permission[cmi.command.fly].not]> as:__player:
            - flag <player> FlightTime:--
            - if <player.flag[FlightTime]> == 0:
                - adjust <player> can_fly:false