RandomBoost_Handler:
    type: world
    debug: false
    events:
        on system time hourly every:6:
        - define RandomMinute <util.random.int[60].to[180]>m
        - define Boost <util.random.int[20].to[25]>
        - define CommandBoost <[boost].div[100]>
        - wait <[RandomMinute]>
        - execute as_server "lp group default permission set jobs.boost.all.all.<[CommandBoost]> server=towny"
        - announce "<server.flag[ServerName]> <&7>» <&a>A <&b><[boost]><&pc> <&a>Global EXP and Income Boost for <&b>30 Minutes <&a>has started"
        - flag server RandomBoostActive:<util.time_now.add[<duration[30m]>]> expire:30m
        - wait 30m
        - execute as_server "lp group default permission unset jobs.boost.all.all.<[CommandBoost]> server=towny"
        - announce "<server.flag[ServerName]> <&7>» <&a>The <&b><[boost]><&pc> <&a>Global EXP and Income Boost has ended."