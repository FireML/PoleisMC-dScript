## Disenchant Command
## Written by FireML (03/02/2023) <- dd/mm/yyyy

Blacksmith_Disenchant_Command:
    type: command
    debug: false
    name: disenchant
    description: Puts your item's enchants onto a book
    usage: /disenchant
    permission: poleis.jobperk.blacksmith.disenchant
    permission message: <&c>Sorry, you can't use this command until you are <&e>Blacksmith Level x.
    script:
    - define item <player.item_in_offhand.material.name>
    - if <[item]> != book:
        - narrate "<server.flag[ServerName]> <&7>» <&c>You must be holding a book in your offhand"
        - stop
    - if <player.item_in_offhand.quantity> != 1:
        - narrate "<server.flag[ServerName]> <&7>» <&c>There are too many books in your offhand."
        - stop
    - if <[item]> == enchanted_book:
        - narrate "<server.flag[ServerName]> <&7>» <&c>You must be holding an unenchanted book in your offhand"
        - stop
    - define enchants <player.item_in_hand.enchantment_map>
    - if <[enchants]> == <map>:
        - narrate "<server.flag[ServerName]> <&7>» <&c>The item in your hand has no enchants"
        - stop
    - inventory adjust slot:offhand material:enchanted_book
    - inventory adjust slot:offhand enchantments:<[enchants]>
    - inventory adjust slot:hand remove_enchantments