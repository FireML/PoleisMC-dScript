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
    - narrate "<server.flag[ServerName]> <&7>» <&c>The Creative Server is restarting" targets:<[players]>
    - wait 1t
    - adjust <[players]> send_to:hub
    - ~discordmessage id:Assistant channel:1036364849195790357 "> Creative Server Offline"
    - wait 5t
    - adjust server shutdown