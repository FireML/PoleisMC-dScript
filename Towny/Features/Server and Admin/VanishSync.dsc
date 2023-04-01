VanishSync:
    type: world
    debug: false
    events:
        on cmi player vanish flagged:!NoFire:
        - execute as_player "pets deactivate" if:<player.is_online>
        - bungee <bungee.list_servers.exclude[<bungee.server>]>:
            - if <player.exists>:
                - flag <player> NoFire
                - execute as_server "cmi vanish <player.name> on"
                - flag <player> NoFire:!

        on cmi player unvanish flagged:!NoFire:
        - bungee <bungee.list_servers.exclude[<bungee.server>]>:
            - if <player.exists>:
                - flag <player> NoFire
                - execute as_server "cmi vanish <player.name> off"
                - flag <player> NoFire:!

        on tab complete:
        - stop if:<context.server>
        - stop if:<player.has_permission[cmi.seevanished]>
        - determine <context.completions.exclude[<server.online_players.filter[is_cmi_vanished.not].parse[name]>]>

        on player completes advancement:
        - if <player.is_cmi_vanished>:
            - determine NO_MESSAGE

        after player login:
        - if <player.is_cmi_vanished>:
            - execute as_player "pets deactivate"