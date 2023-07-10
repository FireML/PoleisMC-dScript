ShutdownKick:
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
    - kick <[players]> "reason:<server.flag[ServerName]> <&7>» <&c>The Hub Server is restarting"
    - ~discordmessage id:Assistant channel:1036364849195790357 "> Hub Server Offline"
    - wait 5t
    - adjust server shutdown