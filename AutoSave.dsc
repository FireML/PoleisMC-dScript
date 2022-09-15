# AutoSave Script
# Written by FireML

AutoSave:
    type: world
    debug: false
    events:
        on delta time minutely every:3:
        - adjust server save
        - adjust server save_citizens

StopCommand:
    type: command
    name: stop
    description: Stops/Restarts the server
    usage: /stop
    aliases:
    - restart
    permission: redacted.admin.stop
    script:
    - adjust server save
    - adjust server save_citizens
    - execute as_server "save-all"
    - wait 3s
    - kick <server.online_players> "reason:<&b>The server is restarting!"
    - adjust server shutdown
