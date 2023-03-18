## Firey Opponent
## Written by FireML (18/03/2023)

Blacksmith_FireyOpponent_Command:
    type: command
    debug: false
    name: fireyopponent
    description: Sets armored opponents on fire
    usage: /fireyopponent
    aliases:
    - ablaze
    permission: poleis.jobperk.blacksmith.2
    permission message: <&c>Sorry, you can't use this command until you are <&e>Chemist Level 75.
    script:
    - if <player.has_flag[fireyopponent]>:
        - flag <player> fireyopponent:!
        - narrate "<&color[#c4a602]>Blacksmith <&7>» <&c>Armored Opponents no longer have a chance of being set on fire."
    - else:
        - flag <player> fireyopponent
        - narrate "<&color[#c4a602]>Blacksmith <&7>» <&a>Armored Opponents now have a chance of being set on fire."

Blacksmith_FireyOpponent_Handler:
    type: world
    debug: false
    events:
        on player damaged by entity flagged:fireyopponent:
        - if <context.damager.armor_bonus> > 0 && <util.random.int[1].to[4]> == 1:
            - burn <context.damager>