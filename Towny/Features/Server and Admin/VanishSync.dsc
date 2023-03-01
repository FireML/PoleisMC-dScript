VanishSync:
    type: world
    debug: false
    events:
        on cmi player vanish flagged:!NoFire:
        - execute as_player "pets deactivate" if:<player.is_online>
        - flag <player> Vanished
        - bungee <bungee.list_servers.exclude[<bungee.server>]>:
            - if <player.exists>:
                - flag <player> Vanished
                - flag <player> NoFire
                - execute as_server "cmi vanish <player.name> on"
                - flag <player> NoFire:!

        on cmi player unvanish flagged:!NoFire:
        - flag <player> Vanished:!
        - bungee <bungee.list_servers.exclude[<bungee.server>]>:
            - if <player.exists>:
                - flag <player> Vanished:!
                - flag <player> NoFire
                - execute as_server "cmi vanish <player.name> off"
                - flag <player> NoFire:!

        on tab complete:
        - stop if:<context.server>
        - stop if:<player.has_permission[cmi.seevanished]>
        - determine <context.completions.exclude[<server.online_players.filter[has_flag[Vanished]].parse[name]>]>

        on player completes advancement flagged:vanished:
        - determine NO_MESSAGE

        after player login flagged:Vanished:
        - execute as_player "pets deactivate"