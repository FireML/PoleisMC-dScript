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
    - wait 5t
    - adjust server shutdown