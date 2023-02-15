Blacksmith_Sturdy_Command:
    type: command
    debug: false
    name: sturdy
    description: Reduces durability damage
    usage: /sturdy
    permission: poleis.jobperk.blacksmith.sturdy
    permission message: <&c>Sorry, you can't use this command until you are <&e>Blacksmith Level x.
    script:
    - if <player.has_flag[sturdy].not>:
        - flag player sturdy
        - narrate "<&3>Blacksmith <&7>» <&a>Enabled Sturdy"
    - else:
        - flag player sturdy:!
        - narrate "<&3>Blacksmith <&7>» <&c>Disabled Sturdy"

Blacksmith_Sturdy_Handler:
    type: world
    debug: false
    events:
        on player item takes damage flagged:sturdy:
        - if <util.random.int[1].to[10]> == 1:
            - determine cancelled