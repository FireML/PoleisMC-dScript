# Allows the player to switch servers with simple commands
# Written by FireML (14/08/22)

Towny_Command:
    type: command
    debug: false
    name: towny
    description: Moves the player to the towny server
    usage: /towny
    script:
    - adjust <player> send_to:towny

Hub_Command:
    type: command
    debug: false
    name: hub
    description: Moves the player to the hub server
    usage: /hub
    script:
    - adjust <player> send_to:hub
