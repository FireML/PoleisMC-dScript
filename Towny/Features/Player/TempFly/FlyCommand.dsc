Fly_Command:
    type: command
    debug: false
    name: fly
    description: Toggles Flight
    usage: /fly [time]
    aliases:
    - tf
    - tfly
    - tempfly
    - flight
    tab completions:
      1: time
    permission: poleis.user.tempfly
    script:
    - if <context.args.get[1].if_null[null]> == time && <player.exists>:
        - define time <player.flag[tempfly.time].if_null[0]>
        - define duration N/A
        - if <[time]> <= 0:
            - define duration 0s
        - else if <player.has_permission[poleis.user.tempfly.bypass]>:
            - define duration Infinite
        - else:
            - define duration <duration[<[time]>].formatted>
        - narrate "<proc[servername]> <&color[#87CEEB]>Your Flight Time<&co> <&6><[duration]>"
        - stop
    - define target <server.match_offline_player[<context.args.get[1].if_null[123456789123456789]>].if_null[null]>
    - if <[target]> != null && <player.exists> && <[target]> != <player> && <player.has_permission[poleis.user.tempfly.others].not>:
        - narrate "<proc[servername]> <&c>You don't have permission to toggle another player's flight!"
        - stop
    - if <[target].exists.not> || <[target]> == null:
        - if <player.exists.not>:
            - narrate "<proc[servername]> <&c>Could not find a player."
            - stop
        - define target <player>
    - if <[target].flag[tempfly.time].if_null[0]> <= 0 && <[target].has_permission[poleis.user.tempfly.bypass].not>:
        - flag <[target]> tempfly.time:!
        - narrate "<proc[servername]> <&c>You have no fly time!"
        - stop
    - if <[target].can_fly>:
        - adjust <[target]> can_fly:false
        - narrate "<proc[servername]> <&color[#87CEEB]>You have <&c>disabled <&color[#87CEEB]>fly for <&6><[target].name>"
    - else:
        - adjust <[target]> can_fly:true
        - narrate "<proc[servername]> <&color[#87CEEB]>You have <&a>enabled <&color[#87CEEB]>fly for <&6><[target].name>"