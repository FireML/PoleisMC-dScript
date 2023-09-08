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
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server is restarting in 1 Minute"
        - wait 55s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 5 Seconds"
        - wait 1s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 4 Seconds"
        - wait 1s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 3 Seconds"
        - wait 1s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 2 Seconds"
        - wait 1s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 1 Seconds"
        - wait 1s
    - define players <server.online_players>
    - flag server ReturnPlayers:<[players]>
    - announce "<proc[ServerName]> <&c>The Towny Server is restarting"
    - wait 1t
    - flag server norestart:!
    - adjust <[players]> send_to:hub
    - ~discordmessage id:Assistant channel:<proc[CrossChat_Channel]> "> Towny Server Offline"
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
        - wait 3s
        - if <server.has_flag[startEMF]> && <server.online_players.size> >= 5:
            - flag server startEMF:!
            - execute as_server "emf admin competition start 600"

DailyRestart_Handler:
    type: world
    debug: false
    events:
        on system time 05:30:
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 30 Minutes"
        - wait 25m
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 5 Minutes"
        - wait 4m
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 1 Minute"
        - wait 55s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 5 Seconds"
        - wait 1s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 4 Seconds"
        - wait 1s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 3 Seconds"
        - wait 1s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 2 Seconds"
        - wait 1s
        - announce "<proc[ServerName]> <&color[#87ceeb]>The server will restart in 1 Seconds"
        - wait 1s
        - define players <server.online_players>
        - flag server ReturnPlayers:<[players]>
        - announce "<proc[ServerName]> <&c>The Towny Server is restarting"
        - wait 1t
        - adjust <[players]> send_to:hub
        - ~discordmessage id:Assistant channel:<proc[CrossChat_Channel]> "> Towny Server Offline - Automatic Restart"
        - customevent id:serverShutdown
        - flag server startEMF
        - wait 5t
        - adjust server shutdown