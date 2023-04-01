Miner_ItemPickup_Command:
    type: command
    debug: false
    name: itempickup
    description: Picks up items for you.
    usage: /itempickup
    aliases:
    - pickup
    permission: poleis.jobperk.miner.3
    permission message: <&c>Sorry, you can't use this command until you are <&e>Miner Level 100.
    script:
    - if <player.has_flag[itempickup].not>:
        - flag player itempickup
        - narrate "<&color[#858177]>Miner <&7>» <&a>Enabled Item Pickup"
    - else:
        - flag player itempickup:!
        - narrate "<&color[#858177]>Miner <&7>» <&c>Disabled Item Pickup"

Miner_ItemPickup_Handler:
    type: world
    debug: false
    events:
        on block drops item from breaking flagged:itempickup:
        - stop if:<player.gamemode.equals[survival].not>
        - define drops <context.drop_entities.parse[item]>
        - if <[drops].exists.not> || <[drops].is_empty>:
            - stop
        - if <player.inventory.can_fit[<[drops]>]>:
            - determine passively cancelled
            - foreach <[drops]> as:item:
                - if <player.flag[InventoryFilter].if_null[<list>].contains[<[item].material.name>]>:
                    - define latedrops:->:<[item]>
                    - define drops:<-:<[item]>
            - give to:<player.inventory> <[drops]>
            - if <[latedrops].exists> && <[latedrops].is_empty.not>:
                - wait 5t
                - drop <[latedrops]> <context.location>