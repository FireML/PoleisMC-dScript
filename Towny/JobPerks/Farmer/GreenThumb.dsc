Farmer_GreenThumb_Command:
    type: command
    name: greenthumb
    description: Allows conversion of dirt on right click
    usage: /greenthumb [help]
    tab completions:
      1: help
    permission: poleis.jobperk.farmer.greenthumb
    permission message: <&c>Sorry, you can't use this command until you are <&e>Farmer Level x.
    script:
    - if <context.args.first.if_null[null]> == help:
        - narrate "<&lb><&a>Green Thumb<&rb> <&f>"
    - if <player.has_flag[greenthumb].not>:
        - flag player greenthumb
        - narrate "<&a>Farmer <&7>» <&f>Enabled Green Thumb"
    - else:
        - flag player greenthumb:!
        - narrate "<&a>Farmer <&7>» <&f>Disabled Green Thumb"