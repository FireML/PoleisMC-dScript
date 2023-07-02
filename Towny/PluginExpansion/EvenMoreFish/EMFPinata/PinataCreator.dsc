EMFPinata_PinataCreator:
    type: task
    debug: false
    script:
    - if <[location].exists.not> || <[rarity].exists.not>:
        - stop
    - define rarities <script[EMFPinata_Data].parsed_key[rarities].if_null[<map>]>
    - if <[rarities].keys.contains[<[rarity]>]>:
        - spawn <[rarities].deep_get[<[rarity]>.entity]> <[location]> save:entity
        - define name <[rarities].deep_get[<[rarity]>.name].if_null[Piñata]>
        - define health <[rarities].deep_get[<[rarity]>.health].if_null[20]>
        - define teamname <[rarity]>pinata
        - team name:<[teamname]> add:<entry[entity].spawned_entity>
        - team name:<[teamname]> color:<[rarities].deep_get[<[rarity]>.glow_color].if_null[WHITE]>
        - adjust <entry[entity].spawned_entity> glowing:true
        - adjust <entry[entity].spawned_entity> can_breed:false
        - adjust <entry[entity].spawned_entity> tame:true
        - adjust <entry[entity].spawned_entity> silent:true
        - adjust <entry[entity].spawned_entity> max_health:<[health]>
        - adjust <entry[entity].spawned_entity> health:<[health]>
        - rename <[name]> t:<entry[entity].spawned_entity>
        - flag <entry[entity].spawned_entity> PreventPickup
        - flag <entry[entity].spawned_entity> EMFPinata.rarity:<[rarity]>
        - narrate "<&color[#87CEEB]>Pinata Created at <[location].x> <[location].y> <[location].z> in <[location].world.name>"
        - if <context.source_type> == player:
            - announce to_console "<[rarity]> Pinata Created at <[location].x> <[location].y> <[location].z> in <[location].world>"