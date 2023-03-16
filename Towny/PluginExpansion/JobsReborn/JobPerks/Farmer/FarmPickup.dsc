Farmer_FarmPickup_Command:
    type: command
    debug: false
    name: farmpickup
    description: Picks up crops for you.
    usage: /farmpickup
    tab completions:
      1: seeds
    permission: poleis.jobperk.farmer.farmpickup
    permission message: <&c>Sorry, you can't use this command until you are <&e>Farmer Level x.
    script:
    - choose <context.args.first.if_null[null]>:
        - case seeds:
            - if <player.has_flag[giveseeds].not>:
                - flag player giveseeds
                - narrate "<&color[#07ab80]>Farmer <&7>» <&f>Enabled Seeds in Farm Pickup"
            - else:
               - flag player giveseeds:!
               - narrate "<&color[#07ab80]>Farmer <&7>»  <&f>Disabled Seeds in Farm Pickup"
        - default:
            - if <player.has_flag[farmpickup].not>:
                - flag player farmpickup
                - narrate "<&color[#07ab80]>Farmer <&7>» <&f>Enabled Farm Pickup"
            - else:
                - flag player farmpickup:!
                - narrate "<&color[#07ab80]>Farmer <&7>» <&f>Disabled Farm Pickup"

Farmer_FarmPickup_Handler:
    type: world
    debug: false
    events:
        on potatoes|carrots|melon|pumpkin|wheat|beetroots|sugar_cane|nether_wart|bamboo|cocoa|sweet_berry_bush|cactus drops item from breaking flagged:farmpickup:
        - determine passively cancelled
        - define drops <context.drop_entities.parse[item].filter[material.name.advanced_matches[!*_Seeds]]>
        - define seeds <context.drop_entities.parse[item].filter[material.name.advanced_matches[*_Seeds]]>
        - if <player.has_flag[giveseeds]> && <[seeds].is_empty.not>:
            - give <[seeds]>
        - give <[drops]>