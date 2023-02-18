StopCommand:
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
    - narrate "<server.flag[ServerName]> <&7>» <&c>The server is being restarted" targets:<[players]>
    - adjust <[players]> send_to:hub
    - wait 5t
    - adjust server shutdown