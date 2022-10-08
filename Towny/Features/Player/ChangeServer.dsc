# Allows the player to switch servers with simple commands
# Written by FireML (14/08/22)

# Removed due to incompatibility with the custom towny warn command
#Towny_Command:
#    type: command
#    debug: false
#    name: towny
#    description: Moves the player to the towny server
#    usage: /towny
#    script:
#    - adjust <player> send_to:towny

Creative_Command:
    type: command
    debug: false
    name: creative
    description: Moves the player to the creative server
    usage: /creative
    script:
    - adjust <player> send_to:creative

Hub_Command:
    type: command
    debug: false
    name: hub
    description: Moves the player to the hub server
    usage: /hub
    script:
    - adjust <player> send_to:hub
