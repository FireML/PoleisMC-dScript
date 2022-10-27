BoostCommand:
    type: command
    debug: false
    name: boost
    description: Shows you your current boost percentages
    usage: /boost [player]
    permission: poleis.user.boost
    script:
    - define target <server.match_offline_player[<context.args.get[1].if_null[<player.name>]>]>
    - narrate "<&e><&m>-----<&6> <[target].name> <&b>Current Boosts <&e><&m>-----"
    - narrate <empty>
    - narrate "<&6>Income<&co> <&e><[target].flag[IncomeBoost].if_null[0]><&pc>"
    - narrate "<&b>EXP<&co> <&e><[target].flag[XPBoost].if_null[0]><&pc>"
    - narrate <empty>
    - narrate "<&e><&m>-----<&6> <[target].name> <&b>Current Boosts <&e><&m>-----"