CustomBoost_Command:
    type: command
    debug: false
    name: customboost
    description: Gives you a custom job boost item
    usage: /customboost [type] [percentage] [duration] [target] -s
    tab completions:
      1: globalexp|globalincome|personalexp|personalincome
      2: Percentage (No <&pc>)
      3: Duration (Minutes)
    permission: poleis.admin.customboost
    script:
    - if <context.source_type> == player:
        - define target <player>
    - else:
        - if <context.args.get[4].exists> && <server.match_offline_player[<context.args.get[4]>].exists>:
            - define target <server.match_offline_player[<context.args.get[4]>]>
        - else:
            - narrate "<&c>Invalid Target"
            - stop
    - define type <context.args.get[1].if_null[null]>
    - if <list[globalexp|globalincome|personalexp|personalincome].contains[<[type]>].not>:
        - narrate "<proc[ServerName]> <&c>Invalid Type Specified."
        - stop
    - define percentage <context.args.get[2].if_null[null]>
    - if <[percentage].is_integer.not>:
        - narrate "<proc[ServerName]> <&c>Invalid Percentage Specified"
        - stop
    - if <[percentage]> > 50:
        - narrate "<proc[ServerName]> <&c>Percentage must be 50 or less"
        - stop
    - if <[percentage]> <= 0:
        - narrate "<proc[ServerName]> <&c>Percentage must be more than 0"
        - stop
    - define duration <context.args.get[3].if_null[null]>
    - if <[duration].is_integer.not>:
        - narrate "<proc[ServerName]> <&c>Invalid Duration Specified (Must be in minutes)"
        - stop
    - if <[duration]> > 60:
        - narrate "<proc[ServerName]> <&c>Duration must be 60 or less"
        - stop
    - if <[duration]> <= 0:
        - narrate "<proc[ServerName]> <&c>Duration must be more than 0"
        - stop
    - choose <context.args.first>:
        - case globalexp:
            - give <proc[createglobalexp_proc].context[<[percentage]>|<[duration]>]> to:<[target].inventory>
        - case globalincome:
            - give <proc[createglobalincome_proc].context[<[percentage]>|<[duration]>]> to:<[target].inventory>
        - case personalexp:
            - give <proc[createpersonalexp_proc].context[<[percentage]>|<[duration]>]> to:<[target].inventory>
        - case personalincome:
            - give <proc[createpersonalincome_proc].context[<[percentage]>|<[duration]>]> to:<[target].inventory>
    - if <context.args.get[5].if_null[null]> != -s:
        - narrate "<proc[ServerName]> <&color[#87CEEB]>Custom Boost Created"