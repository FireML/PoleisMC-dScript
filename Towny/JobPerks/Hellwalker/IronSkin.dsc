Hellwalker_IronSkinCommand:
    type: command
    debug: false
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
    debug: false
    events:
        on player flagged:ironskin damaged:
        - if <context.cause> == fire || <context.cause> == fire_tick || <context.cause> == hot_floor:
            - determine cancelled