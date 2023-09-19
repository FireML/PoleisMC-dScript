Boost_Handler:
    type: world
    debug: false
    events:
        ## Personal Boost Handler
        # EXP Boost
        on player right clicks block with:PersonalEXPBoost_Item:
        - if <player.has_flag[PersonalEXP]>:
            - narrate "<proc[ServerName]> <&c>You already have a Personal EXP Boost Active"
            - stop
        - define boost <context.item.flag[boost]>
        - define duration <context.item.flag[duration]>
        - take iteminhand
        - flag <player> PersonalEXP:<util.time_now.add[<[duration]>]> expire:<[duration]>
        - execute as_server "lp user <player.name> permission settemp jobs.boost.all.exp.<[boost].div[100]> true <[duration]> server=towny"
        - narrate "<proc[ServerName]> <&color[#87CEEB]>Started a <&6><[boost]><&pc> <&color[#87CEEB]>Personal EXP Boost for <&6><duration[<[duration]>].formatted_words>"
        - wait <[duration]>
        - narrate "<proc[ServerName]> <&color[#87CEEB]>Your <&6><[boost]><&pc> <&color[#87CEEB]>Personal EXP Boost has ended"

        # Income Boost
        on player right clicks block with:PersonalIncomeBoost_Item:
        - if <player.has_flag[PersonalIncome]>:
            - narrate "<proc[ServerName]> <&c>You already have a Personal Income Boost Active"
            - stop
        - define boost <context.item.flag[boost]>
        - define duration <context.item.flag[duration]>
        - take iteminhand
        - flag <player> PersonalIncome:<util.time_now.add[<[duration]>]> expire:<[duration]>
        - execute as_server "lp user <player.name> permission settemp jobs.boost.all.money.<[boost].div[100]> true <[duration]> server=towny"
        - narrate "<proc[ServerName]> <&color[#87CEEB]>Started a <&6><[boost]><&pc> <&color[#87CEEB]>Personal Income Boost for <&6><duration[<[duration]>].formatted_words>"
        - wait <[duration]>
        - narrate "<proc[ServerName]> <&color[#87CEEB]>Your <&6><[boost]><&pc> <&color[#87CEEB]>Personal Income Boost has ended"

        ## Global Boost Handler
        # EXP Boost
        on player right clicks block with:GlobalEXPBoost_Item:
        - if <server.has_flag[GlobalEXP]>:
            - narrate "<proc[ServerName]> <&c>There is already a Global EXP Boost active"
            - stop
        - define boost <context.item.flag[boost]>
        - define duration <context.item.flag[duration]>
        - take iteminhand
        - flag server GlobalEXP:<util.time_now.add[<[duration]>]> expire:<[duration]>
        - execute as_server "lp group falseperms permission settemp jobs.boost.all.exp.<[boost].div[100]> true <[duration]> server=towny"
        - announce "<proc[ServerName]> <&6><player.name> <&color[#87CEEB]>has started a <&6><context.item.flag[boost]><&pc> <&color[#87CEEB]>Global EXP Boost for <&6><duration[<[duration]>].formatted_words>"
        - wait <[duration]>
        - announce "<proc[ServerName]> <&color[#87CEEB]>The <&6><context.item.flag[boost]><&pc> <&color[#87CEEB]>Global EXP Boost has ended"

        # Income Boost
        on player right clicks block with:GlobalIncomeBoost_Item:
        - if <server.has_flag[GlobalIncome]>:
            - narrate "<proc[ServerName]> <&c>There is already a Global Income Boost active"
            - stop
        - define boost <context.item.flag[boost]>
        - define duration <context.item.flag[duration]>
        - take iteminhand
        - flag server GlobalIncome:<util.time_now.add[<[duration]>]> expire:<[duration]>
        - execute as_server "lp group falseperms permission settemp jobs.boost.all.money.<[boost].div[100]> true <[duration]> server=towny"
        - announce "<proc[ServerName]> <&6><player.name> <&color[#87CEEB]>has started a <&6><context.item.flag[boost]><&pc> <&color[#87CEEB]>Global Income Boost for <&6><duration[<[duration]>].formatted_words>"
        - wait <[duration]>
        - announce "<proc[ServerName]> <&color[#87CEEB]>The <&6><context.item.flag[boost]><&pc> <&color[#87CEEB]>Global Income Boost has ended"

        # Boost Notifier
        on player joins:
        - if <server.has_flag[globalincome]> || <server.has_flag[globalexp]> || <server.has_flag[randomboostactive]>:
            - wait 5s
            - narrate "<proc[ServerName]> <&color[#87CEEB]>There is currently a Global Job Boost active."
            - narrate <&a><element[Click here to see your current boosts].on_click[/jobs boost]>
