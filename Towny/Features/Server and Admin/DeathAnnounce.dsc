DeathAnnounce:
    type: command
    debug: false
    name: deathannounce
    description: Announces deaths. (Staff Only)
    usage: /deathannounce
    permission: poleis.staff.deathannounce
    script:
    - if <player.has_flag[deathannounce]>:
        - flag <player> deathannounce:!
        - narrate "<server.flag[ServerName]> <&7>» <&c>Disabled Death Announcer"
    - else:
        - flag <player> deathannounce
        - narrate "<server.flag[ServerName]> <&7>» <&a>Enabled Death Announcer"

DeathAnnounce_Handler:
    type: world
    debug: false
    events:
        on player dies:
        - announce to_flagged:deathannounce <context.message>
        - determine no_message
        on !player dies:
        - determine no_message