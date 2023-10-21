## LogStrip Command
## Written by FireML (03/02/2023) <- dd/mm/yyyy

Tekton_LogStrip_Command:
    type: command
    debug: false
    name: logstrip
    description: Strips all logs inside your inventory
    usage: /logstrip
    permission: poleis.jobperk.tekton.1
    permission message: <&c>Sorry, you can't use this command until you are <&e>Tekton Level 50.
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 10s
    # Start the checked slot count at 0
    - define Stripped 0
    # Get all slots with logs
    - foreach <player.inventory.find_all_items[*_log]> as:Log:
        - define Stripped:++
        # Strip it
        - inventory adjust slot:<[Log]> material:stripped_<player.inventory.slot[<[Log]>].material.name>
    # Success messages
    - if <[Stripped]> == 0:
        - narrate "<&color[#69522c]>Tekton <&7>» <&c>You have no logs to strip!"
    - else:
        - narrate "<&color[#69522c]>Tekton <&7>» <&color[#87CEEB]>Stripped all logs in your inventory"