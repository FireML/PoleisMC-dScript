StopCommand:
    type: command
    debug: false
    name: stop
    description: Stops the server
    usage: /stop
    permission: poleis.admin.stop
    script:
    - define players <server.online_players>
    - narrate "<server.flag[ServerName]> <&7>» <&c>The server is being restarted" targets:<[players]>
    - adjust <[players]> send_to:hub
    - wait 5t
    - adjust server shutdown

RestartCommand:
    type: command
    debug: false
    name: restart
    description: Restarts the server
    usage: /restart
    permission: poleis.admin.restart
    script:
    - define players <server.online_players>
    - narrate "<server.flag[ServerName]> <&7>» <&c>The server is being restarted" targets:<[players]>
    - adjust <[players]> send_to:hub
    - wait 5t
    - adjust server restart