Miner_ExplosiveHardening_Command:
    type: command
    debug: false
    name: explosivehardening
    description: Makes you immune to explosions.
    usage: /explosivehardening
    permission: poleis.jobperk.miner.explosivehardening
    permission message: <&c>Sorry, you can't use this command until you are <&e>Miner Level x.
    script:
    - if <player.has_flag[explosivehardening].not>:
        - flag <player> explosivehardening
        - narrate "<&e>Miner <&7>» <&a>Enabled Explosive Hardening"
    - else:
        - flag <player> explosivehardening:!
        - narrate "<&e>Miner <&7>» <&c>Disabled Explosive Hardening"

Miner_ExplosiveHardening_Handler:
    type: world
    debug: false
    events:
        on player flagged:explosivehardening damaged by block_explosion:
        - determine cancelled
        on player flagged:explosivehardening damaged by entity_explosion:
        - determine cancelled