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
    - narrate "<&b>EXP<&co> <&e><[target].flag[EXPBoost].if_null[0]><&pc>"
    - narrate <empty>
    - narrate "<&e><&m>-----<&6> <[target].name> <&b>Current Boosts <&e><&m>-----"

CustomBoostCommand:
    type: command
    debug: false
    name: customboost
    description: Gives you a custom job boost item
    usage: /customboost [type] [percentage] [duration]
    tab completions:
      1: globalexp|globalincome|personalexp|personalincome
      2: Percentage (No <&pc>)
      3: Duration (Minutes)
    permission: poleis.admin.customboost
    script:
    - stop if:<context.source_type.is[!=].than[player]>
    - define type <context.args.get[1].if_null[null]>
    - if <list[globalexp|globalincome|personalexp|personalincome].contains[<[type]>].not>:
        - narrate "<server.flag[ServerName]> <&7>» <&c>Invalid Type Specified."
        - stop
    - define percentage <context.args.get[2].if_null[null]>
    - if <[percentage].is_integer.not>:
        - narrate "<server.flag[ServerName]> <&7>» <&c>Invalid Percentage Specified"
        - stop
    - if <[percentage]> > 50:
        - narrate "<server.flag[ServerName]> <&7>» <&c>Percentage must be 50 or less"
        - stop
    - if <[percentage]> <= 0:
        - narrate "<server.flag[ServerName]> <&7>» <&c>Percentage must be more than 0"
        - stop
    - define duration <context.args.get[3].if_null[null]>
    - if <[duration].is_integer.not>:
        - narrate "<server.flag[ServerName]> <&7>» <&c>Invalid Duration Specified (Must be in minutes)"
        - stop
    - if <[duration]> > 60:
        - narrate "<server.flag[ServerName]> <&7>» <&c>Duration must be 60 or less"
        - stop
    - if <[duration]> <= 0:
        - narrate "<server.flag[ServerName]> <&7>» <&c>Duration must be more than 0"
        - stop
    - flag <player> BoostPC:<[percentage]>
    - flag <player> BoostMinutes:<[duration]>
    - choose <context.args.first>:
        - case globalexp:
            - give GlobalEXPBoost to:<player.inventory>
        - case globalincome:
            - give GlobalIncomeBoost to:<player.inventory>
        - case personalexp:
            - give PersonalEXPBoost to:<player.inventory>
        - case personalincome:
            - give PersonalIncomeBoost to:<player.inventory>
    - flag <player> BoostPC:!
    - flag <player> BoostMinutes:!
    - narrate "<server.flag[ServerName]> <&7>» <&a>Custom Boost Created"