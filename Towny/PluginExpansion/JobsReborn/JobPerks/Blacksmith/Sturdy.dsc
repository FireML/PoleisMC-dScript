Blacksmith_Sturdy_Command:
    type: command
    debug: false
    name: sturdy
    description: Reduces durability damage
    usage: /sturdy
    permission: poleis.jobperk.blacksmith.3
    permission message: <&c>Sorry, you can't use this command until you are <&e>Blacksmith Level 100.
    script:
    - if <player.has_flag[sturdy].not>:
        - flag player sturdy
        - narrate "<&color[#c4a602]>Blacksmith <&7>» <&a>Enabled Sturdy"
    - else:
        - flag player sturdy:!
        - narrate "<&color[#c4a602]>Blacksmith <&7>» <&c>Disabled Sturdy"

Blacksmith_Sturdy_Handler:
    type: world
    debug: false
    events:
        on player item takes damage flagged:sturdy chance:10:
        - determine cancelled