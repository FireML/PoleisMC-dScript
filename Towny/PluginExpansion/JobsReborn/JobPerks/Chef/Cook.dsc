## Cook Command
## Written by FireML (03/02/2023) <- dd/mm/yyyy

Chef_Cook_Command:
    type: command
    debug: false
    name: cook
    description: Cooks all food in your inventory
    usage: /cook
    permission: poleis.jobperk.chef.3
    permission message: <&c>Sorry, you can't use this command until you are <&e>Chef Level 100.
    script:
    # Add a ratelimit to prevent spam
    - ratelimit <player> 10s
    # Start the checked slot count at 0
    - define Cooked 0
    # Get all slots with raw food
    - foreach <player.inventory.find_all_items[<server.material_types.filter[name.starts_with[cooked_]].parse[after[cooked_]]>]> as:RawFood:
        - define Cooked:++
        # Cook it
        - inventory adjust slot:<[RawFood]> material:cooked_<player.inventory.slot[<[RawFood]>].material.name>
    # Success messages
    - if <[Cooked]> == 0:
        - narrate "<&color[#b09f71]>Chef <&7>» <&c>You have no items to cook!"
    - else:
        - narrate "<&color[#b09f71]>Chef <&7>» <&color[#87CEEB]>Cooked all food in your inventory"