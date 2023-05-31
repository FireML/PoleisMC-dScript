Boost_Handler:
    type: world
    debug: false
    events:
        ## Personal Boost Handler
        # EXP Boost
        on player right clicks block with:PersonalEXPBoost_Item:
        - if <player.has_flag[PersonalEXP]>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>You already have a Personal EXP Boost Active"
            - stop
        - define boost <context.item.flag[boost]>
        - define duration <context.item.flag[duration]>
        - take iteminhand
        - flag <player> PersonalEXP:<util.time_now.add[<[duration]>]> expire:<[duration]>
        - execute as_server "lp user <player.name> permission settemp jobs.boost.all.exp.<[boost].div[100]> true <[duration]> server=towny"
        - narrate "<server.flag[ServerName]> <&7>» <&a>Started a <&b><[boost]><&pc> <&a>Personal EXP Boost for <&b><duration[<[duration]>].formatted_words>"
        - wait <[duration]>
        - narrate "<server.flag[ServerName]> <&7>» <&a>Your <&b><[boost]><&pc> <&a>Personal EXP Boost has ended"

        # Income Boost
        on player right clicks block with:PersonalIncomeBoost_Item:
        - if <player.has_flag[PersonalIncome]>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>You already have a Personal Income Boost Active"
            - stop
        - define boost <context.item.flag[boost]>
        - define duration <context.item.flag[duration]>
        - take iteminhand
        - flag <player> PersonalIncome:<util.time_now.add[<[duration]>]> expire:<[duration]>
        - execute as_server "lp user <player.name> permission settemp jobs.boost.all.money.<[boost].div[100]> true <[duration]> server=towny"
        - narrate "<server.flag[ServerName]> <&7>» <&a>Started a <&b><[boost]><&pc> <&a>Personal Income Boost for <&b><duration[<[duration]>].formatted_words>"
        - wait <[duration]>
        - narrate "<server.flag[ServerName]> <&7>» <&a>Your <&b><[boost]><&pc> <&a>Personal Income Boost has ended"

        ## Global Boost Handler
        # EXP Boost
        on player right clicks block with:GlobalEXPBoost_Item:
        - if <server.has_flag[GlobalEXP]>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>There is already a Global EXP Boost active"
            - stop
        - define boost <context.item.flag[boost]>
        - define duration <context.item.flag[duration]>
        - take iteminhand
        - flag server GlobalEXP:<util.time_now.add[<[duration]>]> expire:<[duration]>
        - execute as_server "jobs expboost all <[boost].div[100]> <[duration]>"
        - announce "<server.flag[ServerName]> <&7>» <&b><player.name> <&a>has started a <&b><context.item.flag[boost]><&pc> <&a>Global EXP Boost for <&b><duration[<[duration]>].formatted_words>"
        - wait <[duration]>
        - announce "<server.flag[ServerName]> <&7>» <&a>The <&b><context.item.flag[boost]><&pc> <&a>Global EXP Boost has ended"

        # Income Boost
        on player right clicks block with:GlobalIncomeBoost_Item:
        - if <server.has_flag[GlobalIncome]>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>There is already a Global Income Boost active"
            - stop
        - define boost <context.item.flag[boost]>
        - define duration <context.item.flag[duration]>
        - take iteminhand
        - flag server GlobalIncome:<util.time_now.add[<[duration]>]> expire:<[duration]>
        - execute as_server "jobs moneyboost all <[boost].div[100]> <[duration]>"
        - announce "<server.flag[ServerName]> <&7>» <&b><player.name> <&a>has started a <&b><context.item.flag[boost]><&pc> <&a>Global Income Boost for <&b><duration[<[duration]>].formatted_words>"
        - wait <[duration]>
        - announce "<server.flag[ServerName]> <&7>» <&a>The <&b><context.item.flag[boost]><&pc> <&a>Global Income Boost has ended"

        # Boost Notifier
        on player joins:
        - if <server.has_flag[globalincome]> || <server.has_flag[globalexp]> || <server.has_flag[randomboostactive]>:
            - wait 5s
            - narrate "<server.flag[ServerName]> <&7>» <&b>There is currently a Global Job Boost active."
            - narrate <&a><element[Click here to see your current boosts].on_click[/jobs boost]>