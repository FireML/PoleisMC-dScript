RandomBoost_Handler:
    type: world
    debug: false
    events:
        on system time hourly every:6:
        - define RandomMinute <util.random.int[60].to[180]>m
        - define Boost <util.random.int[20].to[25]>
        - define CommandBoost <[boost].div[100]>
        - wait <[RandomMinute]>
        - execute as_server "lp group default permission settemp jobs.boost.all.all.<[CommandBoost]> true 30m server=towny"
        - announce "<server.flag[ServerName]> <&7>» <&color[#87CEEB]>>A <&6><[boost]><&pc> <&color[#87CEEB]>Global EXP and Income Boost for <&6>30 Minutes <&color[#87CEEB]>has started"
        - flag server RandomBoostActive:<util.time_now.add[<duration[30m]>]> expire:30m
        - wait 30m
        - announce "<server.flag[ServerName]> <&7>» <&color[#87CEEB]>The <&6><[boost]><&pc> <&color[#87CEEB]>Global EXP and Income Boost has ended."