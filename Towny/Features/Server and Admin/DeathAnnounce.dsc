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
        - narrate "<proc[ServerName]> <&c>Disabled Death Announcer"
    - else:
        - flag <player> deathannounce
        - narrate "<proc[ServerName]> <&a>Enabled Death Announcer"

DeathAnnounce_Handler:
    type: world
    debug: false
    events:
        on player dies:
        - announce to_flagged:deathannounce <context.message>
        - if <player.has_flag[deathannounce]>:
          - determine NO_MESSAGE
          - stop
        - else:ds
        - narrate <context.message> targets:<player>
        - determine NO_MESSAGE
