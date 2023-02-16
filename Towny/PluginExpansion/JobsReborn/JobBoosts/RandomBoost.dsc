RandomBoost_Handler:
    type: world
    debug: false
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
        - execute as_server "jobsbooststart1 <[CommandBoost]>"
        - wait 1t
        - execute as_server "jobsbooststart2 <[CommandBoost]>"
        - wait 1t
        - execute as_server "jobsbooststart3 <[CommandBoost]>"
        - wait 1t
        - execute as_server "jobsbooststart4 <[CommandBoost]>"
        - wait 1t
        - execute as_server "jobsbooststart5 <[CommandBoost]>"
        - announce "<server.flag[ServerName]> <&7>» <&a>A <&b><[boost]><&pc> <&a>Global EXP and Income Boost for <&b>30 Minutes <&a>has started"
        - flag server RandomBoostActive:<util.time_now.add[<duration[30m]>]>
        - wait 30m
        - execute as_server jobsboostremove1
        - wait 1t
        - execute as_server jobsboostremove2
        - wait 1t
        - execute as_server jobsboostremove3
        - wait 1t
        - execute as_server jobsboostremove4
        - wait 1t
        - execute as_server jobsboostremove5
        - announce "<server.flag[ServerName]> <&7>» <&a>The <&b><[boost]><&pc> <&a>Global EXP and Income Boost has ended."
        - announce "<&b>Thank you for participating. The next Boost will be between 4 and 7 hours from now"
        - flag server RandomBoostActive:!

RandomBoost_Command:
    type: command
    debug: false
    name: randomboost
    description: Does something
    usage: /randomboost
    permission: poleis.server.randomboost
    script:
    - stop if:<context.source_type.equals[server].not>
    - choose <context.args.first>:
        - case add:
            - define time <context.args.get[2]>m
            - flag server
        - case remove: