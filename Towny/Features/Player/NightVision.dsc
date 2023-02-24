NightVision_Command:
    type: command
    debug: false
    name: nightvision
    description: Gives the player night vision
    usage: /nightvision
    aliases:
    - nv
    permission: poleis.user.nightvision
    script:
    - if <player.has_flag[nightvision]>:
        - flag <player> nightvision:!
        - wait 1t
        - cast NIGHT_VISION remove
        - narrate "<&c>Disabled Night Vision!"
    - else:
        - flag <player> nightvision
        - cast NIGHT_VISION amplifier:1 duration:999999 hide_particles
        - narrate "<&a>Enabled Night Vision!"

NightVision_Handler:
    type: world
    debug: false
    events:
        after player potion effects removed effect:NIGHT_VISION flagged:nightvision:
        - wait 5t
        - cast NIGHT_VISION duration:999999 hide_particles <player>
        after player potion effects cleared effect:NIGHT_VISION flagged:nightvision:
        - wait 5t
        - cast NIGHT_VISION duration:999999 hide_particles <player>