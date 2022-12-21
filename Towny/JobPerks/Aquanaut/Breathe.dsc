Aquanaut_BreatheCommand:
    type: command
    debug: false
    name: breathe
    description: Grants Permanent Water Breathing
    usage: /breathe
    permission: poleis.jobperk.aquanaut.breathe
    permission message: <&c>Sorry, you can't use this command until you are <&e>Digger Level x.
    script:
    - if <player.has_flag[breathe]>:
        - flag <player> breathe:!
        - cast WATER_BREATHING remove
        - narrate "<&color[#FFC0CB]>Aquanaut <&7>» <&c>Disabled Water Breathing"
    - else:
        - flag <player> breathe
        - cast WATER_BREATHING duration:99999999 hide_particles
        - narrate "<&color[#FFC0CB]>Aquanaut <&7>» <&a>Enabled Water Breathing"

Aquanaut_BreatheHandler:
    type: world
    debug: false
    events:
        on player login flagged:breathe:
        - cast WATER_BREATHING duration:99999999 hide_particles