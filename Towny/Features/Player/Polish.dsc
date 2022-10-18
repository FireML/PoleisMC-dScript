# Polish Command
# Written by FireML (23/09/2022)

PolishCommand:
    type: command
    name: polish
    description: Turns all Andesite/Granite/Diorite Items into their polished versions
    usage: /polish
    permission: poleis.user.polish
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 3s
    # Start the checked slot count at 0
    - define Polished 0
    # Get all slots with granite
    - foreach <player.inventory.find_all_items[Granite*]> as:GranitePolish:
        - if <player.inventory.slot[<[GranitePolish]>].material.name.contains[wall].not>:
            - define Polished:++
            # Polish it
            - inventory adjust slot:<[GranitePolish]> material:Polished_<player.inventory.slot[<[GranitePolish]>].material.name>
    - foreach <player.inventory.find_all_items[Diorite*]> as:DioritePolish:
        - if <player.inventory.slot[<[DioritePolish]>].material.name.contains[wall].not>:
            - define Polished:++
            # Polish it
            - inventory adjust slot:<[DioritePolish]> material:Polished_<player.inventory.slot[<[DioritePolish]>].material.name>
    - foreach <player.inventory.find_all_items[Andesite*]> as:AndesitePolish:
        - if <player.inventory.slot[<[AndesitePolish]>].material.name.contains[wall].not>:
            - define Polished:++
            # Polish it
            - inventory adjust slot:<[AndesitePolish]> material:Polished_<player.inventory.slot[<[AndesitePolish]>].material.name>
    # Success messages
    - if <[Polished]> == 0:
        - narrate "<server.flag[ServerName]> <&7>» <&c>You have no items to polish!"
    - else:
        - narrate "<server.flag[ServerName]> <&7>» <&a>Successfully polished <[Polished]> items!"

# UnPolish Command
# Written by FireML (23/09/2022)

UnPolishCommand:
    type: command
    name: unpolish
    description: Turns all Polished Andesite/Granite/Diorite Items into their unpolished versions
    usage: /unpolish
    permission: poleis.user.unpolish
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 3s
    # Start the checked slot count at 0
    - define UnPolished 0
    # Get all slots with granite
    - foreach <player.inventory.find_all_items[Polished_Granite*]> as:GraniteUnPolish:
        - if <player.inventory.slot[<[GraniteUnPolish]>].material.name.contains[wall].not>:
            - define UnPolished:++
            # Polish it
            - inventory adjust slot:<[GraniteUnPolish]> material:<player.inventory.slot[<[GraniteUnPolish]>].material.name.after[polished_]>
    - foreach <player.inventory.find_all_items[Polished_Diorite*]> as:DioriteUnPolish:
        - if <player.inventory.slot[<[DioriteUnPolish]>].material.name.contains[wall].not>:
            - define UnPolished:++
            # Polish it
            - inventory adjust slot:<[DioriteUnPolish]> material:<player.inventory.slot[<[DioriteUnPolish]>].material.name.after[polished_]>
    - foreach <player.inventory.find_all_items[Polished_Andesite*]> as:AndesiteUnPolish:
        - if <player.inventory.slot[<[AndesiteUnPolish]>].material.name.contains[wall].not>:
            - define UnPolished:++
            # Polish it
            - inventory adjust slot:<[AndesiteUnPolish]> material:<player.inventory.slot[<[AndesiteUnPolish]>].material.name.after[polished_]>
    # Success messages
    - if <[UnPolished]> == 0:
        - narrate "<server.flag[ServerName]> <&7>» <&c>You have no items to unpolish!"
    - else:
        - narrate "<server.flag[ServerName]> <&7>» <&a>Successfully unpolished <[UnPolished]> items!"