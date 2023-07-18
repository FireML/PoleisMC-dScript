## Protect all the Amethysts!!!
## Written by FireML

AmethystProtect_Command:
    type: command
    debug: false
    name: amethystprotect
    description: Protects Budding Amethyst
    usage: /amethystprotect
    script:
    - if <player.has_flag[NoAmethystProtect]>:
        - flag player NoAmethystProtect:!
        - narrate "<&color[#87CEEB]>Enabled Amethyst Protection"
    - else:
        - flag player NoAmethystProtect
        - narrate "<&color[#87CEEB]>Disabled Amethyst Protection"

AmethystProtect_Handler:
    type: world
    debug: false
    events:
        on player breaks budding_amethyst flagged:!NoAmethystProtect:
        - if <player.world.name> == Kingdoms || <player.world.name> == Kingdoms_nether || <player.world.name> == Kingdoms_the_end:
            - determine passively cancelled
            - ratelimit <player> 1m
            - narrate "<&nl><&color[#87CEEB]>AmethystProtect has protected this block.<&nl><&c>You can disable this with /amethystprotect<&nl>"