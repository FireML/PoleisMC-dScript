# Polish Command
# Written by FireML (23/09/2022)

Miner_Polish_Command:
    type: command
    debug: false
    name: polish
    description: Turns all Andesite/Granite/Diorite Items into their polished versions
    usage: /polish
    permission: poleis.jobperk.miner.1
    permission message: <&c>Sorry, you can't use this command until you are <&e>Miner Level 50.
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 10s
    # Start the checked slot count at 0
    - define Polished 0
    ## Deepslate
    - foreach <player.inventory.find_all_items[Deepslate]> as:DeepslatePolish:
        - define Polished:++
        # Polish it
        - inventory adjust slot:<[DeepslatePolish]> material:Polished_<player.inventory.slot[<[DeepslatePolish]>].material.name>
    ## Granite
    - foreach <player.inventory.find_all_items[Granite*]> as:GranitePolish:
        - if <player.inventory.slot[<[GranitePolish]>].material.name.contains[wall].not>:
            - define Polished:++
            # Polish it
            - inventory adjust slot:<[GranitePolish]> material:Polished_<player.inventory.slot[<[GranitePolish]>].material.name>
    ## Diorite
    - foreach <player.inventory.find_all_items[Diorite*]> as:DioritePolish:
        - if <player.inventory.slot[<[DioritePolish]>].material.name.contains[wall].not>:
            - define Polished:++
            # Polish it
            - inventory adjust slot:<[DioritePolish]> material:Polished_<player.inventory.slot[<[DioritePolish]>].material.name>
    ## Andesite
    - foreach <player.inventory.find_all_items[Andesite*]> as:AndesitePolish:
        - if <player.inventory.slot[<[AndesitePolish]>].material.name.contains[wall].not>:
            - define Polished:++
            # Polish it
            - inventory adjust slot:<[AndesitePolish]> material:Polished_<player.inventory.slot[<[AndesitePolish]>].material.name>
    ## Blackstone
    - foreach <player.inventory.find_all_items[Blackstone*]> as:BlackstonePolish:
        - if <player.inventory.slot[<[BlackstonePolish]>].material.name.contains[wall].not>:
            - define Polished:++
            # Polish it
            - inventory adjust slot:<[BlackstonePolish]> material:Polished_<player.inventory.slot[<[BlackstonePolish]>].material.name>
    ## Basalt
    - foreach <player.inventory.find_all_items[Basalt*]> as:BasaltPolish:
        - define Polished:++
        # Polish it
        - inventory adjust slot:<[BasaltPolish]> material:Polished_<player.inventory.slot[<[BasaltPolish]>].material.name>
    # Success messages
    - if <[Polished]> == 0:
        - narrate "<&color[#858177]>Miner <&7>» <&c>You have no items to Polish!"
    - else:
        - narrate "<&color[#858177]>Miner <&7>» <&color[#87CEEB]>Successfully polished all items in your inventory!"

# Unpolish Command
# Written by FireML (23/09/2022)

Miner_UnpolishCommand:
    type: command
    debug: false
    name: unpolish
    description: Turns all Polished Andesite/Granite/Diorite Items into their unpolished versions
    usage: /unpolish
    permission: poleis.jobperk.miner.1
    permission message: <&c>Sorry, you can't use this command until you are <&e>Miner Level 50.
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 10s
    # Start the checked slot count at 0
    - define Unpolished 0
    ## Deepslate
    - foreach <player.inventory.find_all_items[Polished_Deepslate]> as:DeepslateUnpolish:
        - define Unpolished:++
        # Polish it
        - inventory adjust slot:<[DeepslateUnpolish]> material:<player.inventory.slot[<[DeepslateUnpolish]>].material.name.after[polished_]>
    ## Granite
    - foreach <player.inventory.find_all_items[Polished_Granite*]> as:GraniteUnpolish:
        - if <player.inventory.slot[<[GraniteUnpolish]>].material.name.contains[wall].not>:
            - define Unpolished:++
            # Polish it
            - inventory adjust slot:<[GraniteUnpolish]> material:<player.inventory.slot[<[GraniteUnpolish]>].material.name.after[polished_]>
    ## Diorite
    - foreach <player.inventory.find_all_items[Polished_Diorite*]> as:DioriteUnpolish:
        - if <player.inventory.slot[<[DioriteUnpolish]>].material.name.contains[wall].not>:
            - define Unpolished:++
            # Polish it
            - inventory adjust slot:<[DioriteUnpolish]> material:<player.inventory.slot[<[DioriteUnpolish]>].material.name.after[polished_]>
    ## Andesite
    - foreach <player.inventory.find_all_items[Polished_Andesite*]> as:AndesiteUnpolish:
        - if <player.inventory.slot[<[AndesiteUnpolish]>].material.name.contains[wall].not>:
            - define Unpolished:++
            # Polish it
            - inventory adjust slot:<[AndesiteUnpolish]> material:<player.inventory.slot[<[AndesiteUnpolish]>].material.name.after[polished_]>
    ## Blackstone
    - foreach <player.inventory.find_all_items[Polished_Blackstone*]> as:BlackstoneUnpolish:
        - if <player.inventory.slot[<[BlackstoneUnpolish]>].material.name.contains[wall].not>:
            - define Unpolished:++
            # Polish it
            - inventory adjust slot:<[BlackstoneUnpolish]> material:<player.inventory.slot[<[BlackstoneUnpolish]>].material.name.after[polished_]>
    ## Basalt
    - foreach <player.inventory.find_all_items[Polished_Basalt]> as:BasaltUnpolish:
        - define Unpolished:++
        # Polish it
        - inventory adjust slot:<[BasaltUnpolish]> material:<player.inventory.slot[<[BasaltUnpolish]>].material.name.after[polished_]>
    # Success messages
    - if <[Unpolished]> == 0:
        - narrate "<&color[#858177]>Miner <&7>» <&c>You have no items to Unpolish!"
    - else:
        - narrate "<&color[#858177]>Miner <&7>» <&color[#87CEEB]>Successfully unpolished all items in your inventory!"