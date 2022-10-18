AntiBotHandler:
    type: world
    debug: false
    events:
        on player joins:
        - flag server Players.<player.ip_address.after[/]>.<player> expire:<util.random.int[20].to[45]>m
        - if <server.flag[Players.<player.ip_address.after[/]>].size> >= 5:
            - execute as_server "litebans:ipban <player.name> Too many accounts!"