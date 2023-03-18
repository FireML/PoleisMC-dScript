## Piglin Stealth
## Written by FireML (18/03/2023)

Agesander_PiglinStealth_Command:
    type: command
    debug: false
    name: piglinstealth
    description: Replenishes the blocks in your hand if you run out
    usage: /piglinstealth
    aliases:
    - stealth
    permission: poleis.jobperk.agesander.2
    permission message: <&c>Sorry, you can't use this command until you are <&e>Agesander Level 75.
    script:
    - if <player.has_flag[piglinstealth]>:
        - flag <player> piglinstealth:!
        - narrate "<&color[#f0551a]>Agesander <&7>» <&c>Disabled Piglin Stealth"
    - else:
        - flag <player> piglinstealth
        - narrate "<&color[#f0551a]>Agesander <&7>» <&a>Enabled Piglin Stealth"

Agesander_PiglinStealth_Handler:
    type: world
    debug: false
    events:
        on *piglin* targets player flagged:piglinstealth:
        - determine cancelled
        on *piglin* damages player flagged:piglinstealth:
        - determine cancelled