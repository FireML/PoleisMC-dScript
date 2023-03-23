ShutdownRedirect:
    type: command
    debug: false
    name: stop
    description: Stops the server
    usage: /stop
    aliases:
    - restart
    permission: poleis.admin.stop
    script:
    - define players <server.online_players>
    - flag server ReturnPlayers:<[players]>
    - announce "<server.flag[ServerName]> <&7>» <&c>The Towny Server is restarting"
    - wait 1t
    - adjust <[players]> send_to:hub
    - ~discordmessage id:Assistant channel:1036364849195790357 "> Towny Server Offline"
    - wait 5t
    - adjust server shutdown

ShutDownRedirect_Handler:
    type: world
    debug: false
    events:
        after server start:
        - wait 10s
        - define players <server.flag[ReturnPlayers]>
        - bungee hub:
            - foreach <[players]> as:player:
                - adjust <[player]> send_to:towny if:<[player].is_online>
        - flag server ReturnPlayers:!