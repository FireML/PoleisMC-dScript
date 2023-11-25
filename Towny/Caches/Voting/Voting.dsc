Voting_Cache:
    type: item
    debug: false
    material: emerald
    display name: <&e>Voting Cache
    lore:
    - <empty>
    - <&a>Right Click to Open

Voting_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:Voting_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[Voting_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server <[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>].parsed>
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

Voting_Cache_Items:
    type: data
    debug: false
    items:
    - end_crystal
    - music_disc_5
    - creeper_banner_pattern
    - enchanted_golden_apple
    - dragon_egg
    - elytra
    - elytra
    - commoncore_cache
    - beacon
    - beacon
    - emerald_ore
    - emerald_ore
    - echo_shard
    - echo_shard
    - nether_star
    - totem_of_undying
    - totem_of_undying
    - command:"flighttime add {player} 900"
    - command:"money give {player} 20000"
    - command:"money give {player} 20000"
