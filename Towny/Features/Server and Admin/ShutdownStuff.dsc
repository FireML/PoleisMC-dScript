ShutdownRedirect:
    type: command
    debug: false
    name: stop
    description: Stops the server
    usage: /stop timer
    tab completions:
      1: timer
    aliases:
    - restart
    permission: poleis.admin.stop
    script:
    - if <context.args.get[1].if_null[null]> == timer:
        - if <server.has_flag[norestart]>:
            - narrate "<&c>A restart is already scheduled"
            - stop
        - flag server norestart
        - announce "<server.flag[ServerName]> <&7>» <&color[#87ceeb]>The server is restarting in 1 Minute"
        - wait 55s
        - announce "<server.flag[ServerName]> <&7>» <&color[#87ceeb]>The server will restart in 5 Seconds"
        - wait 1s
        - announce "<server.flag[ServerName]> <&7>» <&color[#87ceeb]>The server will restart in 4 Seconds"
        - wait 1s
        - announce "<server.flag[ServerName]> <&7>» <&color[#87ceeb]>The server will restart in 3 Seconds"
        - wait 1s
        - announce "<server.flag[ServerName]> <&7>» <&color[#87ceeb]>The server will restart in 2 Seconds"
        - wait 1s
        - announce "<server.flag[ServerName]> <&7>» <&color[#87ceeb]>The server will restart in 1 Seconds"
        - wait 1s
    - define players <server.online_players>
    - flag server ReturnPlayers:<[players]>
    - announce "<server.flag[ServerName]> <&7>» <&c>The Towny Server is restarting"
    - wait 1t
    - flag server norestart:!
    - adjust <[players]> send_to:hub
    - ~discordmessage id:Assistant channel:1036364849195790357 "> Towny Server Offline"
    - customevent id:serverShutdown
    - wait 5t
    - adjust server shutdown

ShutDownRedirect_Handler:
    type: world
    debug: false
    events:
        after server start:
        - flag server norestart:!
        - wait 10s
        - define players <server.flag[ReturnPlayers]>
        - bungee hub:
            - foreach <[players]> as:player:
                - adjust <[player]> send_to:towny if:<[player].is_online>
        - flag server ReturnPlayers:!

DailyRestart_Handler:
    type: world
    debug: false
    events:
        on system time 05:30:
        - announce "<server.flag[ServerName]> <&7>» <&color[#87ceeb]>The server will restart in 30 Minutes"
        - wait 25m
        - announce "<server.flag[ServerName]> <&7>» <&color[#87ceeb]>The server will restart in 5 Minutes"
        - wait 4m
        - announce "<server.flag[ServerName]> <&7>» <&color[#87ceeb]>The server will restart in 1 Minute"
        - wait 55s
        - announce "<server.flag[ServerName]> <&7>» <&color[#87ceeb]>The server will restart in 5 Seconds"
        - wait 1s
        - announce "<server.flag[ServerName]> <&7>» <&color[#87ceeb]>The server will restart in 4 Seconds"
        - wait 1s
        - announce "<server.flag[ServerName]> <&7>» <&color[#87ceeb]>The server will restart in 3 Seconds"
        - wait 1s
        - announce "<server.flag[ServerName]> <&7>» <&color[#87ceeb]>The server will restart in 2 Seconds"
        - wait 1s
        - announce "<server.flag[ServerName]> <&7>» <&color[#87ceeb]>The server will restart in 1 Seconds"
        - wait 1s
        - define players <server.online_players>
        - flag server ReturnPlayers:<[players]>
        - announce "<server.flag[ServerName]> <&7>» <&c>The Towny Server is restarting"
        - wait 1t
        - adjust <[players]> send_to:hub
        - ~discordmessage id:Assistant channel:1036364849195790357 "> Towny Server Offline - Automatic Restart"
        - customevent id:serverShutdown
        - wait 5t
        - adjust server shutdown