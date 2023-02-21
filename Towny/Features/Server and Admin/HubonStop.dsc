Hub_on_Stop:
    type: world
    debug: false
    events:
        on stop|restart command:
        - define players <server.online_players>
        - narrate "<server.flag[ServerName]> <&7>» <&c>The server is being restarted" targets:<[players]>
        - adjust <[players]> send_to:hub