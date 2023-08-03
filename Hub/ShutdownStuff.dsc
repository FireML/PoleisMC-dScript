ShutdownKick:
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
    - kick <[players]> "reason:<server.flag[ServerName]> <&7>» <&c>The Hub Server is restarting"
    - flag server norestart:!
    - ~discordmessage id:Assistant channel:1036364849195790357 "> Hub Server Offline"
    - wait 5t
    - adjust server shutdown

ShutdownKick_Handler:
    type: world
    events:
        after server start:
        - flag server norestart:!