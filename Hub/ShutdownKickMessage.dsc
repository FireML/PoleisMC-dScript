ShutdownKickMessage:
    type: world
    debug: false
    events:
        on stop|restart command:
        - define players <server.online_players>
        - kick <[players]> "reason:<server.flag[ServerName]> <&7>» <&c>The Hub Server is Restarting"
        - adjust <[players]> send_to:hub