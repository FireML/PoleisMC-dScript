# Polish Command
# Written by FireML (23/09/2022)

PolishCommand:
    type: command
    name: polish
    description: Turns all Andesite/Granite/Diorite into their polished versions
    usage: /polish
    permission: poleis.user.polish
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 3s
    # Start the checked slot count at 0
    - define Polished 0
    # Get all slots with granite
    - foreach <player.inventory.find_all_items[Granite]> as:GranitePolish:
        - define Polished:++
        # Polish it
        - inventory adjust slot:<[GranitePolish]> material:Polished_Granite
    - foreach <player.inventory.find_all_items[Diorite]> as:DioritePolish:
        - define Polished:++
        # Polish it
        - inventory adjust slot:<[DioritePolish]> material:Polished_Diorite
    - foreach <player.inventory.find_all_items[Andesite]> as:AndesitePolish:
        - define Polished:++
        # Polish it
        - inventory adjust slot:<[AndesitePolish]> material:Polished_Andesite
    # Success messages
    - if <[Polished].equals[0]>:
        - narrate "<server.flag[ServerName]> <&7>» <&c>You have no items to polish! (Granite/Diorite/Andesite)"
    - else:
        - narrate "<server.flag[ServerName]> <&7>» <&a>Successfully polished <[Polished]> items!"

# UnPolish Command
# Written by FireML (23/09/2022)

UnPolishCommand:
    type: command
    name: unpolish
    description: Turns all Polished Andesite/Granite/Diorite into their unpolished versions
    usage: /unpolish
    permission: poleis.user.unpolish
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 3s
    # Start the checked slot count at 0
    - define UnPolished 0
    # Get all slots with granite
    - foreach <player.inventory.find_all_items[Polished_Granite]> as:GraniteUnPolish:
        - define UnPolished:++
        # Polish it
        - inventory adjust slot:<[GraniteUnPolish]> material:Granite
    - foreach <player.inventory.find_all_items[Polished_Diorite]> as:DioriteUnPolish:
        - define UnPolished:++
        # Polish it
        - inventory adjust slot:<[DioriteUnPolish]> material:Diorite
    - foreach <player.inventory.find_all_items[Polished_Andesite]> as:AndesiteUnPolish:
        - define UnPolished:++
        # Polish it
        - inventory adjust slot:<[AndesiteUnPolish]> material:Andesite
    # Success messages
    - if <[UnPolished].equals[0]>:
        - narrate "<server.flag[ServerName]> <&7>» <&c>You have no items to unpolish! (Polished Granite/Diorite/Andesite)"
    - else:
        - narrate "<server.flag[ServerName]> <&7>» <&a>Successfully unpolished <[UnPolished]> items!"