# Glass Command
# Written by FireML (11/02/2023)

Archaeologist_Glass_Command:
    type: command
    debug: false
    name: glass
    description: Turns all sand in your inventory into glass
    usage: /glass
    permission: poleis.jobperk.archaeologist.3
    permission message: <&c>Sorry, you can't use this command until you are <&e>Archaeologist Level 100.
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 10s
    # Start the checked slot count at 0
    - define Glass 0
    # Get all slots with powder
    - foreach <player.inventory.find_all_items[*sand]> as:Sand:
        - define Glass:++
        # Polish it
        - inventory adjust slot:<[Sand]> material:glass
    # Success messages
    - if <[Glass]> == 0:
        - narrate "<&color[#b56e28]>Archaeologist <&7>» <&c>You have no items to convert!"
    - else:
        - narrate "<&color[#b56e28]>Archaeologist <&7>» <&color[#87CEEB]>Converted all sand in your inventory to glass"