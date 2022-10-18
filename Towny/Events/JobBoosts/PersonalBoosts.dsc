PersonalXPBoost:
    type: item
    material: paper
    display name: <&b>Personal XP Boost
    lore:
    - <&e>A <&b>25<&pc> <&e>Personal XP Boost for <&b>15 Minutes
    flags:
      boost: 25
      expiry: 15m
    mechanisms:
      custom_model_data: 3

PersonalIncomeBoost:
    type: item
    material: paper
    display name: <&a>Personal Income Boost
    lore:
    - <&e>A <&b>25<&pc> <&e>Personal Income Boost for <&b>15 Minutes
    flags:
      boost: 25
      expiry: 15m
    mechanisms:
      custom_model_data: 4

Personal_Handler:
    type: world
    events:
        on player right clicks block with:PersonalXPBoost:
        - ratelimit <player> 1t
        - determine passively cancelled
        - if <player.has_flag[personalxp]>:
            - narrate "<&c>You already have a Personal XP Boost active!"
            - stop
        - else:
            - take iteminhand
            - flag <player> xpboost:+:<context.item.flag[boost]>
            - flag <player> personalxp expire:<context.item.flag[expiry]>
            - narrate "<&b>Started a <&6><context.item.flag[boost]><&pc> XP Boost <&b>for <&6><context.item.flag[expiry]>"
            - waituntil <player.has_flag[personalxp].not> rate:30s
            - flag <player> xpboost:-:<context.item.flag[boost]>
            - narrate "<&b>Your <&6>XP Boost <&b>is over!"

        on player right clicks block with:PersonalIncomeBoost:
        - ratelimit <player> 1t
        - determine passively cancelled
        - if <player.has_flag[personalincome]>:
            - narrate "<&c>You already have a Personal Income Boost active!"
            - stop
        - else:
            - take iteminhand
            - flag <player> incomeboost:+:<context.item.flag[boost]>
            - flag <player> personalincome expire:<context.item.flag[expiry]>
            - narrate "<&b>Started a <&6><context.item.flag[boost]><&pc> Income Boost <&b>for <&6><context.item.flag[expiry]>"
            - waituntil <player.has_flag[personalincome].not> rate:30s
            - flag <player> incomeboost:-:<context.item.flag[boost]>
            - narrate "<&b>Your <&6>Income Boost <&b>is over!"
