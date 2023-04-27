EMFPinata_TeamManager:
    type: world
    debug: false
    events:
        on server start:
        - define rarities <script[EMFPinata_Data].parsed_key[rarities].if_null[<map>]>
        - foreach <[rarities].keys> as:rarity:
            - define teamname <[rarity]>pinata
            - define teamcolor <[rarities].deep_get[<[rarity]>.glow_color].if_null[WHITE]>
            - execute as_server "team add <[teamname]>"
            - wait 5t
            - team name:<[teamname]> color:<[teamcolor]>
            - wait 20t
        on script reload:
        - define rarities <script[EMFPinata_Data].parsed_key[rarities].if_null[<map>]>
        - foreach <[rarities].keys> as:rarity:
            - define teamname <[rarity]>pinata
            - define teamcolor <[rarities].deep_get[<[rarity]>.glow_color].if_null[WHITE]>
            - execute as_server "team add <[teamname]>"
            - wait 5t
            - team name:<[teamname]> color:<[teamcolor]>
            - wait 20t