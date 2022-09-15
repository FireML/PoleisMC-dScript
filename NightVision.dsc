# NightVision Command
# Written by FireML

NightVision_Command:
    type: command
    debug: false
    name: nightvision
    description: Gives the player night vision
    usage: /nightvision
    aliases:
    - nv
    permission: redacted.user.nightvision
    script:
    - if <player.has_effect[night_vision]>:
        - cast night_vision remove
        - narrate "<&c>Disabled Night Vision!"
    - else:
        - cast night_vision amplifier:1 duration:99999 hide_particles
        - narrate "<&a>Enabled Night Vision!"
