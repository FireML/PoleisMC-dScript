Hellwalker_IronSkinCommand:
    type: command
    name: ironskin
    description: Makes you immune to Fire and Magma damage.
    usage: /ironskin
    permission: poleis.jobperk.hellwalker.ironskin
    permission message: <&c>Sorry, you can't use this command until you are <&e>Hellwalker Level x.
    script:
    - if <player.has_flag[ironskin].not>:
        - flag player ironskin
        - narrate "<&c>Hellwalker <&7>» <&a>Enabled Iron Skin"
    - else:
        - flag player ironskin:!
        - narrate "<&c>Hellwalker <&7>» <&c>Disabled Iron Skin"

Hellwalker_IronSkinHandler:
    type: world
    events:
        on player flagged:ironskin damaged by fire:
        - determine cancelled
        on player flagged:ironskin damaged by fire_tick:
        - determine cancelled
        on player flagged:ironskin damaged by hot_floor:
        - determine cancelled