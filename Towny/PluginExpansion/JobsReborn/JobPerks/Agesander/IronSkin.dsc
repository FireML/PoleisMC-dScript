Agesander_IronSkin_Command:
    type: command
    debug: false
    name: ironskin
    description: Makes you immune to Fire and Magma damage.
    usage: /ironskin
    permission: poleis.jobperk.Agesander.3
    permission message: <&c>Sorry, you can't use this command until you are <&e>Agesander Level 100.
    script:
    - if <player.has_flag[ironskin].not>:
        - flag player ironskin
        - narrate "<&color[#f0551a]>Agesander <&7>» <&a>Enabled Iron Skin"
    - else:
        - flag player ironskin:!
        - narrate "<&color[#f0551a]>Agesander <&7>» <&c>Disabled Iron Skin"

Agesander_IronSkin_Handler:
    type: world
    debug: false
    events:
        on player damaged by fire|fire_tick|hot_floor flagged:ironskin:
        - determine cancelled