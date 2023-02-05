Miner_Haste_Command:
    type: command
    debug: false
    name: haste
    description: Gives you a random burst of haste 3
    usage: /haste
    permission: poleis.jobperk.miner.haste
    permission message: <&c>Sorry, you can't use this command until you are <&e>Miner Level x.
    script:
    - if <player.has_flag[hasteboost].not>:
        - flag <player> hasteboost
        - narrate "<&e>Miner <&7>» <&a>Enabled Haste Boost"
    - else:
        - flag <player> hasteboost:!
        - narrate "<&e>Miner <&7>» <&c>Disabled Haste Boost"

Miner_Haste_Handler:
    type: world
    debug: false
    events:
        on player breaks block flagged:hasteboost:
        - if <util.random.int[1].to[15]> == 1:
            - cast FAST_DIGGING amplifier:2 duration:10 hide_particles <player>