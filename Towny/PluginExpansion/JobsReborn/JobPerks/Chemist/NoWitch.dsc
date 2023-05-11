## No Witch
## Written by FireML (18/03/2023)

Architect_Witch_Command:
    type: command
    debug: false
    name: witch
    description: Stops witches from targeting you
    usage: /witch
    permission: poleis.jobperk.chemist.2
    permission message: <&c>Sorry, you can't use this command until you are <&e>Chemist Level 75.
    script:
    - if <player.has_flag[nowitch]>:
        - flag <player> nowitch:!
        - narrate "<&color[#de5273]>Chemist <&7>» <&c>Witches will now target you."
    - else:
        - flag <player> nowitch
        - narrate "<&color[#de5273]>Chemist <&7>» <&a>Witches will no longer target you."

Chemist_NoWitch_Handler:
    type: world
    debug: false
    events:
        on witch targets player flagged:nowitch:
        - determine cancelled
        on witch damages player flagged:nowitch:
        - determine cancelled