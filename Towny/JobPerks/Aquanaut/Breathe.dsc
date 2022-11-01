Aquanaut_BreatheCommand:
    type: command
    name: breathe
    description: Grants Permanent Water Breathing
    usage: /breathe
    permission: poleis.jobperk.breathe
    permission message: <&c>Sorry, you can't use this command until you are <&e>Digger Level x.
    script:
    - if <player.has_flag[WATER_BREATHING]>:
        - flag <player> breathe
        - cast WATER_BREATHING remove
        - narrate "<&color[#FFC0CB]>Aquanaut <&7>» <&c>Disabled Water Breathing"
    - else:
        - flag <player> breathe:!
        - cast WATER_BREATHING duration:99999 hide_particles
        - narrate "<&color[#FFC0CB]>Aquanaut <&7>» <&a>Enabled Water Breathing"

Aquanaut_BreatheHandler:
    type: world
    events:
        on player login flagged:breathe:
        - cast WATER_BREATHING duration:99999 hide_particles
        on player potion effects cleared effect:WATER_BREATHING flagged:breathe:
        - wait 1s
        - stop if:<player.is_online.not>
        - cast WATER_BREATHING duration:99999 hide_particles
        on player potion effects removed effect:WATER_BREATHING flagged:breathe:
        - wait 1s
        - stop if:<player.is_online.not>
        - cast WATER_BREATHING duration:99999 hide_particles