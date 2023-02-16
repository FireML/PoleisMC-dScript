## Bee Command
## Written by FireML (03/02/2023) <- dd/mm/yyyy

Aristos_Bee_Command:
    type: command
    debug: false
    name: bee
    description: Summons a bee
    usage: /bee
    permission: poleis.jobperk.aristos.bee
    permission message: <&c>Sorry, you can't use this command until you are <&e>Aristos Level x.
    script:
    - if <player.has_flag[beecooldown]>:
        - narrate "<&color[#eba937]>Aristos <&7>» <&c>You must wait <player.flag_expiration[beecooldown].from_now.formatted> before you can use this command again"
    - else:
        - flag <player> beecooldown expire:10m
        - spawn bee <player.location>
        - narrate "<&color[#eba937]>Aristos <&7>» <&a>Summoned a bee to your location"