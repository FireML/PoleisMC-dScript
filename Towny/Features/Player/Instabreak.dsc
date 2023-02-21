Instabreak_Command:
    type: command
    debug: false
    name: instabreak
    description: Toggles Insta-Break
    usage: /instabreak
    script:
    - if <player.world.name> != Mapart:
        - narrate "<server.flag[ServerName]> <&7>» <&c>Instabreak can only be used in the Mapart World!"
        - stop
    - if <player.has_flag[instabreak]>:
        - flag <player> instabreak:!
        - narrate "<server.flag[ServerName]> <&7>» <&c>Disabled Instabreak"
    - else:
        - flag <player> instabreak
        - narrate "<server.flag[ServerName]> <&7>» <&a>Enabled Instabreak"

Instabreak_Handler:
    type: world
    debug: false
    events:
        on player damages block flagged:instabreak bukkit_priority:monitor:
        - if <context.material.name> matches bedrock|barrier:
            - stop
        - determine instabreak if:<player.world.name.equals[Mapart]>
        on player changes world from Mapart flagged:instabreak:
        - flag <player> instabreak:!
        - flag <player> instabreak_autoenable
        - narrate "<server.flag[ServerName]> <&7>» <&c>Disabled Instabreak"
        on player changes world to Mapart flagged:instabreak_autoenable:
        - flag <player> instabreak
        - flag <player> instabreak_autoenable:!
        - narrate "<server.flag[ServerName]> <&7>» <&a>Enabled Instabreak"