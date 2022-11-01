Aquanaut_DolphinCommand:
    type: command
    name: dolphin
    description: Grants Permanent Water Breathing
    usage: /dolphin
    permission: poleis.jobperk.dolphin
    permission message: <&c>Sorry, you can't use this command until you are <&e>Digger Level x.
    script:
    - if <player.has_flag[DOLPHINS_GRACE]>:
        - flag <player> dolphin
        - cast DOLPHINS_GRACE remove
        - narrate "<&color[#FFC0CB]>Aquanaut <&7>» <&c>Disabled Dolphin's Grace"
    - else:
        - flag <player> dolphin:!
        - cast DOLPHINS_GRACE duration:99999 hide_particles
        - narrate "<&color[#FFC0CB]>Aquanaut <&7>» <&a>Enabled Dolphin's Grace"

Aquanaut_DolphinHandler:
    type: world
    events:
        on player login flagged:dolphin:
        - cast DOLPHINS_GRACE duration:99999 hide_particles
        on player potion effects cleared effect:DOLPHINS_GRACE flagged:dolphin:
        - wait 1s
        - stop if:<player.is_online.not>
        - cast DOLPHINS_GRACE duration:99999 hide_particles
        on player potion effects removed effect:DOLPHINS_GRACE flagged:dolphin:
        - wait 1s
        - stop if:<player.is_online.not>
        - cast DOLPHINS_GRACE duration:99999 hide_particles