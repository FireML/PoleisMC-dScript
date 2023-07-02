# Concrete Command
# Written by FireML (26/10/2022)

Architect_Concrete_Command:
    type: command
    debug: false
    name: concrete
    description: Turns all Concrete Powder in your inventory into Concrete
    usage: /concrete
    permission: poleis.jobperk.architect.2
    permission message: <&c>Sorry, you can't use this command until you are <&e>Architect Level 75.
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 10s
    # Start the checked slot count at 0
    - define Concreted 0
    # Get all slots with powder
    - foreach <player.inventory.find_all_items[*concrete_powder]> as:ConcretePowder:
        - define Concreted:++
        # Polish it
        - inventory adjust slot:<[ConcretePowder]> material:<player.inventory.slot[<[ConcretePowder]>].material.name.replace_text[_powder].with[<empty>]>
    # Success messages
    - if <[Concreted]> == 0:
        - narrate "<&a>Architect <&7>» <&c>You have no items to convert!"
    - else:
        - narrate "<&a>Architect <&7>» <&color[#87CEEB]>Converted all concrete powder in your inventory to concrete"

# Unconcrete Command
# Written by FireML (26/10/2022)

Architect_Unconcrete_Command:
    type: command
    debug: false
    name: unconcrete
    description: Turns all Concrete in your inventory into Concrete Powder
    usage: /unconcrete
    permission: poleis.jobperk.architect.2
    permission message: <&c>Sorry, you can't use this command until you are <&e>Architect Level 75.
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 10s
    # Start the checked slot count at 0
    - define Unconcreted 0
    # Get all slots with granite
    - foreach <player.inventory.find_all_items[*concrete]> as:Concrete:
        - define Unconcreted:++
        # Polish it
        - inventory adjust slot:<[Concrete]> material:<player.inventory.slot[<[Concrete]>].material.name>_powder
    # Success messages
    - if <[Unconcreted]> == 0:
        - narrate "<&color[#9c17a6]>Architect <&7>» <&c>You have no items to convert!"
    - else:
        - narrate "<&color[#9c17a6]>Architect <&7>» <&color[#87CEEB]>Converted all concrete in your inventory to concrete powder"