FlightTime_Command:
    type: command
    debug: false
    name: flighttime
    description: Adjusts a player's flight time
    usage: /flighttime add/remove/set [target] [seconds]
    permission: poleis.admin.flighttime
    tab completions:
      1: add|remove|set
      2: <server.online_players.parse[name]>
      3: [seconds]
    script:
    - define action <context.args.get[1].if_null[null]>
    - define target <server.match_offline_player[<context.args.get[2]>]>
    - if <[target].exists.not>:
        - narrate "<&c>Invalid Target."
        - stop
    - define time <context.args.get[3]>
    - if <[time].exists.not> || <[time].is_integer.not> || <[time]> < 1:
        - narrate "<&c>Invalid Duration"
        - stop
    - choose <[action]>:
        - case add:
            - flag <[target]> tempfly.time:+:<[time]>
            - if <[target].flag[tempfly.time].if_null[0]> > 5000:
                - flag <[target]> tempfly.time:5000
            - narrate "<proc[servername]> <&color[#87CEEB]>Updated <&6><[target].name>'s <&color[#87CEEB]>Flight Time to <&6><[target].flag[tempfly.time].if_null[0]>"
            - narrate "<proc[servername]> <&color[#87CEEB]>Your Flight Time has been updated to <&6><[target].flag[tempfly.time].if_null[0]>" targets:<[target]>
        - case remove:
            - flag <[target]> tempfly.time:-:<[time]>
            - if <[target].flag[tempfly.time].if_null[0]> < 0:
                - flag <[target]> tempfly.time:0
            - narrate "<proc[servername]> <&color[#87CEEB]>Updated <&6><[target].name>'s <&color[#87CEEB]>Flight Time to <&6><[target].flag[tempfly.time].if_null[0]>"
            - narrate "<proc[servername]> <&color[#87CEEB]>Your Flight Time has been updated to <&6><[target].flag[tempfly.time].if_null[0]>" targets:<[target]>
        - case set:
            - flag <[target]> tempfly.time:<[time]>
            - if <[target].flag[tempfly.time].if_null[0]> > 5000:
                - flag <[target]> tempfly.time:5000
            - if <[target].flag[tempfly.time].if_null[0]> < 0:
                - flag <[target]> tempfly.time:0
            - narrate "<proc[servername]> <&color[#87CEEB]>Updated <&6><[target].name>'s <&color[#87CEEB]>Flight Time to <&6><[target].flag[tempfly.time].if_null[0]>"
            - narrate "<proc[servername]> <&color[#87CEEB]>Your Flight Time has been updated to <&6><[target].flag[tempfly.time].if_null[0]>" targets:<[target]>
        - default:
            - narrate "<&color[#87ceeb]>Usage: <&c>/flighttime add/remove/set [target] [seconds]"