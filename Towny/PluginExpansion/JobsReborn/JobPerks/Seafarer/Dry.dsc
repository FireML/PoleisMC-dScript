# Dry Command
# Written by FireML (01/11/2022)

Seafarer_Dry_Command:
    type: command
    debug: false
    name: dry
    description: Dries all sponge in your inventory
    usage: /dry
    permission: poleis.jobperk.seafarer.1
    permission message: <&c>Sorry, you can't use this command until you are <&e>Seafarer Level 50.
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 10s
    # Start the checked slot count at 0
    - define Dried 0
    # Get all slots with granite
    - foreach <player.inventory.find_all_items[Wet_Sponge]> as:Dry:
        - define Dried:++
        # Dry it
        - inventory adjust slot:<[Dry]> material:Sponge
    # Success messages
    - if <[Dried]> == 0:
        - narrate "<&color[#0cfafa]>Seafarer <&7>» <&c>You have no items to Dry!"
    - else:
        - narrate "<&color[#0cfafa]>Seafarer <&7>» <&color[#87CEEB]>Successfully Dried <[Dried]> items!"

# Undry Command
# Written by FireML (01/11/2022)

Seafarer_Undry_Command:
    type: command
    debug: false
    name: undry
    description: Wets all sponge in your inventory
    usage: /undry
    permission: poleis.jobperk.seafarer.1
    permission message: <&c>Sorry, you can't use this command until you are <&e>Seafarer Level 50.
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 10s
    # Start the checked slot count at 0
    - define Undried 0
    # Get all slots with granite
    - foreach <player.inventory.find_all_items[Sponge]> as:Undry:
        - define Undried:++
        # Undry it
        - inventory adjust slot:<[Undry]> material:Wet_Sponge
    # Success messages
    - if <[Undried]> == 0:
        - narrate "<&color[#0cfafa]>Seafarer <&7>» <&c>You have no items to Undry!"
    - else:
        - narrate "<&color[#0cfafa]>Seafarer <&7>» <&color[#87CEEB]>Successfully undried all sponge inside your inventory!"