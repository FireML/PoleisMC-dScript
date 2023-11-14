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
        - cast NIGHT_VISION remove <player> if:<player.is_online>
        - narrate "<&c>Disabled Night Vision!"
    - else:
        - flag <player> nightvision
        - cast NIGHT_VISION amplifier:1 duration:infinite hide_particles <player> if:<player.is_online>
        - narrate "<&a>Enabled Night Vision!"

NightVision_Handler:
    type: world
    debug: false
    events:
        after player join flagged:nightvision:
        - wait 5t
        - cast NIGHT_VISION duration:infinite hide_particles <player> if:<player.is_online>
        after player respawns flagged:nightvision:
        - wait 5t
        - cast NIGHT_VISION duration:infinite hide_particles <player> if:<player.is_online>
        after player changes world flagged:nightvision:
        - wait 5t
        - cast NIGHT_VISION duration:infinite hide_particles <player> if:<player.is_online>