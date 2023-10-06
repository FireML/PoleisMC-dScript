Instabreak_Command:
    type: command
    debug: false
    name: instabreak
    description: Toggles Insta-Break
    usage: /instabreak
    script:
    - if <player.world.name> != Mapart:
        - narrate "<proc[ServerName]> <&c>Instabreak can only be used in the Mapart World!"
        - stop
    - if <player.has_flag[instabreak]>:
        - flag <player> instabreak:!
        - narrate "<proc[ServerName]> <&c>Disabled Instabreak"
    - else:
        - flag <player> instabreak
        - narrate "<proc[ServerName]> <&a>Enabled Instabreak"

Instabreak_Handler:
    type: world
    debug: false
    events:
        on player damages block flagged:instabreak in:Mapart:
        - if <context.material> != <material[bedrock]> && <context.material> != <material[barrier]>:
            - determine instabreak
        on player changes world from Mapart flagged:instabreak:
        - flag <player> instabreak:!
        - flag <player> instabreak_autoenable
        - narrate "<proc[ServerName]> <&c>Disabled Instabreak"
        on player changes world to Mapart flagged:instabreak_autoenable:
        - flag <player> instabreak
        - flag <player> instabreak_autoenable:!
        - narrate "<proc[ServerName]> <&a>Enabled Instabreak"