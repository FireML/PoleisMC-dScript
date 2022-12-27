BoostHandler:
    type: world
    debug: false
    events:
        ## Boost Percentage Handler
        # Global EXP Flag Add
        after player joins:
        - if <server.has_flag[GlobalEXP]> && <player.has_flag[GlobalEXPBoost].not>:
            - flag <player> EXPBoost:+:<server.flag[GlobalEXP]>
            - flag <player> GlobalEXPBoost
            - narrate "<server.flag[ServerName]> <&7>» <&a>There is currently a <&b><server.flag[GlobalEXP]><&pc> <&a>Global EXP Boost Active"
        - if <server.has_flag[GlobalIncome]> && <player.has_flag[GlobalIncomeBoost].not>:
            - flag <player> IncomeBoost:+:<server.flag[GlobalIncome]>
            - flag <player> GlobalIncomeBoost
            - narrate "<server.flag[ServerName]> <&7>» <&a>There is currently a <&b><server.flag[GlobalIncome]><&pc> <&a>Global Income Boost Active"

        # EXP Multiplier
        on jobs player earns exp for job priority:5:
        - stop if:<context.action.exists.not>
        - if <player.flag[EXPBoost].if_null[0]> >= 100:
            - determine EXP:<context.experience.if_null[0].mul[2]>
            - stop
        - if <player.flag[EXPBoost].if_null[0]> > 0:
            - determine EXP:<context.experience.if_null[0].mul[1.<player.flag[EXPBoost]>]>
            - stop

        # Income Multiplier
        on jobs player earns money for job priority:5:
        - stop if:<context.action.exists.not>
        - if <player.flag[IncomeBoost].if_null[0]> >= 100:
            - determine MONEY:<context.money.if_null[0].mul[2]>
            - stop
        - if <player.flag[IncomeBoost].if_null[0]> > 0:
            - determine MONEY:<context.money.if_null[0].mul[1.<player.flag[IncomeBoost]>]>
            - stop

        ## Personal Boost Handler
        # EXP Boost
        on player right clicks block with:PersonalEXPBoost:
        - if <player.has_flag[PersonalEXP]>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>You already have a Personal EXP Boost Active"
            - stop
        - take iteminhand
        - flag <player> PersonalEXP expire:<context.item.flag[duration]>
        - flag <player> EXPBoost:+:<context.item.flag[boost]>
        - narrate "<server.flag[ServerName]> <&7>» <&a>Started a <&b><context.item.flag[boost]><&pc> <&a>Personal EXP Boost for <&b><context.item.flag[duration]>"
        - wait <context.item.flag[duration]>
        - narrate "<server.flag[ServerName]> <&7>» <&a>Your <&b><context.item.flag[boost]><&pc> <&a>Personal EXP Boost has ended"
        - flag <player> EXPBoost:-:<context.item.flag[boost]>

        # Income Boost
        on player right clicks block with:PersonalIncomeBoost:
        - if <player.has_flag[PersonalIncome]>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>You already have a Personal Income Boost Active"
            - stop
        - take iteminhand
        - flag <player> PersonalIncome expire:<context.item.flag[duration]>
        - flag <player> IncomeBoost:+:<context.item.flag[boost]>
        - narrate "<server.flag[ServerName]> <&7>» <&a>Started a <&b><context.item.flag[boost]><&pc> <&a>Personal Income Boost for <&b><context.item.flag[duration]>"
        - wait <context.item.flag[duration]>
        - narrate "<server.flag[ServerName]> <&7>» <&a>Your <&b><context.item.flag[boost]><&pc> <&a>Personal Income Boost has ended"
        - flag <player> IncomeBoost:-:<context.item.flag[boost]>

        ## Global Boost Handler
        # EXP Boost
        on player right clicks block with:GlobalEXPBoost:
        - if <server.has_flag[GlobalEXP]>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>There is already a Global EXP Boost active"
            - stop
        - take iteminhand
        - flag server GlobalEXP:<context.item.flag[boost]> expire:<context.item.flag[duration]>
        - flag <server.online_players> EXPBoost:+:<context.item.flag[boost]>
        - flag <server.online_players> GlobalEXPBoost
        - announce "<server.flag[ServerName]> <&7>» <&b><player.name> <&a>has started a <&b><context.item.flag[boost]><&pc> <&a>Global EXP Boost for <&b><context.item.flag[duration]>"
        - wait <context.item.flag[duration]>
        - announce "<server.flag[ServerName]> <&7>» <&a>The <&b><context.item.flag[boost]><&pc> <&a>Global EXP Boost has ended"
        - flag <server.players_flagged[GlobalEXPBoost]> EXPBoost:-:<context.item.flag[boost]>
        - flag <server.players_flagged[GlobalEXPBoost]> GlobalEXPBoost:!

        # Income Boost
        on player right clicks block with:GlobalIncomeBoost:
        - if <server.has_flag[GlobalIncome]>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>There is already a Global Income Boost active"
            - stop
        - take iteminhand
        - flag server GlobalIncome:<context.item.flag[boost]> expire:<context.item.flag[duration]>
        - flag <server.online_players> IncomeBoost:+:<context.item.flag[boost]>
        - flag <server.online_players> GlobalIncomeBoost
        - announce "<server.flag[ServerName]> <&7>» <&b><player.name> <&a>has started a <&b><context.item.flag[boost]><&pc> <&a>Global Income Boost for <&b><context.item.flag[duration]>"
        - wait <context.item.flag[duration]>
        - announce "<server.flag[ServerName]> <&7>» <&a>The <&b><context.item.flag[boost]><&pc> <&a>Global Income Boost has ended"
        - flag <server.players_flagged[GlobalIncomeBoost]> IncomeBoost:-:<context.item.flag[boost]>
        - flag <server.players_flagged[GlobalIncomeBoost]> GlobalIncomeBoost:!