AntiBotHandler:
    type: world
    debug: false
    events:
        after player joins:
        - define ip <player.ip_address.after[/]>
        - flag server AntiBot.<[ip]>:->:<player> expire:<util.random.int[20].to[45]>m if:<server.flag[AntiBot.<[ip]>].if_null[<list>].contains[<player>].not>
        - if <server.flag[AntiBot.<[ip]>].if_null[<list>].size> >= 5:
            - execute as_server "litebans:ipban <player.name> Too many accounts!"
