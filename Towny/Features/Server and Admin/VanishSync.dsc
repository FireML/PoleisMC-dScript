VanishSync:
    type: world
    debug: false
    events:
        on cmi player vanish flagged:!NoFire:
        - define player <player>
        - bungee <bungee.list_servers.exclude[<bungee.server>]>:
            - if <[player].exists>:
                - flag <[player]> NoFire
                - adjust <[player]> is_cmi_vanished:true
                - flag <[player]> NoFire:!

        on cmi player unvanish flagged:!NoFire:
        - define player <player>
        - bungee <bungee.list_servers.exclude[<bungee.server>]>:
            - if <[player].exists>:
                - flag <[player]> NoFire
                - adjust <[player]> is_cmi_vanished:false
                - flag <[player]> NoFire:!

        on tab complete:
        - stop if:<context.server>
        - stop if:<player.has_permission[cmi.seevanished]>
        - determine <context.completions.exclude[<server.online_players.filter[is_cmi_vanished].parse[name]>]>

        on player completes advancement:
        - if <player.is_cmi_vanished>:
            - determine NO_MESSAGE

        after player login:
        - wait 5t
        - if <player.is_cmi_vanished>:
            - execute as_player "pets deactivate"