Agesanderguest_IronSkin_Command:
    type: command
    debug: false
    name: ironskin
    description: Makes you immune to Fire and Magma damage.
    usage: /ironskin
    permission: poleis.jobperk.agesanderguest.ironskin
    permission message: <&c>Sorry, you can't use this command until you are <&e>Agesanderguest Level x.
    script:
    - if <player.has_flag[ironskin].not>:
        - flag player ironskin
        - narrate "<&c>Agesanderguest <&7>» <&a>Enabled Iron Skin"
    - else:
        - flag player ironskin:!
        - narrate "<&c>Agesanderguest <&7>» <&c>Disabled Iron Skin"

Agesanderguest_IronSkin_Handler:
    type: world
    debug: false
    events:
        on player flagged:ironskin damaged:
        - if <context.cause> == fire || <context.cause> == fire_tick || <context.cause> == hot_floor:
            - determine cancelled