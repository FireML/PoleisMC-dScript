   RandomBoost_Handler:
    type: world
    events:
        on server start server_flagged:!RandomBoost:
        - flag server RandomBoost
        on system time hourly every:6 server_flagged:!RandomBoost:
        - flag server RandomBoost
        after system time hourly every:3 server_flagged:RandomBoost:
        - define RandomMinute <util.random.int[60].to[180]>m
        - define Boost <util.random.int[20].to[25]>
        - define CommandBoost <[boost].div[100]>
        - wait <[RandomMinute]>
        - execute as_server "jobs area add wg<&co>kingdomsboost <[CommandBoost]>"
        - wait 1t
        - execute as_server "jobs area add wg<&co>kingdomsnboost <[CommandBoost]>"
        - wait 1t
        - execute as_server "jobs area add wg<&co>resourceboost <[CommandBoost]>"
        - wait 1t
        - execute as_server "jobs area add wg<&co>resourcenboost <[CommandBoost]>"
        - wait 1t
        - execute as_server "jobs area add wg<&co>resourceeboost <[CommandBoost]>"
        - announce "<server.flag[ServerName]> <&7>» <&a>A <&b><[boost]><&pc> <&a>Global EXP and Income Boost for <&b>30 Minutes <&a>has started"
        - flag server RandomBoostActive:<util.time_now.add[<duration[30m]>]>
        - wait 30m
        - execute as_server "jobs area remove kingdomsboost"
        - wait 1t
        - execute as_server "jobs area remove kingdomsnboost"
        - wait 1t
        - execute as_server "jobs area remove resourceboost"
        - wait 1t
        - execute as_server "jobs area remove resourcenboost"
        - wait 1t
        - execute as_server "jobs area remove resourceeboost"
        - announce "<server.flag[ServerName]> <&7>» <&a>The <&b><[boost]><&pc> <&a>Global EXP and Income Boost has ended."
        - announce "<&b>Thank you for participating. The next Boost will be between 4 and 7 hours from now"
        - flag server RandomBoostActive:!