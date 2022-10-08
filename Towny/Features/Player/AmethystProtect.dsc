# Protect all the Amethysts!!!
# Written by FireML

AmethystProtectCommand:
    type: command
    name: amethystprotect
    description: Protects Budding Amethyst
    usage: /amethystprotect
    debug: false
    script:
    - if <player.has_flag[AmethystProtect]>:
        - flag player AmethystProtect:!
        - narrate "<&b>Disabled Amethyst Protection"
    - else:
        - flag player AmethystProtect
        - narrate "<&b>Enabled Amethyst Protection"

AmethystProtectFunction:
    type: world
    debug: false
    events:
        on player breaks budding_amethyst:
        - if <player.has_flag[AmethystProtect]>:
            - if <player.world.name> == Kingdoms || <player.world.name> == Kingdoms_nether:
                - determine passively cancelled
                - ratelimit <player> 1m
                - narrate "<&nl><&b>AmethystProtect has protected this block.<&nl><&c>You can disable this with /amethystprotect<&nl>"
        on player joins:
        - if <player.has_flag[AmethystFirstJoin].not>:
            - flag player AmethystProtect
            - flag player AmethystFirstJoin