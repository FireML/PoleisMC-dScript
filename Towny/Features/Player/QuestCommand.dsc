Quest_Command:
    type: command
    debug: false
    name: quest
    description: Gives you a random quest in exchange for exp
    usage: /quest
    script:
    - if <player.calculate_xp> >= 5000:
        - experience take 5000 player:<player>
        - narrate "<&color[#87CEEB]>Successfully purchased a quest"
        - execute as_server "cluescroll give <player.name> scroll mystery mystery 1"
    - else:
        - narrate "<&c>You need 5000 EXP to do this! (Current<&co> <player.calculate_xp.round_down>)"