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
    - netherite_ingot
    - RepairToken_Item
    - PlayerHead_Item
    - beacon
    - beacon
    - command:"cc give p Epic_Crate 1 {player}"
    - command:"cc give p Epic_Crate 1 {player}"
    - conduit
    - conduit
    - creeper_banner_pattern
    - creeper_banner_pattern
    - end_crystal
    - end_crystal
    - dragon_egg
    - dragon_egg
    - enchanted_golden_apple
    - enchanted_golden_apple
    - music_disc_5
    - music_disc_5
    - elytra
    - elytra
    - elytra
    - uncommoncore_cache
    - uncommoncore_cache
    - uncommoncore_cache
    - totem_of_undying
    - totem_of_undying
    - totem_of_undying
    - copper_block[quantity=2]
    - copper_block[quantity=2]
    - copper_block[quantity=2]
    - gold_ore[quantity=8]
    - gold_ore[quantity=8]
    - gold_ore[quantity=8]
    - diamond_ore[quantity=5]
    - diamond_ore[quantity=5]
    - diamond_ore[quantity=5]
    - deepslate_iron_ore[quantity=3]
    - deepslate_iron_ore[quantity=3]
    - deepslate_iron_ore[quantity=3]
    - deepslate_iron_ore[quantity=3]
    - command:"flighttime add {player} 900"
    - command:"flighttime add {player} 900"
    - command:"flighttime add {player} 900"
    - command:"flighttime add {player} 900"
    - command:"money give {player} 20000"
    - command:"money give {player} 20000"
    - command:"money give {player} 20000"
    - command:"money give {player} 20000"
    - command:"sa mission add s:<player.resident.settlement.name> 1"
    - command:"sa mission add s:<player.resident.settlement.name> 1"
    - command:"sa mission add s:<player.resident.settlement.name> 1"
    - command:"sa mission add s:<player.resident.settlement.name> 1"
