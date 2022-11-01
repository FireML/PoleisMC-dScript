Hellwalker_HellwalkerCommand:
    type: command
    name: hellwalker
    description: Makes you immune to Fire and Magma damage.
    usage: /hellwalker
    permission: poleis.jobperk.hellwalker
    permission message: <&c>Sorry, you can't use this command until you are <&e>Hellwalker Level 40.
    script:
    - if <player.has_flag[hellwalker].not>:
        - flag player hellwalker
        - narrate "<&c>Hellwalker <&7>» <&f>Enabled Hellwalker"
    - else:
        - flag player hellwalker:!
        - narrate "<&c>Hellwalker <&7>» <&f>Disabled Hellwalker"

Hellwalker_HellwalkerHandler:
    type: world
    events:
        on player flagged:hellwalker damaged by fire:
        - determine cancelled
        on player flagged:hellwalker damaged by fire_tick:
        - determine cancelled
        on player flagged:hellwalker damaged by hot_floor:
        - determine cancelled