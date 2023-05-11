EMFPinata_LootManager:
    type: world
    debug: false
    events:
        on entity_flagged:EMFPinata.rarity dies:
        - determine passively NO_DROPS
        - determine passively NO_XP
        - define rarity <context.entity.flag[EMFPinata.rarity]>
        - define teamname <[rarity]>pinata
        - team name:<[teamname]> remove:<context.entity>
        - define drops <list>
        - define rarities <script[EMFPinata_Data].parsed_key[rarities].if_null[<map>]>
        - foreach <[rarities].deep_get[<[rarity]>.rewards]> as:reward:
            - define item <item[<[reward].before[<&co>]><&lb>quantity=<[reward].after[<&co>]><&rb>]>
            - if <[item]> == null:
                - foreach next
            - else:
                - define drops:->:<[item]>
        - drop <[drops]> <context.entity.location>