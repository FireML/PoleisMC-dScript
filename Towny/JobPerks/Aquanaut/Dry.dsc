# Dry Command
# Written by FireML (01/11/2022)

Aquanaut_DryCommand:
    type: command
    debug: false
    name: dry
    description: Dries all sponge in your inventory
    usage: /dry
    permission: poleis.jobperk.aquanaut.dry
    permission message: <&c>Sorry, you can't use this command until you are <&e>Aquanaut Level x.
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 3s
    # Start the checked slot count at 0
    - define Dried 0
    # Get all slots with granite
    - foreach <player.inventory.find_all_items[Wet_Sponge]> as:Dry:
        - define Dried:++
        # Dry it
        - inventory adjust slot:<[Dry]> material:Sponge
    # Success messages
    - if <[Dried]> == 0:
        - narrate "<&color[#FFC0CB]>Aquanaut <&7>» <&c>You have no items to Dry!"
    - else:
        - narrate "<&color[#FFC0CB]>Aquanaut <&7>» <&a>Successfully Dried <[Dried]> items!"

# Undry Command
# Written by FireML (01/11/2022)

Builder_UndryCommand:
    type: command
    debug: false
    name: undry
    description: Wets all sponge in your inventory
    usage: /undry
    permission: poleis.jobperk.aquanaut.dry
    permission message: <&c>Sorry, you can't use this command until you are <&e>Aquanaut Level x.
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 3s
    # Start the checked slot count at 0
    - define Undried 0
    # Get all slots with granite
    - foreach <player.inventory.find_all_items[Sponge]> as:Undry:
        - define Undried:++
        # Undry it
        - inventory adjust slot:<[Undry]> material:Wet_Sponge
    # Success messages
    - if <[Undried]> == 0:
        - narrate "<&color[#FFC0CB]>Aquanaut <&7>» <&c>You have no items to Undry!"
    - else:
        - narrate "<&color[#FFC0CB]>Aquanaut <&7>» <&a>Successfully Undried <[Undried]> items!"