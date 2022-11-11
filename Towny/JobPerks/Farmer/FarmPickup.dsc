Farmer_FarmPickupCommand:
    type: command
    debug: false
    name: farmpickup
    description: Picks up crops for you.
    usage: /farmpickup
    permission: poleis.jobperk.farmer.farmpickup
    permission message: <&c>Sorry, you can't use this command until you are <&e>Farmer Level x.
    script:
    - if <player.has_flag[farmpickup].not>:
        - flag player farmpickup
        - narrate "<&a>Farmer <&7>» <&f>Enabled Farm Pickup"
    - else:
        - flag player farmpickup:!
        - narrate "<&a>Farmer <&7>» <&f>Disabled Farm Pickup"

Farmer_SeedsCommand:
    type: command
    debug: false
    name: seeds
    description: Toggles seeds for Farm Pickup.
    usage: /seeds
    permission: poleis.jobperk.farmer.farmpickup
    permission message: <&c>Sorry, you can't use this command until you are <&e>Farmer Level x.
    script:
    - if <player.has_flag[giveseeds].not>:
        - flag player giveseeds
        - narrate "<&a>Farmer <&7>» <&f>Enabled Seeds in Farm Pickup"
    - else:
        - flag player giveseeds:!
        - narrate "<&a>Farmer <&7>» <&f>Disabled Seeds in Farm Pickup"

Farmer_FarmPickupHandler:
    type: world
    debug: false
    events:
        on potatoes drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - define drops <context.drop_entities.parse[item]>
        - give <[drops]>
        on wheat drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - give wheat 1
        - if <player.has_flag[giveseeds]>:
            - give wheat_seeds <util.random.int[1].to[3]>
        on beetroots drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - give beetroot 1
        - if <player.has_flag[giveseeds]>:
            - give beetroot_seeds <util.random.int[1].to[4]>
        on carrots drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - define drops <context.drop_entities.parse[item]>
        - give <[drops]>
        on melon drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - define drops <context.drop_entities.parse[item]>
        - give <[drops]>
        on pumpkin drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - define drops <context.drop_entities.parse[item]>
        - give <[drops]>
        on sugar_cane drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - define drops <context.drop_entities.parse[item]>
        - give <[drops]>
        on nether_wart drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - define drops <context.drop_entities.parse[item]>
        - give <[drops]>
        on bamboo drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - define drops <context.drop_entities.parse[item]>
        - give <[drops]>
        on cocoa drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - define drops <context.drop_entities.parse[item]>
        - give <[drops]>
        on sweet_berry_bush drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - define drops <context.drop_entities.parse[item]>
        - give <[drops]>
        on player right clicks sweet_berry_bush flagged:farmpickup:
        - determine passively cancelled
        - if <context.location.age> == 3:
            - give sweet_berries <util.random.int[2].to[3]>
            - adjustblock <context.location> age:1
        on cactus drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - define drops <context.drop_entities.parse[item]>
        - give <[drops]>
        on kelp drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - define drops <context.drop_entities.parse[item]>
        - give <[drops]>
        on cave_vines_plant drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - define drops <context.drop_entities.parse[item]>
        - give <[drops]>
        on player right clicks cave_vines_plant flagged:farmpickup:
        - determine passively cancelled
        - if <context.location.type> == berries:
            - give glow_berries 1
            - adjustblock <context.location> type:normal
        on vine drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - define drops <context.drop_entities.parse[item]>
        - give <[drops]>