# Protect all the Amethysts!!!
# Written by FireML

AmethystProtectCommand:
    type: command
    name: amethystprotect
    description: Protects Budding Amethyst
    usage: /amethystprotect
    debug: false
    script:
    - if <player.has_flag[NoAmethystProtect]>:
        - flag player NoAmethystProtect:!
        - narrate "<&b>Enabled Amethyst Protection"
    - else:
        - flag player NoAmethystProtect
        - narrate "<&b>Disabled Amethyst Protection"

AmethystProtectFunction:
    type: world
    debug: false
    events:
        on player breaks budding_amethyst:
        - if <player.has_flag[NoAmethystProtect].not>:
            - if <player.world.name> == Kingdoms || <player.world.name> == Kingdoms_nether:
                - determine passively cancelled
                - ratelimit <player> 1m
                - narrate "<&nl><&b>AmethystProtect has protected this block.<&nl><&c>You can disable this with /amethystprotect<&nl>"