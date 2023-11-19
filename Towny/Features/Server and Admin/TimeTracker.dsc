TimeTracker_Handler:
    type: world
    debug: false
    events:
        ## Track month and run a custom event when it changes
        after system time hourly:
        - define currentMonth <util.time_now.month_name>
        - define currentMonthFlag <server.flag[currentMonth].month_name.if_null[<util.time_now.start_of_month.sub[1d].month_name>]>
        - if <[currentMonth]> != <[currentMonthFlag]>:
            - flag server previousMonth:<[currentMonthFlag]>
            - flag server currentMonth:<[currentMonth]>
            - customevent id:monthChange
        on script reload:
        - define currentMonth <util.time_now.month_name>
        - define currentMonthFlag <server.flag[currentMonth].month_name.if_null[<util.time_now.start_of_month.sub[1d].month_name>]>
        - if <[currentMonth]> != <[currentMonthFlag]>:
            - flag server previousMonth:<[currentMonthFlag]>
            - flag server currentMonth:<[currentMonth]>
            - customevent id:monthChange