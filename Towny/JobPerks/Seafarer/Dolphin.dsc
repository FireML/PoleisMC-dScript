Seafarer_DolphinCommand:
    type: command
    debug: false
    name: dolphin
    description: Grants Permanent Water Breathing
    usage: /dolphin
    permission: poleis.jobperk.seafarer.dolphin
    permission message: <&c>Sorry, you can't use this command until you are <&e>Digger Level x.
    script:
    - if <player.has_flag[dolphin]>:
        - flag <player> dolphin:!
        - cast DOLPHINS_GRACE remove <player>
        - narrate "<&color[#FFC0CB]>Seafarer <&7>» <&c>Disabled Dolphin's Grace"
    - else:
        - flag <player> dolphin
        - cast DOLPHINS_GRACE duration:99999999 hide_particles <player>
        - narrate "<&color[#FFC0CB]>Seafarer <&7>» <&a>Enabled Dolphin's Grace"

Seafarer_DolphinHandler:
    type: world
    debug: false
    events:
        on player login flagged:dolphin:
        - cast DOLPHINS_GRACE duration:99999999 hide_particles <player>