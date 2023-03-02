NicknameSync:
    type: world
    debug: false
    events:
        on cmi player changes nickname flagged:!NoFire:
        - define nickname <context.nickname>
        - bungee <bungee.list_servers.exclude[<bungee.server>]>:
            - if <player.exists>:
                - flag <player> NoFire
                - execute as_server "cmi nick <[nickname]> <player.name>"
                - flag <player> NoFire:!