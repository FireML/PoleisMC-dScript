ShutdownRedirect:
    type: world
    debug: false
    events:
        on stop|restart command:
        - define players <server.online_players>
        - narrate "<server.flag[ServerName]> <&7>» <&c>The Towny Server is Restarting" targets:<[players]>
        - adjust <[players]> send_to:hub