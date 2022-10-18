# Oxidize Command
# Written by FireML (18/10/2022)

OxidizeCommand:
    type: command
    name: oxidize
    description: Makes all copper inside your inventory oxidize one level
    usage: /oxidize
    permission: poleis.user.oxidize
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 3s
    # Start the checked slot count at 0
    - define Oxidized 0
    # Get all slots with Weathered Copper Blocks
    - foreach <player.inventory.find_all_items[Weathered_Copper]> as:WeatheredCopper:
        # Oxidize it
        - inventory adjust slot:<[WeatheredCopper]> material:Oxidized_Copper
        - define Oxidized:++
    # Get all slots with Exposed Copper Blocks
    - foreach <player.inventory.find_all_items[Exposed_Copper]> as:ExposedCopper:
        # Oxidize it
        - inventory adjust slot:<[ExposedCopper]> material:Weathered_Copper
        - define Oxidized:++
    # Get all slots with Copper Blocks
    - foreach <player.inventory.find_all_items[Copper_Block]> as:Copper:
        # Oxidize it
        - inventory adjust slot:<[Copper]> material:Exposed_Copper
        - define Oxidized:++
    # Success messages
    - if <[Oxidized]> == 0:
        - narrate "<server.flag[ServerName]> <&7>» <&c>You have no items to Oxidize!"
    - else:
        - narrate "<server.flag[ServerName]> <&7>» <&a>Successfully Oxidized <[Oxidized]> items!"

# UnOxidize Command
# Written by FireML (18/10/2022)

UnOxidizeCommand:
    type: command
    name: unoxidize
    description: Makes all copper inside your inventory unoxidize one level
    usage: /unoxidize
    permission: poleis.user.unoxidize
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 3s
    # Start the checked slot count at 0
    - define UnOxidized 0
    # Get all slots with Exposed Copper Blocks
    - foreach <player.inventory.find_all_items[Exposed_Copper]> as:ExposedCopper:
        # UnOxidize it
        - inventory adjust slot:<[ExposedCopper]> material:Copper_Block
        - define UnOxidized:++
    # Get all slots with Weathered Copper Blocks
    - foreach <player.inventory.find_all_items[Weathered_Copper]> as:WeatheredCopper:
        # UnOxidize it
        - inventory adjust slot:<[WeatheredCopper]> material:Exposed_Copper
        - define UnOxidized:++
    # Get all slots with Oxidized Copper Blocks
    - foreach <player.inventory.find_all_items[Oxidized_Copper]> as:OxidizedCopper:
        # UnOxidize it
        - inventory adjust slot:<[OxidizedCopper]> material:Weathered_Copper
        - define UnOxidized:++
    # Success messages
    - if <[UnOxidized]> == 0:
        - narrate "<server.flag[ServerName]> <&7>» <&c>You have no items to UnOxidize!"
    - else:
        - narrate "<server.flag[ServerName]> <&7>» <&a>Successfully UnOxidized <[UnOxidized]> items!"