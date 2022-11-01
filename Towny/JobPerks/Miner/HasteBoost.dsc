Miner_HasteCommand:
    type: command
    name: haste
    description: Gives you a random burst of haste 3
    usage: /haste
    permission: poleis.jobperk.haste
    permission message: <&c>Sorry, you can't use this command until you are <&e>Miner Level x.
    script:
    - if <player.has_flag[hasteboost].not>:
        - flag <player> hasteboost
        - narrate "<&e>Miner <&7>» <&a>Enabled Haste Boost"
    - else:
        - flag player hasteboost:!
        - narrate "<&e>Miner <&7>» <&c>Disabled Haste Boost"

Miner_HasteHandler:
    type: world
    events:
        on player breaks block flagged:hasteboost:
        - if <util.random_int[1].to[25]> == 1:
            - cast FAST_DIGGING amplifier:2 duration:99999 hide_particles