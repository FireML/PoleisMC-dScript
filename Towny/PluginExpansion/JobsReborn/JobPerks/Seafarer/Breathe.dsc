Seafarer_Breathe_Command:
    type: command
    debug: false
    name: breathe
    description: Grants Permanent Water Breathing
    usage: /breathe
    permission: poleis.jobperk.seafarer.3
    permission message: <&c>Sorry, you can't use this command until you are <&e>Seafarer Level 100.
    script:
    - if <player.has_flag[breathe]>:
        - flag <player> breathe:!
        - wait 1t
        - cast WATER_BREATHING remove <player>
        - narrate "<&color[#0cfafa]>Seafarer <&7>» <&c>Disabled Water Breathing"
    - else:
        - flag <player> breathe
        - cast WATER_BREATHING duration:infinite hide_particles <player>
        - narrate "<&color[#0cfafa]>Seafarer <&7>» <&a>Enabled Water Breathing"

Seafarer_Breathe_Handler:
    type: world
    debug: false
    events:
        after player joins flagged:breathe:
        - wait 5t
        - cast WATER_BREATHING duration:infinite hide_particles <player>
        after player respawns flagged:breathe:
        - wait 5t
        - cast WATER_BREATHING duration:infinite hide_particles <player>
        after player changes world flagged:breathe:
        - wait 5t
        - cast WATER_BREATHING duration:infinite hide_particles <player>