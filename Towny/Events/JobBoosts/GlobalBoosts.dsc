GlobalXPBoost:
    type: item
    material: paper
    display name: <&b>Global XP Boost
    lore:
    - <&e>A <&b>25<&pc> <&e>Global XP Boost for <&b>30 Minutes
    flags:
      boost: 25
      expiry: 30m
    mechanisms:
      custom_model_data: 1

GlobalIncomeBoost:
    type: item
    material: paper
    display name: <&a>Global Income Boost
    lore:
    - <&e>A <&b>25<&pc> <&e>Global Income Boost for <&b>30 Minutes
    flags:
      boost: 25
      expiry: 30m
    mechanisms:
      custom_model_data: 2

Global_Handler:
    type: world
    events:
        on player right clicks block with:GlobalXPBoost:
        - ratelimit <player> 1t
        - determine passively cancelled
        - if <server.has_flag[xpboost]>:
            - narrate "<&c>There is already a Global XP Boost Active!"
            - stop
        - take iteminhand
        - announce "<&6><player.name> <&b>has started a <&6><context.item.flag[boost]><&pc> Global XP Boost <&b>for <&6><context.item.flag[expiry]>!"
        - flag server xpboost:<context.item.flag[boost]> expire:<context.item.flag[expiry]>
        - flag <server.online_players> xpboost:+:<context.item.flag[boost]>
        - wait <context.item.flag[expiry]>
        - flag <server.players_flagged[xpboost]> xpboost:-:<context.item.flag[boost]>

        on player right clicks block with:GlobalIncomeBoost:
        - ratelimit <player> 1t
        - determine passively cancelled
        - if <server.has_flag[incomeboost]>:
            - narrate "<&c>There is already a Global Income Boost Active!"
            - stop
        - take iteminhand
        - announce "<&6><player.name> <&b>has started a <&6><context.item.flag[boost]><&pc> Global Income Boost <&b>for <&6><context.item.flag[expiry]>!"
        - flag server incomeboost:<context.item.flag[boost]> expire:<context.item.flag[expiry]>
        - flag <server.online_players> incomeboost:+:<context.item.flag[boost]> expire:<context.item.flag[expiry]>
        - wait <context.item.flag[expiry]>
        - flag <server.players_flagged[incomeboost]> incomeboost:-:<context.item.flag[boost]>
        - announce "<&b>The <&6>Global Income Boost <&b>has ended!"
